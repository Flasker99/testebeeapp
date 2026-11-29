# Doce Mel da Ilha — Apiário (Web · Android · iOS) · versão 2.3.7

App de gestão de vários apiários e de criação de rainhas, em português, espanhol e inglês. Funciona como **PWA** (instalável) e está pronta para **apps nativas** com Capacitor. Por defeito os dados ficam só no aparelho; com a **conta na nuvem** (opcional, ver `NUVEM.md`) o mesmo utilizador vê os dados na web, no Android e no iOS. O **modo convidado** é sempre só local.

## O que inclui
- **Novidades da v2.3.7 (árvore genética):** no separador **Rainhas**, por baixo de «Rainhas por ano», há a **Árvore genética**: cada árvore começa numa **colmeia mãe** e mostra todas as descendentes (filhas, netas e seguintes), mesmo de outros apiários, com o estado, o ano e a cor da rainha, o número de descendentes e, quando a ligação vem de um lote de criação, «via lote …». A mãe de cada colmeia vem do campo «Rainha» (lote de criação com colmeia mãe, outra colmeia ou origem externa). Cada ramo fecha e abre (também pelo teclado); o nome leva à colmeia e **Linhagem** abre o diálogo para mudar a origem (a árvore atualiza-se ao gravar). As colmeias sem mãe nem descendentes ficam num grupo à parte, agrupadas pela origem da rainha (lote, linha genética, origem externa, mãe removida ou sem origem). Dados incoerentes (A filha de B e B filha de A) não bloqueiam: o ciclo é cortado e assinalado. Mostra até 400 colmeias e 60 gerações, e diz quantas ficaram de fora.
- **Novidades da v2.3.6 (tratamentos):** na **Revisão em massa**, ao escolher o tipo de tratamento passa a indicar o **Início** (hoje por omissão) e o **Fim do tratamento** (opcional): os dois aparecem na **Agenda** («Início do tratamento» e «Retirada prevista», com as colmeias abrangidas). Dá para **finalizar tratamentos** de três maneiras: (1) na própria Revisão em massa, com a caixa **«Finalizar o tratamento em curso nas colmeias selecionadas»** e a data de fim (só aparece quando há tratamentos em curso); (2) numa **colmeia**, com o botão **«Finalizar tratamento»** (só aparece se a colmeia tem um tratamento em curso); (3) na lista de tratamentos ou na Agenda, com **«Marcar como retirado»**, que agora abre uma janela com a data de fim e as colmeias a finalizar. Quando só se finaliza uma parte das colmeias, o tratamento divide-se em dois registos (o concluído, com a data de fim, e o que continua em curso nas restantes). A data de fim nunca é futura nem anterior ao início.
- **Novidades da v2.3.6 (auditoria):** nota sobre o microfone na primeira utilização do ditado (o áudio pode ser enviado ao fornecedor do reconhecimento de voz do navegador; a app só guarda texto) e parágrafo equivalente na política de privacidade (nos 3 idiomas); atribuição **Open-Meteo.com (CC BY 4.0)** junto da previsão; aviso **«Há uma nova versão da app»** com «Atualizar agora»; identificadores de registos gerados com `crypto.getRandomValues` (10 carateres); o apóstrofo passa a ser escapado em todo o HTML; a caixa de ditado livre tem nome acessível; os cabeçalhos «summary» têm 44 px de altura; os cartões do Painel abrem com Tab + Enter/Espaço; **Esc** fecha o diálogo de cima (e não o de baixo); animações respeitam «reduzir movimento»; o pacote leva uma política CSP mínima (`object-src`, `base-uri`, `form-action` e `frame-src` a «none») e o `sw.js` deixou de mencionar as fontes da Google. Limite da Open-Meteo: a API gratuita é só para **uso não comercial**; se distribuir a app a terceiros ou a usar no negócio, veja a licença/plano pago em open-meteo.com.
- **Novidades da v2.3.5:** na **Revisão em massa**, a **Rainha presente**, os **Quadros de criação** e os **Quadros de reservas** passam a ter, como o **Estado**, a primeira opção **«Manter … atual»** (por omissão): só muda o que escolher. Há também um bloco opcional **Tratamento**: escolha o **Tipo de tratamento** (Varroa ou Outro) e o **Produto** (com sugestões como Apivar ou Apiguard) e a app cria um tratamento, com início hoje, **só nas colmeias selecionadas** (aparece em Tratamentos do apiário, com «Marcar como retirado»). Sem tipo escolhido não é criado nenhum tratamento; se escolher o tipo sem indicar o produto, a app avisa e não grava nada. A revisão de uma colmeia isolada e o «Estado em massa» ficam como estavam.
- **Novidades da v2.3.4:** na **Estatísticas do apiário > Ver tabela por colmeia**, cada colmeia aparece agora **como quando se abre a colmeia**: bolinha da cor da rainha, estado, «Rainha: ano (cor) · Última inspeção», a **faixa de quadros com o C (criação) e o R (reservas)** da última revisão, a legenda e o mel colhido. Sem quadros registados não há faixa (igual à colmeia). A faixa usa a última revisão guardada com quadros, tal como na colmeia.
- **Novidades da v2.3.3:** **letras nas cores dos quadros.** Na faixa de quadros de cada colmeia, cada célula castanha tem um **C** (criação) e cada célula amarela um **R** (reservas); a legenda por baixo também leva a letra (**C** Criação · **R** Reservas). O mesmo nas legendas e nos gráficos das estatísticas da colmeia e do apiário (a letra aparece no fim de cada linha). Em inglês as letras são **B** (brood) e **S** (stores). Assim os dois tipos distinguem-se sem depender da cor. Contraste das letras ≥ 4,5:1 nos dois temas.
- **Novidades da v2.3.2:** **estatísticas por apiário.** Em cada apiário aberto há o botão **Estatísticas** (junto de «Etiquetas QR»). Mostra, calculado no aparelho a partir dos dados do apiário:
  - **Resumo:** colmeias, **por inspecionar** (usa os dias da época em Definições), revisões nos últimos 12 meses, colmeias com rainha registada e idade média, **rainha vista** (%), média de quadros de criação e de reservas (última revisão de cada colmeia), **mel colhido este ano**, última leitura de varroa e tratamentos em curso.
  - **Gráficos:** estado das colmeias, rainhas por ano (com a cor internacional), **revisões por mês** (12 meses), **quadros médios por mês**, varroa (média de cada dia, com a linha de referência de 3 %) e **mel por ano**.
  - **Listas:** tipos de colmeia, colheitas por produto e por ano, **colmeias com mais mel**, tratamentos por produto, alimentação deste ano e **colmeias a precisar de atenção** (sem inspeção há muito tempo, órfã ou sem rainha registada, fraca, rainha com 3 anos ou mais, retirada de tratamento em atraso), cada uma com um botão para as estatísticas da colmeia. Há ainda uma tabela com uma linha por colmeia.
  - **Limites:** a «média de quadros» é das revisões onde os quadros foram preenchidos; as colheitas do apiário inteiro (sem colmeia) entram nos totais de mel mas não no ranking por colmeia; «mel por colmeia este ano» usa o número de colmeias atuais. Os valores dependem de ter registado as revisões, a varroa e as colheitas.
