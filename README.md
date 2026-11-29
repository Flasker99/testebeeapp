# Doce Mel da Ilha — Apiário (Web · Android · iOS) · versão 2.2.2

App de gestão de vários apiários e de criação de rainhas, em português, espanhol e inglês. Funciona como **PWA** (instalável) e está pronta para **apps nativas** com Capacitor. Por defeito os dados ficam só no aparelho; com a **conta na nuvem** (opcional, ver `NUVEM.md`) o mesmo utilizador vê os dados na web, no Android e no iOS. O **modo convidado** é sempre só local.

## O que inclui
- **Conta na nuvem (v2.0):** início de sessão com e-mail, dados **cifrados no aparelho** antes de seguirem para o Supabase, sincronização entre web/Android/iOS (também com alterações offline), junção de conflitos, chave de recuperação, recuperação da palavra-passe por e-mail, alterar palavra-passe, apagar conta e dados, Política de Privacidade e consentimento (RGPD). Precisa de `config.js` preenchido e do `supabase.sql`; sem isso a app funciona como antes (só local).
- Apiários, colmeias (em massa), revisões, histórico, épocas e temas.
- **Inspeção por voz com comandos (v2.1):** a app pergunta colmeia, rainha, quadros de criação e de reservas, estado e notas. Comandos (também em ES e EN):
  - «**próximo**», «**saltar**» ou «**campo seguinte**»: salta a pergunta atual (fica em branco);
  - «**guardar revisão**» ou «**guardar colmeia**»: guarda já a colmeia com o que foi respondido (botão equivalente **Guardar colmeia**);
  - depois de guardar a app pergunta «**Próxima colmeia?**»: diga o número, «**seguinte**» (a próxima da lista ainda por inspecionar; também «próxima colmeia» ou «sim») ou «**terminar**» (também «não»);
  - «**terminar**»: fecha.
  Um comando só vale quando é a **única** coisa dita; numa nota, palavras como «próximo» ou «guardar» são texto normal. Enquanto a app lê a pergunta em voz alta o microfone é ignorado, para não se ouvir a si própria.
- **Ditado livre (v2.2):** na janela da inspeção por voz toque em **Ditado livre (texto corrido)**. Fale (ou escreva) tudo no fim, em texto corrido, por exemplo: «colmeia 3, rainha presente, 8 quadros de criação, 4 de reservas, forte, vi poucas varroas». Pode falar de **várias colmeias seguidas** («colmeia 1 … colmeia 2 …»). Diga «**interpretar**» (ou toque em **Interpretar**) e a app mostra o **resumo** por colmeia (rainha, quadros de criação, quadros de reservas, estado, notas) e pergunta «**Posso gravar?**»: diga «**sim**» ou toque em **Gravar**; «**não**» ou **Corrigir** volta ao texto para o emendar; «**cancelar**» descarta. Nada é gravado antes de confirmar. Em PT, ES e EN.
  - A interpretação é feita **no próprio aparelho**, com regras (sem IA externa e sem enviar o texto para a Internet). Percebe números por extenso («oito», «vinte e cinco»), «sem rainha», «não vi a rainha», «órfã», «forte/média/fraca/núcleo», «N quadros de criação», «criação N», «N de reservas». O que não percebe fica nas **notas**.
  - Se não disser o número da colmeia (ou disser um que não existe) aparece uma **lista para escolher**; num apiário com uma só colmeia entra direto. «Não vi a rainha» **com ovos** conta como rainha presente; «não vi a rainha» sem ovos conta como «Não» (confirme no resumo).
  - **Onde está (v2.2.1):** em cada apiário aberto há o botão **✍️ Ditado livre**; também dentro da janela da **Inspeção por voz** («Ditado livre (texto corrido)»).
  - **Na Revisão em massa e na revisão de uma colmeia** há uma caixa **Ditado livre (texto corrido)**: escreva ou dite e toque em **Interpretar e preencher**. Na revisão de uma colmeia a app preenche os campos (estado, rainha, quadros, notas) para confirmar e **Guardar revisão**. Na **Revisão em massa** diga «colmeia 1 … colmeia 2 …»: a app **marca essas colmeias** e mostra, por colmeia, o que percebeu; ao tocar em **Aplicar** cada colmeia recebe os seus valores. Sem números de colmeia, o texto preenche os campos comuns e aplica-se às colmeias selecionadas. Por voz: «interpretar» e, depois, «aplicar» (ou «guardar»).
  - **Como ditar várias colmeias (v2.2.2):** comece **cada colmeia por «colmeia 3»** (ou «número 3») e faça uma **pequena pausa** entre colmeias; a app põe cada «colmeia N» numa linha nova. Percebe também erros comuns do reconhecimento de voz («como meia», «colmeja», «renha», «reino» por rainha) e números por extenso em português, espanhol e inglês, mesmo misturados («hive 3», «colmena dois»). Fale no idioma que escolheu: o reconhecimento de voz do telemóvel/Chrome usa **um só idioma** de cada vez e é ele (não a app) que mistura ou troca palavras.
  - **Notas só se quiser (v2.2.2):** o que a app não consegue encaixar num campo (rainha, quadros, estado) vai para as **notas**. Isto é intencional, para não perder nada. Desligue **Guardar o resto do texto nas notas** (no ditado livre, na revisão em massa ou na revisão de uma colmeia) e nada é guardado nas notas; a escolha fica memorizada.
  - **Inspeção por voz:** passou a mostrar **🔊 A falar… aguarde** / **🎤 A ouvir… pode falar** e, se disser algo enquanto a app fala, mostra a frase como «ignorado». Sem microfone no navegador a app indica o Ditado livre (com o microfone do teclado do telemóvel).
  - O texto por gravar não se perde com um toque fora da janela nem com Esc; só o botão **Cancelar** o descarta.
