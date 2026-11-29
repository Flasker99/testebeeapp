# Publicar a app no GitHub (passo a passo)

Esta pasta já vem pronta. O GitHub vai guardar os ficheiros e, com o **GitHub Pages**, publicar a versão web em `https://SEU-UTILIZADOR.github.io/NOME-DO-REPOSITORIO/`. Sempre que alterar um ficheiro, a app é republicada sozinha (o ficheiro `.github/workflows/pages.yml` trata disso).

O mesmo endereço web serve para instalar a app no Android e no iPhone (PWA). As apps nativas (Google Play e App Store) compilam-se a partir desta mesma pasta, como descrito no `README.md`.

## 1. Criar a conta no GitHub (uma vez, grátis)
Tem de ser a própria pessoa a criar a conta, porque o GitHub pede a aceitação dos termos, um teste anti-robô e a confirmação do e-mail.
1. Abra https://github.com/signup.
2. Indique o e-mail (pode ser o mesmo que usa no Claude), crie uma palavra-passe e escolha um nome de utilizador. O nome de utilizador aparece no endereço da app, por isso escolha com calma (por exemplo `docemeldailha`).
3. Resolva o teste, abra o e-mail que o GitHub envia e escreva o código de confirmação.
4. Ative a **verificação em dois passos**: Settings › Password and authentication › Two-factor authentication.

## 2. Criar o repositório
1. Em https://github.com/new escreva o nome (por exemplo `apiario`).
2. Escolha **Public**. O GitHub Pages grátis só funciona em repositórios públicos (nos privados precisa de um plano pago). O que fica público é o código da app, não os dados das colmeias.
3. **Não** marque "Add a README", ".gitignore" nem "license" (a pasta já traz o que é preciso).
4. Toque em **Create repository**.

## 3. Enviar os ficheiros (escolha uma opção)

### Opção A: pelo navegador (a mais simples)
1. No repositório vazio, toque em **uploading an existing file**.
2. Descompacte o ZIP e arraste **o conteúdo** da pasta `doce-mel-apiario` (os ficheiros e as pastas `icons`, `scripts` e `.github`) para a janela.
3. Em baixo, toque em **Commit changes**.
4. **Confirme que a pasta `.github` chegou**: no repositório deve existir `.github/workflows/pages.yml`. Algumas máquinas não arrastam pastas ocultas. Se faltar, toque em **Add file › Create new file**, escreva o nome `.github/workflows/pages.yml` (as barras criam as pastas), cole lá o conteúdo do ficheiro do ZIP e faça **Commit**.

### Opção B: GitHub Desktop (visual, Windows e Mac)
1. Instale o GitHub Desktop e entre com a sua conta.
2. **File › Add local repository**, escolha a pasta `doce-mel-apiario` (aceite "create a repository").
3. **Commit to main**, depois **Publish repository** (deixe "Keep this code private" **desmarcado**).

### Opção C: linha de comandos
Dentro da pasta descompactada:
```
git init -b main
git add .
git commit -m "Primeira versão"
git remote add origin https://github.com/SEU-UTILIZADOR/apiario.git
git push -u origin main
```
Se pedir palavra-passe, use um *Personal access token* (Settings › Developer settings) ou instale o `gh` e corra `gh auth login`.

## 4. Ligar o GitHub Pages
1. No repositório: **Settings › Pages**.
2. Em **Build and deployment › Source** escolha **GitHub Actions**.
3. Abra o separador **Actions**. Deve ver "Publicar a app (GitHub Pages)" a correr. Se não correr (ou se falhou antes de ativar o Pages), toque nele e depois em **Run workflow** (ou **Re-run all jobs**).
4. Ao fim de 1 a 2 minutos fica verde e o endereço aparece em **Settings › Pages**: `https://SEU-UTILIZADOR.github.io/apiario/`. Abra-o: a app já funciona no **modo local** (sem contas na nuvem).

