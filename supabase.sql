-- Doce Mel da Ilha — configuração do Supabase (correr em SQL Editor > New query > Run; é seguro correr de novo ao atualizar a app)
-- Cria o "cofre" cifrado de cada utilizador. O servidor só guarda texto cifrado no aparelho do utilizador.

create table if not exists public.vaults (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  ver        integer     not null default 1,      -- número da versão (controlo de concorrência)
  wk         jsonb       not null,                -- chave de dados cifrada com a palavra-passe
  rk         jsonb,                               -- chave de dados cifrada com a chave de recuperação
  data       jsonb       not null,                -- dados da app, cifrados no aparelho (AES-GCM)
  updated_at timestamptz not null default now(),
  lease      jsonb,                               -- sessão ativa: {s: id da sessão, d: nome do aparelho, t: hora} (v2.3)
  constraint vaults_data_size check (octet_length(data::text) <= 10000000)
);

-- Se já tinha a tabela de uma versão anterior, esta linha acrescenta a coluna da «sessão única» (v2.3). É seguro correr de novo.
alter table public.vaults add column if not exists lease jsonb;

alter table public.vaults enable row level security;

drop policy if exists vault_select_own on public.vaults;
drop policy if exists vault_insert_own on public.vaults;
drop policy if exists vault_update_own on public.vaults;
drop policy if exists vault_delete_own on public.vaults;

create policy vault_select_own on public.vaults for select to authenticated using (auth.uid() = user_id);
create policy vault_insert_own on public.vaults for insert to authenticated with check (auth.uid() = user_id);
create policy vault_update_own on public.vaults for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy vault_delete_own on public.vaults for delete to authenticated using (auth.uid() = user_id);

-- Nenhum acesso para utilizadores anónimos
revoke all on public.vaults from anon;
grant select, insert, update, delete on public.vaults to authenticated;

-- Apagar a própria conta (usada pelo botão "Apagar conta e dados da nuvem")
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  delete from auth.users where id = auth.uid();   -- o cofre apaga-se em cascata
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;

-- =====================================================================================
-- v3.0 — Painel de administração (admin/index.html)
-- Os dados dos apicultores continuam cifrados: o painel só vê o que está abaixo:
--   * dados da conta que o Supabase já guarda (e-mail, data de registo, último acesso, confirmação);
--   * contagens de utilização que a app envia (nº de apiários, colmeias, revisões…, tempo de uso, versão),
--     só se o apicultor não desligar «Partilhar estatísticas de utilização» nas Definições.
-- Para tornar uma conta administradora, corra UMA vez (troque o e-mail):
--   insert into public.admins (user_id, email) select id, email from auth.users where lower(email) = lower('o-seu-email@exemplo.pt') on conflict do nothing;
-- =====================================================================================

create table if not exists public.admins (
  user_id  uuid primary key references auth.users (id) on delete cascade,
  email    text,
  added_at timestamptz not null default now(),
  added_by uuid
);
alter table public.admins enable row level security;
revoke all on public.admins from anon, authenticated;

create table if not exists public.usage (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  apiarios   integer not null default 0,
  colmeias   integer not null default 0,
  revisoes   integer not null default 0,
  lotes      integer not null default 0,
  tarefas    integer not null default 0,
  secs       bigint  not null default 0,          -- tempo de uso ativo acumulado (segundos)
  app_ver    text,
  plat       text,
  lang       text,
  first_seen timestamptz not null default now(),
  last_seen  timestamptz not null default now()
);
alter table public.usage enable row level security;
revoke all on public.usage from anon, authenticated;

create table if not exists public.usage_daily (
  user_id uuid not null references auth.users (id) on delete cascade,
  day     date not null,
  secs    integer not null default 0,
  primary key (user_id, day)
);
alter table public.usage_daily enable row level security;
revoke all on public.usage_daily from anon, authenticated;

