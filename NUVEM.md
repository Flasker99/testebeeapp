# Conta na nuvem (web · Android · iOS) — guia de instalação

Com esta configuração, o utilizador cria uma conta com **e-mail e palavra-passe** e vê os mesmos dados na web, no Android e no iOS. O **modo convidado** continua só no aparelho, sem rede.

## Como funciona (e o que o servidor vê)
- Os dados (apiários, colmeias, rainhas…) são **cifrados no aparelho** com AES-256-GCM antes de saírem. O servidor (Supabase) só guarda um bloco ilegível, o e-mail e um código de acesso derivado.
- A **palavra-passe nunca é enviada**. A app calcula dela (PBKDF2-SHA256, 600 000 iterações + HKDF) duas coisas diferentes: um código de acesso, que é o que o Supabase recebe como "palavra-passe", e uma chave que abre a chave dos dados. Quem administra o Supabase não consegue ler os dados.
- Na criação da conta é mostrada uma **chave de recuperação** (32 caracteres). É a única forma de recuperar os dados se o utilizador se esquecer da palavra-passe. **Nem o administrador a pode repor.** Quem perder a palavra-passe e a chave perde os dados (pode recomeçar com a conta vazia).
- Funciona sem Internet: as alterações ficam no aparelho e seguem quando houver ligação. Se duas pessoas/aparelhos alteraram o mesmo conjunto antes de sincronizar, a app mostra "Juntar os dois / Usar a nuvem / Manter este aparelho".
- Cada aparelho guarda uma cópia cifrada local para funcionar offline.

## Passo a passo (cerca de 30 minutos)

### 1. Criar o projeto no Supabase
1. Crie conta em supabase.com e um **New project**.
2. Escolha uma **região da União Europeia** (por exemplo Frankfurt, Irlanda ou Paris). A Política de Privacidade da app assume dados na UE.
3. Guarde a palavra-passe da base de dados num local seguro.

### 2. Criar a tabela e as regras de segurança
1. No projeto: **SQL Editor > New query**.
2. Cole o conteúdo de `supabase.sql` e clique em **Run**. Cria a tabela `vaults`, ativa a segurança por linha (cada utilizador só vê o seu cofre) e a função "apagar a própria conta".
3. **Já tinha a v2.2 ou anterior?** Corra o `supabase.sql` outra vez (é seguro: só acrescenta a coluna `lease`). A v2.3 usa-a para a **sessão única**: a conta só pode estar aberta num aparelho de cada vez. Sem a coluna a app continua a funcionar, mas sem esse bloqueio entre aparelhos (o bloqueio entre separadores do mesmo aparelho funciona sempre).

### 3. Configurar o início de sessão
1. **Authentication > Sign In / Providers > Email:** ativo. Recomenda-se **Confirm email** ligado.
2. **Authentication > URL Configuration:** em *Site URL* ponha o endereço https da versão web (passo 6). Em *Redirect URLs* junte o mesmo endereço (com e sem `/` final).
3. **Authentication > Emails:** edite os textos dos e-mails (confirmação e "Reset password") para português. A ligação do e-mail de recuperação **tem de manter** `{{ .ConfirmationURL }}`.
4. **Authentication > SMTP Settings:** configure um **servidor de e-mail próprio** (por exemplo Resend, Brevo ou Mailgun). O envio incluído no Supabase é limitado a poucos e-mails por hora e serve só para testes: com vários apicultores, a confirmação e a recuperação deixam de chegar.
5. **Não** ative CAPTCHA (a app ainda não o suporta). A app **não permite mudar o e-mail** da conta (o e-mail faz parte da chave de cifra).
6. Opcional: em **Authentication > Rate Limits** ajuste os limites.

### 4. Copiar as chaves para a app
1. **Project Settings > API:** copie o **Project URL** e a chave **anon / publishable** (pública, pode ir na app). **Nunca** ponha a chave `service_role` na app.
2. Abra `config.js` (na pasta da app) e preencha `url`, `key` e `site`.
3. Em `legal` preencha o **nome do responsável pelo tratamento**, o **e-mail** para pedidos RGPD e a morada. Aparecem na Política de Privacidade da app e em `privacidade.html`.

### 5. Testar localmente
Abra a app (pasta servida por HTTPS, ou `npx serve`). Deve ver o ecrã com **E-mail** em vez de **Utilizador**. Crie uma conta, confirme o e-mail, guarde a chave de recuperação, crie dados, abra noutro navegador e entre com a mesma conta.