## 5. Ativar as contas na nuvem (opcional)
Faça primeiro o `NUVEM.md` (criar o projeto Supabase e correr o `supabase.sql`). Depois:
1. No repositório abra `config.js` e toque no lápis (Edit).
2. Preencha:
   - `url`: o Project URL do Supabase;
   - `key`: a chave **pública** (`anon` ou `publishable`);
   - `site`: o endereço da app no GitHub Pages, com `/` no fim. É obrigatório para as apps Android e iOS;
   - `legal`: nome, e-mail e morada do responsável pelo tratamento de dados.
3. **Commit changes**. Em 1 a 2 minutos a app republica-se com contas na nuvem.
4. No Supabase, em **Authentication › URL Configuration**, ponha o endereço da app em **Site URL** e acrescente `https://SEU-UTILIZADOR.github.io/apiario/**` em **Redirect URLs**.

A chave pública pode (e tem de) estar no `config.js`: é pública por desenho e os dados ficam protegidos pelas regras de segurança do `supabase.sql`. **Nunca** ponha a chave `service_role` ou `secret`. O deploy recusa-se a publicar se a encontrar.

## 6. Instalar no telemóvel (sem lojas)
- **Android (Chrome):** abrir o endereço › menu ⋮ › *Instalar aplicação*.
- **iPhone/iPad (Safari):** abrir o endereço › Partilhar › *Adicionar ao ecrã principal*.

## 7. Apps nativas (Google Play e App Store)
Siga a secção "Apps nativas" do `README.md` e a lista das lojas no `NUVEM.md`. Antes, confirme que o `config.js` está preenchido (incluindo `site`), porque o `npm run sync` copia esse ficheiro para dentro da app. Para o iOS precisa de um Mac com Xcode.

## 8. Atualizar a app mais tarde
Substitua o `index.html` (e, se vier novo, o `sw.js`) no GitHub: **Add file › Upload files** ou arraste para a pasta no GitHub Desktop, e faça Commit. A republicação é automática. Quem tiver a app instalada recebe a nova versão ao abrir a app duas vezes. O `index.html` é a app inteira: contém o código e os manuais em PDF.

## 9. Segurança e privacidade
- Não ponha no repositório: cópias de segurança (`.json`), a chave `service_role`, ficheiros `.keystore`/`.jks` (Android) ou certificados da Apple. O `.gitignore` já bloqueia os mais comuns.
- Os dados dos apicultores nunca passam pelo GitHub. Vão (cifrados) para o Supabase, ou ficam só no aparelho (convidado).
- Sem ficheiro de licença, o código fica "todos os direitos reservados": outros podem ver mas não reutilizar. Se quiser outra licença: **Add file › Create new file**, nome `LICENSE`, e o GitHub oferece modelos.
- O GitHub Pages não se destina a lojas online nem a serviços comerciais. Para uma app gratuita de apoio a apicultores serve. Se vier a cobrar pela app, publique a mesma pasta no Cloudflare Pages ou Netlify, ou num alojamento próprio. Um domínio próprio configura-se em Settings › Pages › Custom domain.

## 10. Problemas comuns
| Sintoma | Causa e solução |
|---|---|
| O endereço dá "404" | O Pages não está ativo: Settings › Pages › Source = GitHub Actions, e volte a correr o workflow. |
| Actions falha em "Configurar o Pages" | Mesmo caso: ative o Pages (passo 4) e use Re-run all jobs. |
| Actions falha em "Montar o site" | O `config.js` tem uma chave secreta. Apague-a e use a chave pública. Se esteve no GitHub, **gere uma chave nova no Supabase**. |
| Fiz alterações e continuo a ver a versão antiga | Feche e abra a app duas vezes (a primeira abertura descarrega, a segunda mostra). |
| O e-mail de recuperação abre um endereço que não existe | Falta o `site` no `config.js` ou o endereço em Redirect URLs no Supabase. |
| A pasta `.github` não chegou | Crie o ficheiro à mão (passo 3, opção A, ponto 4). |