create table if not exists public.announcements (
  id         bigserial primary key,
  msg        text not null check (char_length(msg) between 1 and 500),
  level      text not null default 'info' check (level in ('info','warn')),
  starts_at  timestamptz not null default now(),
  ends_at    timestamptz,
  active     boolean not null default true,
  created_at timestamptz not null default now(),
  created_by uuid
);
alter table public.announcements enable row level security;
drop policy if exists ann_read on public.announcements;
create policy ann_read on public.announcements for select to authenticated
  using (active and starts_at <= now() and (ends_at is null or ends_at > now()));
revoke all on public.announcements from anon;
grant select on public.announcements to authenticated;

create table if not exists public.admin_log (
  id          bigserial primary key,
  at          timestamptz not null default now(),
  admin_id    uuid,
  admin_email text,
  action      text not null,
  target_id   uuid,
  target_email text,
  detail      jsonb
);
alter table public.admin_log enable row level security;
revoke all on public.admin_log from anon, authenticated;

-- ---------- utilitários ----------
create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = public, auth as $$
  select auth.uid() is not null and exists (select 1 from public.admins a where a.user_id = auth.uid());
$$;

create or replace function public._admin_guard()
returns uuid language plpgsql stable security definer set search_path = public, auth as $$
begin
  if not public.is_admin() then raise exception 'forbidden' using errcode = '42501'; end if;
  return auth.uid();
end; $$;

create or replace function public._admin_note(p_action text, p_target uuid, p_detail jsonb default null)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  insert into public.admin_log (admin_id, admin_email, action, target_id, target_email, detail)
  values (auth.uid(), (select email from auth.users where id = auth.uid()), p_action, p_target,
          (select email from auth.users where id = p_target), p_detail);
end; $$;

-- ---------- a app envia as contagens de utilização (nunca os dados) ----------
create or replace function public.report_usage(p jsonb)
returns void language plpgsql security definer set search_path = public, auth as $$
declare
  u uuid := auth.uid();
  d integer := least(greatest(coalesce((p->>'dsecs')::numeric, 0), 0), 86400)::integer;
  lim constant integer := 1000000;
begin
  if u is null then raise exception 'not authenticated'; end if;
  insert into public.usage as x (user_id, apiarios, colmeias, revisoes, lotes, tarefas, secs, app_ver, plat, lang, last_seen)
  values (u,
    least(greatest(coalesce((p->>'apiarios')::numeric,0),0),lim)::int,
    least(greatest(coalesce((p->>'colmeias')::numeric,0),0),lim)::int,
    least(greatest(coalesce((p->>'revisoes')::numeric,0),0),lim)::int,
    least(greatest(coalesce((p->>'lotes')::numeric,0),0),lim)::int,
    least(greatest(coalesce((p->>'tarefas')::numeric,0),0),lim)::int,
    d, left(p->>'ver',20), left(p->>'plat',40), left(p->>'lang',5), now())
  on conflict (user_id) do update set
    apiarios = excluded.apiarios, colmeias = excluded.colmeias, revisoes = excluded.revisoes,
    lotes = excluded.lotes, tarefas = excluded.tarefas, secs = x.secs + d,
    app_ver = coalesce(excluded.app_ver, x.app_ver), plat = coalesce(excluded.plat, x.plat), lang = coalesce(excluded.lang, x.lang), last_seen = now();
  if d > 0 then
    insert into public.usage_daily as y (user_id, day, secs) values (u, current_date, d)
    on conflict (user_id, day) do update set secs = least(y.secs + excluded.secs, 86400);
  end if;
end; $$;

-- a app desliga a partilha: apaga as estatísticas guardadas desta conta
create or replace function public.forget_my_usage()
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  if auth.uid() is null then raise exception 'not authenticated'; end if;
  delete from public.usage where user_id = auth.uid();
  delete from public.usage_daily where user_id = auth.uid();
end; $$;