- **Colmeias:** pesquisa, filtros (em atraso, em tratamento, órfãs), ordenação, linha compacta com ações e **tipo de colmeia** (Lusitana, Reversível, Langstroth, Dadant, Outro).
- **Criação de rainhas:** calendário de lotes com **etapas configuráveis** (nome, dia, repetição, adicionar e eliminar etapas, modelo padrão para novos lotes) e **alimentação especial** como etapa. Linhagem das rainhas.
- **Alimentação:** xarope 1:1 e 2:1, bife proteico, candy, pólen, com quantidade e unidade.
- **Tratamentos e varroa**, com datas de início e retirada.
- **Colheitas por produto** (mel, cera, própole, pólen), com gráficos em Excel e PDF.
- **Agenda:** tarefas livres com repetição (diária, semanal, mensal, anual, "a cada N", data final) e vista de calendário mensal que junta tarefas, etapas de rainhas e tratamentos.
- **Mapa e meteorologia por apiário:** coordenadas GPS (escritas ou "Usar a minha localização"), ligação ao mapa e a direções, previsão a 5 dias e indicação de **bom dia para revisão** (15 °C ou mais, vento até 25 km/h, sem chuva significativa; é indicativa).
- **Lembretes** no telemóvel ou calendário `.ics`.
- **Cópia de segurança em ficheiro** (.json) com aviso quando passam 14 dias sem cópia.
- **Guia passo a passo** no primeiro arranque: ilumina cada botão e explica onde clicar (10 passos; aparece uma vez por conta e pode ser revisto em Definições > Manual e guia).
- **Manual em PDF** (27 páginas, com capturas de ecrã numeradas) em português, espanhol e inglês: Definições > Manual e guia > Manual em PDF. Segue o idioma da app e vai embutido no ficheiro da app.
- Relatório do apiário em PDF e boletim "modelo de apoio" para a comunicação 04/AP/DRAg.

## 0. Ativar a conta na nuvem (opcional)
Leia `NUVEM.md`: criar o projeto Supabase (região UE), correr `supabase.sql`, preencher `config.js`, configurar o envio de e-mails e publicar. Ficheiros: `config.js` (URL e chave pública do projeto + dados do responsável pelo tratamento), `supabase.sql` (tabela e regras de segurança), `privacidade.html` (política de privacidade para as lojas).

## 1. Versão web (5 minutos)
A app precisa de **HTTPS**. Arraste esta pasta (sem `node_modules`) para Netlify Drop, Cloudflare Pages ou GitHub Pages.