### 6. Publicar a versão web
Coloque a pasta (com `config.js` preenchido) em Netlify, Cloudflare Pages, GitHub Pages ou Vercel. **É obrigatório HTTPS** (a cifra do navegador só funciona em contexto seguro). Use o endereço no `site` do `config.js` e no *Site URL* do Supabase.

### 7. Android e iOS
Siga o `README.md` (Capacitor): `npm install`, `npx cap add android`, `npx cap add ios`, `npm run sync`. O `config.js` vai dentro da app. No campo `site` ponha o endereço da versão web: as ligações dos e-mails (recuperar palavra-passe, confirmar e-mail) abrem aí, e depois o utilizador volta à app e entra com a nova palavra-passe.

### 8. Lojas (lista de verificação)
- **URL da política de privacidade:** `https://<o seu endereço>/privacidade.html` (as duas lojas exigem).
- **Apagar conta dentro da app:** já existe (Definições > Conta > Apagar conta e dados da nuvem). A Apple e a Google exigem.
- **Google Play, "Segurança dos dados":** recolhe *endereço de e-mail* (gestão da conta) e *conteúdo do utilizador* (cifrado de ponta a ponta, não legível pelo fornecedor); dados cifrados em trânsito; o utilizador pode pedir a eliminação.
- **App Store, "Privacidade da app":** *Contact Info > Email Address* (ligado à identidade, funcionalidade da app, sem rastreio); *User Content* cifrado no aparelho. Não há anúncios nem rastreio.
- Idade mínima indicada na política: 16 anos.

### 9. RGPD: o que lhe cabe como responsável
Esta app dá as ferramentas (política, aceitação, exportar dados, apagar conta). Falta o lado administrativo. **Reveja com um jurista ou encarregado de proteção de dados**, em especial:
- Aceitar o **acordo de tratamento de dados (DPA)** do Supabase (no painel da organização) e confirmar a região UE.
- Ter um registo das atividades de tratamento e um procedimento para violações de dados (notificação à CNPD em 72 horas).
- Responder a pedidos de titulares em prazo (um mês): acesso/portabilidade (o utilizador exporta o ficheiro na app) e apagamento (botão na app, ou apagando o utilizador em *Authentication > Users*).
- Manter a Política atualizada (texto em `policy.json` da origem e em `privacidade.html`).

### 10. Custos e manutenção
Confirme os planos e limites atuais em supabase.com/pricing. Os projetos gratuitos podem ser **pausados por inatividade** e não incluem cópias de segurança diárias; para uma app distribuída a muitos utilizadores use um plano pago e ative as cópias. Em qualquer caso, aconselhe os utilizadores a guardarem uma **cópia em ficheiro** de tempos a tempos (Definições > Cópia de segurança).

## Painel de administração (v3.0)
Um painel web, ao estilo do wp-admin do WordPress, para o responsável da app gerir as contas. Está em **`admin/index.html`** (abra `https://<o seu endereço>/admin/`). Usa o mesmo `config.js` da app e só funciona com a conta na nuvem configurada.

**O que mostra e faz**
- **Painel:** utilizadores registados e confirmados, ativos nos últimos 7 e 30 dias, novos registos, total de apiários, colmeias e revisões de todas as contas, médias por conta, **tempo médio de utilização por conta**, contas por confirmar e suspensas, espaço ocupado na nuvem, gráficos de registos por mês e de contas ativas por dia, aparelhos e versões da app.
- **Utilizadores:** lista com pesquisa, ordenação e exportação para CSV. Em cada conta: dados da conta, sessão aberta, estatísticas e gráfico de utilização, e as ações **Enviar e-mail de recuperação de acesso**, **Confirmar e-mail**, **Terminar sessões**, **Suspender** (7 dias, 30 dias ou até reativar) / **Reativar**, **Tornar/remover administrador** e **Apagar conta** (pede para escrever o e-mail).
- **Avisos:** mensagem para todos os apicultores, que aparece no Painel da app (informação ou aviso importante, durante 1, 7 ou 30 dias ou até desativar).
- **Administradores** e **Registo de atividade** (todas as ações feitas no painel, com data e autor).

**O que o administrador NÃO vê:** os dados dos apiários. Continuam cifrados no aparelho de cada apicultor. Os números de apiários, colmeias, revisões e o tempo de uso vêm de **estatísticas de utilização** que a app (v3.0 ou mais recente) envia: só contagens, versão, tipo de aparelho e idioma. O apicultor pode desligá-las em **Definições → Estatísticas de utilização** (as já guardadas são apagadas). A Política de Privacidade já descreve isto.