-- ---------- painel: resumo ----------
create or replace function public.admin_overview()
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
declare r jsonb;
begin
  perform public._admin_guard();
  select jsonb_build_object(
    'users',        (select count(*) from auth.users),
    'confirmed',    (select count(*) from auth.users where email_confirmed_at is not null),
    'unconfirmed',  (select count(*) from auth.users where email_confirmed_at is null),
    'banned',       (select count(*) from auth.users where banned_until is not null and banned_until > now()),
    'new7',         (select count(*) from auth.users where created_at > now() - interval '7 days'),
    'new30',        (select count(*) from auth.users where created_at > now() - interval '30 days'),
    'active7',      (select count(*) from auth.users u where greatest(u.last_sign_in_at, (select last_seen from public.usage s where s.user_id = u.id)) > now() - interval '7 days'),
    'active30',     (select count(*) from auth.users u where greatest(u.last_sign_in_at, (select last_seen from public.usage s where s.user_id = u.id)) > now() - interval '30 days'),
    'with_vault',   (select count(*) from public.vaults),
    'with_usage',   (select count(*) from public.usage),
    'apiarios',     (select coalesce(sum(apiarios),0) from public.usage),
    'colmeias',     (select coalesce(sum(colmeias),0) from public.usage),
    'revisoes',     (select coalesce(sum(revisoes),0) from public.usage),
    'lotes',        (select coalesce(sum(lotes),0) from public.usage),
    'secs_total',   (select coalesce(sum(secs),0) from public.usage),
    'secs_avg',     (select coalesce(round(avg(secs)),0) from public.usage),
    'apiarios_avg', (select coalesce(round(avg(apiarios),1),0) from public.usage),
    'colmeias_avg', (select coalesce(round(avg(colmeias),1),0) from public.usage),
    'bytes',        (select coalesce(sum(octet_length(data::text)),0) from public.vaults),
    'admins',       (select count(*) from public.admins),
    'signups',      (select coalesce(jsonb_agg(jsonb_build_object('m', m, 'n', n) order by m), '[]'::jsonb) from (
                       select to_char(date_trunc('month', created_at), 'YYYY-MM') m, count(*) n from auth.users
                       where created_at > date_trunc('month', now()) - interval '11 months' group by 1) q),
    'daily',        (select coalesce(jsonb_agg(jsonb_build_object('d', d, 'n', n, 's', s) order by d), '[]'::jsonb) from (
                       select day::text d, count(*) n, sum(secs) s from public.usage_daily
                       where day > current_date - 30 group by day) q),
    'plats',        (select coalesce(jsonb_object_agg(k, n), '{}'::jsonb) from (select coalesce(plat,'?') k, count(*) n from public.usage group by 1) q),
    'vers',         (select coalesce(jsonb_object_agg(k, n), '{}'::jsonb) from (select coalesce(app_ver,'?') k, count(*) n from public.usage group by 1) q)
  ) into r;
  return r;
end; $$;

-- ---------- painel: lista de utilizadores ----------
create or replace function public.admin_users(p_q text default '', p_sort text default 'created', p_lim integer default 50, p_off integer default 0)
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
declare r jsonb; q text := '%' || lower(coalesce(p_q, '')) || '%';
begin
  perform public._admin_guard();
  select jsonb_build_object(
    'total', (select count(*) from auth.users u where lower(u.email) like q),
    'rows', coalesce(jsonb_agg(row_to_json(t)::jsonb), '[]'::jsonb)) into r
  from (
    select u.id, u.email, u.created_at, u.last_sign_in_at, u.email_confirmed_at, u.banned_until,
           v.updated_at as vault_at, octet_length(v.data::text) as bytes, v.lease,
           s.apiarios, s.colmeias, s.revisoes, s.lotes, s.tarefas, s.secs, s.app_ver, s.plat, s.lang, s.last_seen,
           (a.user_id is not null) as is_admin
    from auth.users u
    left join public.vaults v on v.user_id = u.id
    left join public.usage s on s.user_id = u.id
    left join public.admins a on a.user_id = u.id
    where lower(u.email) like q
    order by
      case when p_sort = 'email' then lower(u.email) end asc,
      case when p_sort = 'last' then greatest(u.last_sign_in_at, s.last_seen) end desc nulls last,
      case when p_sort = 'colmeias' then s.colmeias end desc nulls last,
      case when p_sort = 'secs' then s.secs end desc nulls last,
      u.created_at desc
    limit least(greatest(coalesce(p_lim, 50), 1), 500) offset greatest(coalesce(p_off, 0), 0)
  ) t;
  return r;