## 2. Android e iOS sem lojas (PWA)
- **Android (Chrome):** abrir o endereço > menu ⋮ > *Instalar aplicação*.
- **iPhone/iPad (Safari):** abrir o endereço > Partilhar > *Adicionar ao ecrã principal*.

## 3. Apps nativas (Capacitor)
Precisa de Node.js 20+. Android: Android Studio (e conta Google Play, 25 USD, uma vez). iOS: Mac com Xcode (e conta Apple Developer, 99 USD/ano).
```
npm install
npx cap add android
npx cap add ios        # só num Mac
npm run android        # sincroniza e abre o Android Studio
npm run ios            # sincroniza e abre o Xcode
```
Depois de **cada** alteração à app, corra `npm run sync`. Identificador: `pt.docemeldailha.apiario` (mude em `capacitor.config.json` antes do `cap add`).

Plugins usados: `@capacitor/local-notifications` (lembretes), `@capacitor/filesystem` + `@capacitor/share` (guardar cópias de segurança e relatórios) e `@capacitor/geolocation` (localização do apiário).

### Permissões
**Android** (`android/app/src/main/AndroidManifest.xml`, confirme que existem):
- `android.permission.POST_NOTIFICATIONS` (Android 13+, a app pede ao ativar lembretes)
- `android.permission.SCHEDULE_EXACT_ALARM` (avisos à hora marcada)
- `android.permission.ACCESS_COARSE_LOCATION` e `android.permission.ACCESS_FINE_LOCATION`

**iOS** (`ios/App/App/Info.plist`):
- `NSLocationWhenInUseUsageDescription` — por exemplo: "Para guardar a localização do apiário e mostrar a meteorologia."
- As notificações pedem permissão em Definições > Lembretes.

## Privacidade e Internet
- **Sem `config.js` preenchido:** a app abre com **login local** (utilizador + palavra-passe, mín. 8 caracteres) ou **convidado**. Cada conta local é cifrada com AES-256-GCM (chave derivada da palavra-passe com PBKDF2-SHA256, 600 000 iterações). Não há servidor da app e **os dados nunca saem do aparelho**.
- **Com a conta na nuvem:** os dados são cifrados no aparelho (AES-256-GCM, chave aleatória protegida pela palavra-passe e pela chave de recuperação) e só o bloco cifrado vai para o Supabase, com o e-mail e um código de acesso derivado. **A palavra-passe nunca é enviada.** O administrador do Supabase não lê os dados. Sem a palavra-passe e sem a chave de recuperação os dados **não se recuperam**.
- **Modo convidado:** os dados ficam só no aparelho, em texto simples, e **nunca** se ligam ao servidor, mesmo com a nuvem ativa.
- A Internet só é usada quando **o utilizador pede**, depois de aceitar um aviso (revogável em Definições > Mapa e meteorologia):
  - **Meteorologia:** as coordenadas, arredondadas a cerca de 1 km, vão para `api.open-meteo.com` (Open-Meteo, gratuito para uso não comercial; para uso comercial é preciso licença).
  - **Mapa:** o aparelho pede mosaicos a `tile.openstreetmap.org` (recebem a zona vista e o IP). Atribuição "© OpenStreetMap" visível. Se distribuir a app a muitas pessoas, use um fornecedor de mosaicos próprio ou pago, porque a política de utilização do OpenStreetMap limita o uso intensivo.
  - **Links "Abrir no mapa" e "Como chegar":** abrem o OpenStreetMap e o Google Maps no navegador, só ao tocar.
- Ao abrir, a app pede os tipos de letra ao Google Fonts. Sem Internet usa os tipos de letra do sistema. Para eliminar este pedido, guarde os tipos de letra dentro da pasta da app.
- A cache offline (`sw.js`) guarda só a app e os tipos de letra. A meteorologia e o mapa vão sempre à rede.

