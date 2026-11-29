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
