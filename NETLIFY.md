# Publicar no Netlify

A versão web da app (e o painel de administração em `/admin/`) pode ser publicada no Netlify de duas maneiras:

- **A — Ligada ao GitHub (recomendado).** Cada alteração enviada para o GitHub é publicada sozinha, e a configuração da nuvem fica nas variáveis do Netlify.
- **B — Arrastar a pasta (Netlify Drop).** Não precisa de GitHub. Para atualizar, volta a arrastar a pasta.

O site precisa de **HTTPS**. O Netlify dá-o automaticamente, também com domínio próprio. A cifra dos dados só funciona em HTTPS.

## O que é publicado

A build (`node scripts/netlify-build.js`) cria a pasta `dist` só com o que o site precisa:

| Ficheiro | Para quê |
|---|---|
| `index.html` | a app |
| `sw.js`, `manifest.webmanifest`, `icons/` | instalar a app no telemóvel e usá-la sem rede |
| `config.js` | ligação à nuvem (Supabase): só a chave **pública** |
| `privacidade.html` | Política de Privacidade |
| `admin/index.html` | painel de administração |
| `_headers`, `_redirects` | segurança e cache (regras do Netlify) |

Ficam **fora** do site: `supabase.sql`, `NUVEM.md`, `package.json`, `capacitor.config.json`, `assets/`, `scripts/` e as pastas Android/iOS.

A build **pára com erro** se encontrar no `config.js` uma chave secreta do Supabase (`sb_secret_…` ou `service_role`).

---

## A — Ligado ao GitHub

1. Envie o repositório para o GitHub (veja `GITHUB.md`). O `config.js` do repositório pode ficar vazio.
2. Em <https://app.netlify.com> escolha **Add new site › Import an existing project › GitHub** e escolha o repositório.
3. O Netlify lê o `netlify.toml` e preenche os campos sozinho:
   - Build command: `node scripts/netlify-build.js`
   - Publish directory: `dist`
4. Se usar a conta na nuvem, antes de publicar abra **Site configuration › Environment variables** e crie:

   | Variável | Valor |
   |---|---|
   | `SUPABASE_URL` | Project URL do Supabase, por exemplo `https://abcdefgh.supabase.co` |
   | `SUPABASE_KEY` | chave **pública** `anon` ou `sb_publishable_…`. **Nunca** a `service_role` / `sb_secret_…` |
   | `SITE_URL` | opcional. O endereço do site, por exemplo `https://docemel.netlify.app/`. Sem ela usa-se o endereço principal do Netlify |
   | `LEGAL_NAME`, `LEGAL_EMAIL`, `LEGAL_ADDRESS` | opcional. O responsável pelos dados, que aparece na Política de Privacidade |

   Com estas variáveis, o `config.js` é gerado na build, e o do repositório é ignorado. Sem elas, usa-se o `config.js` do repositório tal como está.
5. Carregue em **Deploy**. Depois de mudar variáveis, use **Deploys › Trigger deploy › Deploy site** para aplicar.

O GitHub Pages (`.github/workflows/pages.yml`) continua a funcionar. Se publicar só no Netlify, pode desligá-lo em *Settings › Pages* no GitHub.

## B — Arrastar a pasta (Netlify Drop)

1. Descompacte `apiario-netlify.zip`. Fica uma pasta `apiario-netlify`.
2. Se usar a conta na nuvem, abra `apiario-netlify/config.js` num editor de texto e preencha:
   - `url`
   - `key` (só a chave pública)
   - `site`
   - `legal`
3. Abra <https://app.netlify.com/drop> e arraste a **pasta** `apiario-netlify` (não o zip).
4. Se ainda não sabia o endereço, ele aparece agora (por exemplo `https://nome-aleatorio.netlify.app`). Pode mudá-lo em **Site configuration › Change site name**. Ponha o endereço em `site` no `config.js` e arraste a pasta outra vez, em **Deploys › arrastar para atualizar**.

Não arraste a pasta `apiario-app` nem o repositório inteiro. Assim publicaria também ficheiros internos.

---

## Depois de publicar: Supabase

No Supabase, em **Authentication › URL Configuration**:

- **Site URL**: o endereço do Netlify, por exemplo `https://docemel.netlify.app/`.
- **Redirect URLs**: acrescente `https://docemel.netlify.app/**`. Se tiver domínio próprio, acrescente também esse.

Sem isto, as ligações dos e-mails (confirmar conta, recuperar acesso) apontam para o sítio errado.

Para as apps Android e iOS, o `site` do `config.js` delas também deve ser este endereço.

## Painel de administração

- Abre em `https://o-seu-site/admin/`. Entra com a sua conta da app, que tem de estar marcada como administradora no Supabase (veja `NUVEM.md`, secção «Painel de administração»).
- O painel nunca fica em cache e pede aos motores de busca para não o indexar.
- Se quiser uma barreira extra, o Netlify permite proteger o site com palavra-passe (*Site configuration › Access & security › Password protection*; depende do plano). Isso protege o site inteiro, a app incluída.

## Domínio próprio

Em **Domain management › Add a domain** siga as instruções do Netlify. O certificado HTTPS é criado sozinho.

Depois de ligar o domínio, atualize:

- `SITE_URL` (ou o `site` no `config.js`);
- no Supabase, o Site URL e as Redirect URLs.

## Atualizações da app

O `index.html`, o `sw.js` e o `config.js` são servidos sem cache. Assim, quem tem a app instalada recebe a versão nova na próxima abertura com rede.

## Cabeçalhos de segurança (`netlify/_headers`)

- `X-Content-Type-Options: nosniff`
- `Referrer-Policy: strict-origin-when-cross-origin`
- `X-Frame-Options: DENY` e `frame-ancestors 'none'`: o site não pode ser metido dentro de outro site.
- `Permissions-Policy`: câmara (leitura de QR), microfone (ditado) e localização só para o próprio site.
- `Strict-Transport-Security`: obriga a HTTPS.

## Limites

- Não foi testado num site Netlify real, só localmente com a mesma pasta `dist`:
  - app e painel abrem;
  - o service worker regista-se;
  - os ficheiros internos dão 404.
- Os ficheiros `_headers`/`_redirects` seguem o formato documentado do Netlify. Depois da primeira publicação, confirme em **Deploys › (o deploy) › Deploy summary** que aparece a regra de redirecionamento e as regras de cabeçalhos processadas.