end; $$;

create or replace function public.admin_user(p_id uuid)
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
declare r jsonb;
begin
  perform public._admin_guard();
  select jsonb_build_object('user', (select row_to_json(t)::jsonb from (
      select u.id, u.email, u.created_at, u.last_sign_in_at, u.email_confirmed_at, u.banned_until,
             v.updated_at as vault_at, octet_length(v.data::text) as bytes, v.lease, (v.rk is not null) as has_rk,
             s.apiarios, s.colmeias, s.revisoes, s.lotes, s.tarefas, s.secs, s.app_ver, s.plat, s.lang, s.first_seen, s.last_seen,
             exists (select 1 from public.admins a where a.user_id = u.id) as is_admin
      from auth.users u left join public.vaults v on v.user_id = u.id left join public.usage s on s.user_id = u.id
      where u.id = p_id) t),
    'daily', (select coalesce(jsonb_agg(jsonb_build_object('d', day::text, 's', secs) order by day), '[]'::jsonb)
              from public.usage_daily where user_id = p_id and day > current_date - 30),
    'log', (select coalesce(jsonb_agg(jsonb_build_object('at', at, 'action', action, 'by', admin_email) order by at desc), '[]'::jsonb)
            from (select * from public.admin_log where target_id = p_id order by at desc limit 20) l)
  ) into r;
  return r;
end; $$;

-- ---------- ações sobre contas ----------
create or replace function public.admin_ban(p_id uuid, p_days integer)
returns void language plpgsql security definer set search_path = public, auth as $$
declare me uuid := public._admin_guard();
begin
  if p_id = me then raise exception 'cannot ban yourself'; end if;
  update auth.users set banned_until = case when p_days is null or p_days <= 0 then 'infinity'::timestamptz else now() + make_interval(days => least(p_days, 36500)) end where id = p_id;
  update public.vaults set lease = null where user_id = p_id;
  perform public._admin_end_sessions(p_id);
  perform public._admin_note('ban', p_id, jsonb_build_object('days', p_days));
end; $$;