- **Novidades da v2.3.1:** o **manual em PDF foi retirado** (nos três idiomas). Fica só o **guia passo a passo** dentro da app (Definições > Guia passo a passo). O ficheiro da app passou de cerca de 11 MB para cerca de 0,56 MB (já com as fontes), por isso abre muito mais depressa na primeira vez.
  - **Fontes locais (corrige o erro das fontes):** as letras **Nunito** (texto) e **Fraunces** (títulos) vão **dentro da app** (subconjunto latino, ~100 KB). Deixou de haver pedidos ao Google Fonts: a app já não envia o endereço IP do utilizador à Google ao abrir, e as letras aparecem certas **sem Internet** e em ambientes que bloqueiam a Google. Licença SIL OFL 1.1 (ficheiro `FONTS-OFL.txt`).
- **Novidades da v2.3.0:**
  - **Dados no IndexedDB (sem o teto de ~5 MB do localStorage):** os dados migram sozinhos na primeira abertura (a cópia antiga só se apaga depois de confirmar que a nova está igual). A app **pede armazenamento persistente** (para o navegador não limpar os dados) e **avisa aos 70 %** da quota. Em Definições > Armazenamento vê o uso e o estado. A **cópia de segurança em ficheiro** continua aconselhada (a app lembra aos 14 dias).
  - **Sessão única:** a mesma conta não fica aberta em dois separadores nem em dois aparelhos ao mesmo tempo. Quem abre depois pode **«Usar aqui»** (o outro fica em pausa, sem perder o que já estava gravado). Na nuvem usa um «lease» na linha do cofre (**corra outra vez `supabase.sql`**, ver `NUVEM.md`).
  - **Rainhas por ano:** vista **Rainhas por ano** com a **cor internacional** de marcação (branco, amarelo, vermelho, verde, azul) e idade; as mais velhas ficam destacadas. Ao ligar uma colmeia a um lote, o ano do lote preenche o da rainha (se estiver vazio).
  - **Linhagem nos lotes:** em cada lote vê a colmeia mãe, a linha genética, a origem da mãe e as rainhas já instaladas (apiário › colmeia, ano).
  - **Códigos QR nas colmeias:** botão **QR** em cada colmeia e **Etiquetas QR** (PDF com todas as colmeias do apiário). O código só leva identificadores. Ao ler com a câmara do telemóvel abre a app na colmeia; dentro da app há **📷 Ler código QR**. Defina o endereço público da app em Definições (sem ele o código só funciona dentro da app).
  - **Estatísticas por colmeia:** botão **Estatísticas** (revisões, rainha vista, quadros de criação e reservas, estado ao longo do tempo, varroa, colheitas e tratamentos).
  - **Avisos do IPMA:** no apiário e no Painel (Açores e Continente). Escolhe a zona; as coordenadas **não** são enviadas ao IPMA.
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
  - **Na revisão de uma colmeia** há uma caixa **Ditado livre (texto corrido)**: escreva ou dite e toque em **Interpretar e preencher**; a app preenche os campos (estado, rainha, quadros, notas) para confirmar e **Guardar revisão**. Por voz: «interpretar» e, depois, «aplicar» (ou «guardar»). **A Revisão em massa (v2.2.3) não tem voz nem ditado: preenche-se só pelos campos** (estado, rainha, quadros, notas) e aplica-se às colmeias que marcar.
  - **Como ditar várias colmeias (v2.2.2):** comece **cada colmeia por «colmeia 3»** (ou «número 3») e faça uma **pequena pausa** entre colmeias; a app põe cada «colmeia N» numa linha nova. Percebe também erros comuns do reconhecimento de voz («como meia», «colmeja», «renha», «reino» por rainha) e números por extenso em português, espanhol e inglês, mesmo misturados («hive 3», «colmena dois»). Fale no idioma que escolheu: o reconhecimento de voz do telemóvel/Chrome usa **um só idioma** de cada vez e é ele (não a app) que mistura ou troca palavras.
  - **Notas só se quiser (v2.2.2):** o que a app não consegue encaixar num campo (rainha, quadros, estado) vai para as **notas**. Isto é intencional, para não perder nada. Desligue **Guardar o resto do texto nas notas** (no ditado livre ou na revisão de uma colmeia) e nada é guardado nas notas; a escolha fica memorizada.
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
- **Guia passo a passo** no primeiro arranque: ilumina cada botão e explica onde clicar (10 passos; aparece uma vez por conta e pode ser revisto em Definições > Guia passo a passo).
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
- `android.permission.CAMERA` (ler códigos QR dentro da app; a app nunca grava imagens)