**Recuperar o acesso de um apicultor:** o botão envia o e-mail normal de «nova palavra-passe» do Supabase. Depois de criar a nova palavra-passe, a app pede a **chave de recuperação** para abrir os dados. Sem essa chave (e sem nenhum aparelho com a sessão aberta) os dados não podem ser recuperados por ninguém — é o preço da cifra de ponta a ponta.

### Instalar o painel
1. **Corra de novo o `supabase.sql`** (SQL Editor > New query > Run). É seguro: acrescenta as tabelas `admins`, `usage`, `usage_daily`, `announcements`, `admin_log` e as funções do painel. Todas as funções verificam no servidor se quem chama é administrador; nenhuma tabela nova pode ser lida diretamente pelos utilizadores.
2. **Crie a sua conta na app** (se ainda não tiver) e confirme o e-mail.
3. **Torne-se administrador** — no SQL Editor, troque o e-mail e corra uma vez:
   `insert into public.admins (user_id, email) select id, email from auth.users where lower(email) = lower('o-seu-email@exemplo.pt') on conflict do nothing;`
4. Publique a pasta como até aqui (a pasta `admin/` vai junto). Abra `https://<o seu endereço>/admin/` e entre com o e-mail e a palavra-passe da app. Os outros administradores são acrescentados no próprio painel (**Administradores**).
5. Recomendado: em **Authentication > Sign In / Providers** mantenha **Confirm email** ligado, e use **SMTP próprio** (passo 3.4) para os e-mails de recuperação chegarem.

### Segurança do painel
- O painel usa só a chave pública (`anon`). **Nunca** ponha a chave `service_role` no painel nem na app.
- A palavra-passe do administrador nunca é enviada: o painel calcula o mesmo código de acesso que a app.
- A sessão fica só no separador (fecha ao fechar o separador) e o painel não fica em cache (o service worker ignora `/admin/`). Não é instalado nas apps Android/iOS.
- Se quiser, restrinja o acesso a `/admin/` no alojamento (por exemplo com uma palavra-passe extra do Netlify ou Cloudflare Access). O Supabase continua a exigir uma conta administradora.
- **Limite:** foi testado com um Postgres 16 local que imita o Supabase (esquema `auth`, papéis `anon`/`authenticated` e `auth.uid()`), não num projeto Supabase real. As funções escrevem em `auth.users` (suspender, confirmar e-mail, apagar) como a função `delete_my_account` já fazia; teste-as no seu projeto com uma conta de teste antes de usar.

## Limites a conhecer
- **Sessão única (v2.3):** a app regista na linha do cofre um *lease* com um identificador da sessão, o nome do aparelho (ex.: «Chrome · Android») e a hora. Expira ao fim de 4 minutos sem renovação (renova de 45 em 45 s) e é libertado ao sair, ao fechar ou ao esconder a app. Um aparelho **sem rede** não consegue ver nem respeitar o bloqueio: se editar offline, ao ligar-se aparece a janela de junção de conflitos, que mantém tudo o que existe nos dois lados (um registo apagado pode reaparecer).
- **Armazenamento no aparelho (v2.3):** os dados passam do `localStorage` (cerca de 5 MB) para o **IndexedDB** e a app pede armazenamento persistente (para o navegador não limpar os dados com falta de espaço). Avisa aos 70 % da quota do navegador. Continue a aconselhar a **cópia em ficheiro**: a app lembra aos 14 dias.
- **Não foi testada com um projeto Supabase real nem em telemóveis reais.** Foi testada com um servidor simulado que reproduz a API do Supabase (registo, início de sessão, renovação de sessão, tabela com segurança por linha, controlo de versões), em Chrome com ecrãs de 320 e 390 px. Faça o teste do passo 5 antes de distribuir.
- **Mudar o e-mail** da conta não é possível (crie outra conta e importe a cópia).
- Se o utilizador alterou a palavra-passe e a rede falhou a meio, a app repete a atualização da chave na próxima sincronização. Enquanto não terminar, noutro aparelho pode ser preciso usar a chave de recuperação.
- A junção de conflitos mantém tudo o que existe nos dois lados; um registo **apagado** num lado pode reaparecer.
- Contas locais antigas (só no aparelho) continuam a entrar pelo campo "e-mail (ou utilizador antigo)". Para as levar para a nuvem: guarde uma cópia em ficheiro, crie a conta na nuvem e importe a cópia.
- A conta na nuvem não faz **partilha entre pessoas**: cada conta tem os seus dados.