## Limites a conhecer
- O **ficheiro da app** ficou com cerca de 8 MB por causa dos três manuais em PDF embutidos; a primeira abertura em rede móvel demora mais. Depois fica em cache (sem Internet continua a abrir).
- O **guia do primeiro arranque** abre sozinho uma vez por conta (e uma vez no modo convidado). A marca fica guardada no navegador/aparelho: se limpar os dados, volta a aparecer.
- O **manual** (v2.2) tem texto atualizado para a conta na nuvem, os comandos de voz e o ditado livre. As capturas são da versão 1.5, exceto o ecrã de entrada (nuvem) e o ecrã da inspeção por voz (v2.1); as restantes mostram o modo convidado. O capítulo técnico da conta na nuvem está em `NUVEM.md`. Se mudar a app, as imagens do manual deixam de coincidir.
- A **conta na nuvem não foi testada com um Supabase real**, só com um servidor simulado da mesma API. Faça o teste do passo 5 de `NUVEM.md`. A Política de Privacidade é um **modelo** e deve ser revista por um jurista antes de distribuir.
- **Não foi testada em telemóveis reais** (Android/iPhone) nem aberta no Microsoft Excel. Foi testada em Chrome (computador e emulação de ecrãs de 320, 390 e 768 px). Use a lista abaixo.
- Se o sistema limpar os dados do navegador, as contas **locais** e o modo convidado perdem os dados (as contas na nuvem recuperam-se a partir do servidor). **Faça cópias de segurança.** O iOS pode apagar dados de PWAs pouco usadas.
- **Ditado livre:** o interpretador usa regras, não compreensão geral da língua: frases muito invulgares ou muito longas podem ficar só nas notas; **confira sempre o resumo** antes de gravar. Não foi testado com um microfone real (só com voz simulada).
- **Voz:** funciona no Chrome/Android e no Safari do iPhone, **não** na PWA instalada no iPhone nem na app nativa (para a app nativa, junte `@capacitor-community/speech-recognition`).
- **Lembretes no iOS:** o sistema guarda no máximo 64 avisos agendados. A app agenda os 60 mais próximos e reagenda sempre que é aberta.
- **Meteorologia e mapa** precisam de Internet. Dentro de páginas incorporadas ou publicadas com restrições, o acesso externo e a localização podem estar bloqueados; a app mostra uma mensagem e continua a funcionar.
- O **boletim** é um modelo de apoio ao preenchimento; confirme sempre o formulário oficial em vigor.
- A previsão e a indicação de "bom dia para revisão" são indicativas.

## Lista de testes em telemóvel real
**Android** e **iPhone** (marque cada ponto):
1. Instalar/abrir a app. Criar conta, sair, entrar. Modo convidado.
2. Criar apiário com 10 colmeias. Pesquisar, filtrar e ordenar. Mudar o tipo de uma colmeia.
3. Fazer uma revisão. Registar uma alimentação (xarope e bife proteico).
4. Criar um lote de rainhas. Editar etapas (mudar nome e dias, eliminar uma, adicionar alimentação especial).
5. Criar tarefas livres: simples, semanal e mensal. Ver no calendário e concluir.
6. Lembretes: ativar, aceitar a permissão, "Testar aviso", fechar a app e esperar o aviso.
7. Cópia de segurança: exportar, ver onde ficou o ficheiro, importar noutra conta e confirmar os dados.
8. Colheitas por produto. Exportar Excel e PDF; abrir os ficheiros.
9. Relatório do apiário e boletim em PDF; confirmar acentos e tabelas.
10. Mapa e meteorologia: "Usar a minha localização" (aceitar permissão), "Ver meteorologia", "Mostrar mapa", "Abrir no mapa", "Como chegar".
11. Rodar o ecrã; testar tema escuro e os três idiomas.
12. Guia do primeiro arranque: criar uma conta nova, ver o guia (Seguinte, Anterior, Saltar). Em Definições, **Ver o guia passo a passo** e **Manual em PDF** (nos três idiomas): guardar o ficheiro e abri-lo no leitor de PDF.
13. Com o telemóvel em modo avião: a app abre e os dados aparecem; a meteorologia mostra aviso de falta de ligação.
14. **Conta na nuvem** (com `config.js` preenchido): criar conta, confirmar o e-mail, guardar a chave de recuperação, criar dados; entrar com a mesma conta no outro sistema (web, Android, iOS) e ver os dados; alterar no telemóvel e ver no computador (☁ no cabeçalho); modo avião: editar e depois ligar a rede e ver o envio; alterar palavra-passe; "Esqueci a palavra-passe" com a chave; apagar conta.