**iOS** (`ios/App/App/Info.plist`):
- `NSLocationWhenInUseUsageDescription` — por exemplo: "Para guardar a localização do apiário e mostrar a meteorologia."
- `NSCameraUsageDescription` — por exemplo: "Para ler os códigos QR das colmeias."
- As notificações pedem permissão em Definições > Lembretes.

## Privacidade e Internet
- **Sem `config.js` preenchido:** a app abre com **login local** (utilizador + palavra-passe, mín. 8 caracteres) ou **convidado**. Cada conta local é cifrada com AES-256-GCM (chave derivada da palavra-passe com PBKDF2-SHA256, 600 000 iterações). Não há servidor da app e **os dados nunca saem do aparelho**.
- **Com a conta na nuvem:** os dados são cifrados no aparelho (AES-256-GCM, chave aleatória protegida pela palavra-passe e pela chave de recuperação) e só o bloco cifrado vai para o Supabase, com o e-mail e um código de acesso derivado. **A palavra-passe nunca é enviada.** O administrador do Supabase não lê os dados. Sem a palavra-passe e sem a chave de recuperação os dados **não se recuperam**.
- **Modo convidado:** os dados ficam só no aparelho, em texto simples, e **nunca** se ligam ao servidor, mesmo com a nuvem ativa.
- A Internet só é usada quando **o utilizador pede**, depois de aceitar um aviso (revogável em Definições > Mapa e meteorologia):
  - **Meteorologia:** as coordenadas, arredondadas a cerca de 1 km, vão para `api.open-meteo.com` (Open-Meteo, gratuito para uso não comercial; para uso comercial é preciso licença).
  - **Mapa:** o aparelho pede mosaicos a `tile.openstreetmap.org` (recebem a zona vista e o IP). Atribuição "© OpenStreetMap" visível. Se distribuir a app a muitas pessoas, use um fornecedor de mosaicos próprio ou pago, porque a política de utilização do OpenStreetMap limita o uso intensivo.
  - **Avisos do IPMA:** o aparelho pede a lista nacional de avisos a `api.ipma.pt` (sem coordenadas, sem cookies); a zona é escolhida no aparelho. Fonte: IPMA (https://www.ipma.pt). O IPMA indica que os dados abertos são para uso não comercial e com citação da fonte: confirme os termos em vigor se distribuir a app.
  - **Links "Abrir no mapa" e "Como chegar":** abrem o OpenStreetMap e o Google Maps no navegador, só ao tocar.
- **Tipos de letra (v2.3.1):** vão dentro da app; ao abrir, a app já não faz nenhum pedido à Internet (testado: zero pedidos externos nos três idiomas). Os pedidos de rede que existem (meteorologia, mapa, avisos do IPMA, conta na nuvem) só acontecem quando o utilizador os usa. O desenho das letras vem de uma versão fixa (Fraunces sem o eixo de tamanho óptico): os títulos podem ter pequenas diferenças de traço em relação à versão anterior. Não foi testado com ecrãs reais.
- A cache offline (`sw.js`) guarda só a app e os tipos de letra. A meteorologia e o mapa vão sempre à rede.

## Limites a conhecer
- O **ficheiro da app** tem cerca de 0,56 MB (sem manuais embutidos, com as fontes): a primeira abertura é rápida mesmo em rede móvel e depois fica em cache (sem Internet continua a abrir).
- O **guia do primeiro arranque** abre sozinho uma vez por conta (e uma vez no modo convidado). A marca fica guardada no navegador/aparelho: se limpar os dados, volta a aparecer.
- A **conta na nuvem não foi testada com um Supabase real**, só com um servidor simulado da mesma API. Faça o teste do passo 5 de `NUVEM.md`. A Política de Privacidade é um **modelo** e deve ser revista por um jurista antes de distribuir.
- **Não foi testada em telemóveis reais** (Android/iPhone) nem aberta no Microsoft Excel. Foi testada em Chrome (computador e emulação de ecrãs de 320, 390 e 768 px). Use a lista abaixo.
- Se o sistema limpar os dados do navegador, as contas **locais** e o modo convidado perdem os dados (as contas na nuvem recuperam-se a partir do servidor). **Faça cópias de segurança.** O iOS pode apagar dados de PWAs pouco usadas.
- **v2.3 — armazenamento:** o pedido de armazenamento persistente pode ser **recusado** pelo navegador (decide ele; o Safari/iOS e o Firefox têm regras próprias). Se for recusado, a app mostra o estado e aconselha a cópia em ficheiro. Se o IndexedDB não estiver disponível (alguns modos privados), a app volta ao localStorage (~5 MB) e avisa.
- **v2.3 — sessão única:** impede duas sessões **ligadas à rede** ao mesmo tempo. Um aparelho **offline** não vê o bloqueio: se editar sem rede e outro aparelho também editar, ao ligar-se aparece a janela de junção, que mantém tudo o que existe nos dois lados (um registo apagado pode reaparecer). Sem a coluna `lease` no Supabase só funciona o bloqueio entre separadores do mesmo aparelho.
- **v2.3 — QR:** o gerador é próprio (testado a descodificar com o OpenCV, no ecrã e no PDF impresso). Ler códigos **dentro da app** depende de o navegador ter `BarcodeDetector` (Chrome/Android; **não** no Safari do iPhone nem no Firefox): nesse caso use a câmara normal do telemóvel, que abre a ligação. Não foi testado com câmaras reais.
- **v2.3 — IPMA:** os códigos das zonas (AOC, ACE, AOR e os distritos do Continente) foram escritos de memória e a lista de zonas vem dos dados do próprio IPMA; **não foi possível confirmar** em direto que o endereço aceita pedidos de qualquer origem (CORS). Se falhar, a app diz que não foi possível e dá a ligação ao sítio do IPMA. Testado com respostas simuladas.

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
12. Guia do primeiro arranque: criar uma conta nova, ver o guia (Seguinte, Anterior, Saltar). Em Definições, **Ver o guia passo a passo** (nos três idiomas). Confirmar que **não** há botão nem ficheiro de manual em PDF.
13. Com o telemóvel em modo avião: a app abre e os dados aparecem; a meteorologia mostra aviso de falta de ligação.
14. **Conta na nuvem** (com `config.js` preenchido): criar conta, confirmar o e-mail, guardar a chave de recuperação, criar dados; entrar com a mesma conta no outro sistema (web, Android, iOS) e ver os dados; alterar no telemóvel e ver no computador (☁ no cabeçalho); modo avião: editar e depois ligar a rede e ver o envio; alterar palavra-passe; "Esqueci a palavra-passe" com a chave; apagar conta.
15. **v2.3 — QR:** abrir uma colmeia > **QR** > apontar a câmara do telemóvel ao ecrã; imprimir **Etiquetas QR** e ler uma etiqueta impressa; **📷 Ler código QR** dentro da app (aceitar a câmara).
16. **v2.3 — sessão única:** abrir a mesma conta em dois aparelhos: o segundo deve perguntar «Usar aqui?»; confirmar e ver o primeiro ficar em pausa; fechar a app e ver o outro entrar sozinho em ~4 min.
17. **v2.3 — armazenamento:** Definições > Armazenamento (uso e «persistente»); com muitos dados confirmar que não aparece erro de quota.
18. **v2.3 — IPMA:** num apiário, **Avisos do IPMA** (aceitar o aviso), escolher a zona e comparar com ipma.pt.
19. **v2.3.2 — estatísticas do apiário:** num apiário com revisões, varroa, colheitas e tratamentos, abrir **Estatísticas** e conferir 3 ou 4 números com o que registou (por exemplo, o mel deste ano e as revisões do último mês); tocar em **Estatísticas** numa colmeia da lista de atenção; abrir com o ecrã a 320 px e no tema escuro.
20. **v2.3.3 — letras C e R:** abrir uma colmeia com quadros registados e confirmar o C (castanho) e o R (amarelo) na faixa; ver as letras nas legendas dos gráficos; testar com letra grande do sistema e em 320 px.
21. **v2.3.4 — tabela por colmeia:** em Estatísticas do apiário abrir **Ver tabela por colmeia** e comparar uma colmeia com o que se vê ao abri-la na lista (faixa C/R, legenda, rainha e última inspeção).
22. **v2.3.5 — Revisão em massa:** abrir **Revisão em massa** num apiário, confirmar o «Manter … atual» na rainha e nos quadros, aplicar só com o tratamento (tipo Varroa, produto Apivar) a 2 colmeias e conferir, em Tratamentos, que o tratamento ficou só nessas duas; repetir com uma colmeia desmarcada e em espanhol/inglês.
23. **v2.3.6 — tratamentos:** na Revisão em massa escolher Varroa + Apivar, início hoje e fim daqui a 28 dias; abrir a **Agenda** nesses dois dias e ver o início e a retirada; depois, numa colmeia, tocar em **Finalizar tratamento** e conferir que só essa colmeia fica concluída; repetir em massa («Finalizar o tratamento em curso…») e com **Marcar como retirado**.
24. **v2.3.6 — auditoria:** ditar notas numa revisão (aparece a nota do microfone só da primeira vez); ver a atribuição Open-Meteo na previsão; navegar o Painel só com o teclado (Tab/Enter); com o Android/iPhone reais confirmar a faixa «nova versão» ao publicar uma versão seguinte.
25. **v2.3.7 — árvore genética:** em Rainhas, abrir **Árvore genética**; numa colmeia usar **Linhagem** e indicar «Outra colmeia (filha de)» com uma colmeia mãe; voltar a Rainhas e ver a colmeia por baixo da mãe e o contador de descendentes a subir; fechar e abrir um ramo; tocar no nome e confirmar que abre a colmeia; abrir o grupo «Sem mãe nem descendentes registadas» e ver o agrupamento por origem. Confirmar em ES e EN.