create or replace function public.admin_unban(p_id uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  update auth.users set banned_until = null where id = p_id;
  perform public._admin_note('unban', p_id);
end; $$;

create or replace function public.admin_confirm_email(p_id uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  update auth.users set email_confirmed_at = coalesce(email_confirmed_at, now()) where id = p_id;
  perform public._admin_note('confirm_email', p_id);
end; $$;

-- termina as sessões (o aparelho tem de voltar a entrar) e liberta a «sessão única»
create or replace function public._admin_end_sessions(p_id uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  if to_regclass('auth.sessions') is not null then execute 'delete from auth.sessions where user_id = $1' using p_id; end if;
  if to_regclass('auth.refresh_tokens') is not null then execute 'delete from auth.refresh_tokens where user_id = $1::text' using p_id; end if;
end; $$;
revoke all on function public._admin_end_sessions(uuid) from public, anon, authenticated;

create or replace function public.admin_end_session(p_id uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  update public.vaults set lease = null where user_id = p_id;
  perform public._admin_end_sessions(p_id);
  perform public._admin_note('end_session', p_id);
end; $$;

create or replace function public.admin_delete_user(p_id uuid, p_email text)
returns void language plpgsql security definer set search_path = public, auth as $$
declare me uuid := public._admin_guard(); e text;
begin
  if p_id = me then raise exception 'cannot delete yourself'; end if;
  select email into e from auth.users where id = p_id;
  if e is null then raise exception 'not found'; end if;
  if lower(e) <> lower(coalesce(p_email, '')) then raise exception 'email mismatch'; end if;
  perform public._admin_note('delete_user', p_id, jsonb_build_object('email', e));
  delete from auth.users where id = p_id;      -- cofre, estatísticas e cargo apagam-se em cascata
end; $$;

-- regista no histórico que o administrador enviou o e-mail de recuperação (o envio é feito pelo Supabase Auth)
create or replace function public.admin_note_recover(p_id uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  perform public._admin_note('recover_email', p_id);
end; $$;

-- ---------- administradores ----------
create or replace function public.admin_list_admins()
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  return (select coalesce(jsonb_agg(jsonb_build_object('id', a.user_id, 'email', u.email, 'added_at', a.added_at) order by a.added_at), '[]'::jsonb)
          from public.admins a join auth.users u on u.id = a.user_id);
end; $$;

create or replace function public.admin_set_admin(p_email text, p_on boolean)
returns void language plpgsql security definer set search_path = public, auth as $$
declare me uuid := public._admin_guard(); t uuid;
begin
  select id into t from auth.users where lower(email) = lower(trim(coalesce(p_email, '')));
  if t is null then raise exception 'not found'; end if;
  if p_on then
    insert into public.admins (user_id, email, added_by) values (t, (select email from auth.users where id = t), me) on conflict do nothing;
  else
    if t = me then raise exception 'cannot remove yourself'; end if;
    delete from public.admins where user_id = t;
  end if;
  perform public._admin_note(case when p_on then 'admin_add' else 'admin_remove' end, t);
end; $$;

-- ---------- avisos para todos os apicultores ----------
create or replace function public.admin_announce(p_msg text, p_level text, p_days integer)
returns bigint language plpgsql security definer set search_path = public, auth as $$
declare me uuid := public._admin_guard(); i bigint;
begin
  insert into public.announcements (msg, level, ends_at, created_by)
  values (left(trim(p_msg), 500), case when p_level = 'warn' then 'warn' else 'info' end,
          case when p_days is null or p_days <= 0 then null else now() + make_interval(days => least(p_days, 3650)) end, me)
  returning id into i;
  perform public._admin_note('announce', null, jsonb_build_object('id', i, 'msg', left(trim(p_msg), 120)));
  return i;
end; $$;

create or replace function public.admin_announce_off(p_id bigint)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  update public.announcements set active = false where id = p_id;
  perform public._admin_note('announce_off', null, jsonb_build_object('id', p_id));
end; $$;

create or replace function public.admin_announcements()
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  return (select coalesce(jsonb_agg(row_to_json(a)::jsonb order by a.id desc), '[]'::jsonb) from (select * from public.announcements order by id desc limit 50) a);
end; $$;

create or replace function public.admin_log_list(p_lim integer default 100)
returns jsonb language plpgsql stable security definer set search_path = public, auth as $$
begin
  perform public._admin_guard();
  return (select coalesce(jsonb_agg(row_to_json(l)::jsonb order by l.at desc), '[]'::jsonb)
          from (select * from public.admin_log order by at desc limit least(greatest(coalesce(p_lim,100),1),500)) l);
end; $$;

-- permissões: só utilizadores com sessão; cada função verifica se é administrador
do $$ declare f text; begin
  foreach f in array array['is_admin()','_admin_guard()','_admin_note(text,uuid,jsonb)','report_usage(jsonb)','forget_my_usage()','admin_overview()',
    'admin_users(text,text,integer,integer)','admin_user(uuid)','admin_ban(uuid,integer)','admin_unban(uuid)','admin_confirm_email(uuid)',
    'admin_end_session(uuid)','admin_delete_user(uuid,text)','admin_note_recover(uuid)','admin_list_admins()','admin_set_admin(text,boolean)',
    'admin_announce(text,text,integer)','admin_announce_off(bigint)','admin_announcements()','admin_log_list(integer)'] loop
    execute format('revoke all on function public.%s from public, anon', f);
    execute format('grant execute on function public.%s to authenticated', f);
  end loop;
  execute 'revoke all on function public._admin_note(text,uuid,jsonb) from authenticated';
  execute 'revoke all on function public._admin_guard() from authenticated';
end $$;
