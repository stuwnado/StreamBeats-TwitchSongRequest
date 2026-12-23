# StreamBeats - TwitchSongRequest

O chat digita `!sr dynamite - BTS` e a música entra na fila do Spotify do streamer.
Roda no PC dele, de graça, sem limite de pedidos e sem mandar dados para sites de terceiros.

**O que o app faz:**
- **Fila própria:** arrastar pra reordenar, furar fila, tocar na hora, tirar da fila de verdade.
- **Aprovação manual** de pedidos (opcional).
- **Moderação:**
  - bandeira vermelha pra músicas suspeitas
  - pular e banir separados
  - lista de músicas banidas e bloqueios
  - limites por pessoa (com mais pedidos pra subs e VIPs)
- **Busca esperta:** aceita erro de digitação, mas recusa texto sem sentido, emoji solto e link de playlist ou álbum.
- **Comandos de chat:** `!voteskip`, volume (`!volume`, `!vol+`, `!vol-`), `!furarfila` e `!earrape`, cada um com quem pode usar e tempo de espera.
- **Pontos do canal:** o app cria as recompensas na Twitch (Pedir música, Furar fila, Earrape), liga e desliga cada uma e **devolve os pontos sozinho** quando um pedido falha.
- **Overlay pro OBS**, com capa, nome, barra de tempo, quem pediu e as próximas músicas.
- **Controles do Spotify no painel:** voltar, play/pausa, pular e volume.
- **Stream Deck**: plugin pronto pro FIFINE (AmpliGame D6) e um atalho pra cada comando pra Elgato e outros.
- **Status sempre à vista:** dois cartões no canto mostram a Twitch (ao vivo, offline, desconectada) e o Spotify (tocando, pausado, em espera, desconectado).
- **Histórico das 3 últimas lives**, com botão pra criar uma playlist no Spotify com as músicas da live que você escolher.
- A fila fica **salva no PC**, e o app roda **sem janela preta**.
- **Abre junto com o Windows** (se você quiser) e fica num **ícone perto do relógio**.
- **Atualização pelo GitHub** com um clique (depois de configurada).

## O que precisa

- **Spotify Premium.** É uma regra do próprio Spotify: só conta Premium pode adicionar músicas na fila por um app.
- **Windows 10 ou 11.**

## Gerar o app (.exe)

1. Dê dois cliques em **`gerar-exe.bat`**.
2. Ele baixa o Node.js oficial do site nodejs.org (uns 30 MB) e confere a assinatura oficial do arquivo.
3. Depois cria **`dist\StreamBeats - TwitchSongRequest.exe`**, já com o ícone, o nome certo no Windows e **sem a janela preta**. Tudo isso é feito por scripts da pasta `ferramentas`, que usam só funções do próprio Windows.
4. Esse `.exe` é o app inteiro. Coloque ele numa pasta própria, porque ele cria os arquivos de configuração do lado.

> O .exe é grande (uns 80 a 100 MB) porque leva o Node.js dentro. Assim ninguém precisa instalar nada.
> Como o app não tem "assinatura digital" (custa caro), na primeira vez o Windows pode mostrar
> "O Windows protegeu o computador". Clique em **Mais informações → Executar assim mesmo**.

**Alternativa sem .exe:** com o Node.js instalado (nodejs.org, versão LTS), dê dois cliques em `iniciar.bat`.
O `iniciar-com-janela.bat` faz o mesmo, mas mostra a janela preta com tudo que acontece. É bom pra achar problemas.

## Primeira vez usando (5 minutos)

Abra o app. Aparece só o **painel**, já na aba **Configuração**, com o quadro **Sincronização** em destaque:

1. **Conectar o Spotify (obrigatório):** crie um app grátis em developer.spotify.com. O painel mostra o passo a passo e o endereço exato pra colar (é só clicar nele pra copiar).
2. **Canal da Twitch (obrigatório):** escreva o nome do canal.
3. **Entrar na Twitch (recomendado):** faz o bot responder no chat e libera os pontos do canal (entre com **a conta do canal**). Sem isso, os pedidos funcionam, mas sem avisos no chat.
4. **Pontos do canal (opcional):** recompensas de pontos pra pedir música, furar a fila e earrape. Veja "Pontos do canal" mais abaixo.

Enquanto falta fazer, cada passo mostra uma etiqueta vermelha (obrigatório) ou amarela (recomendado/opcional). Quando fica pronto, vira um check verde.

Tudo salva sozinho. Depois de sincronizado, o quadro vira uma linha só.

**Antes da live:** não precisa fazer nada. Quando chega o primeiro pedido, o app abre o Spotify e dá o play sozinho (veja "Play sozinho" mais abaixo). Quer música tocando entre os pedidos? Dê play numa playlist: quando os pedidos acabam, o Spotify volta pra ela sozinho.

- **Fechar o painel não desliga o app.** Os pedidos continuam funcionando. Pra ver o painel de novo, clique no ícone do StreamBeats perto do relógio (ou abra o app outra vez).
- **Para desligar de verdade:** botão **Desligar**, no topo do painel. Ou clique com o botão direito no ícone perto do relógio e escolha **Desligar o StreamBeats**.
- **Status no canto esquerdo:** o cartão da Twitch fica verde (ao vivo), cinza (offline, lendo o chat) ou vermelho (desconectado). O do Spotify fica verde (tocando), amarelo (pausado), cinza (em espera: fechado ou parado, o app dá o play no próximo pedido) ou vermelho (desconectado). Clique num deles pra conferir a conexão. Se o login não valer mais, abre a Sincronização. Pra saber se a live está no ar, o app precisa do passo 3 (entrar na Twitch).
- **A janela tem tamanho fixo** (900 × 650). Se alguém puxar a borda, ela volta sozinha pro tamanho certo.
- **Idioma:** o botão com o globo, no topo do painel, troca entre português, inglês e espanhol. As respostas do bot no chat seguem o mesmo idioma. No **Automático**, o app usa o idioma do Windows.
- **Novidades:** quando o app abre numa versão nova, aparece uma vez uma janela com o que mudou. É só clicar em **Entendi**.

## Como a fila funciona

O Spotify não deixa um app mexer na fila dele. Por isso o StreamBeats guarda a fila com ele e manda **uma música por vez** pro Spotify, uns 15 segundos antes da atual acabar. A que já foi mandada aparece como **"a seguir no Spotify"**.

Se o streamer adicionar músicas direto pelo app do Spotify, elas tocam do jeito do Spotify. Isso é de propósito, pra ele ter liberdade.

## Comandos do chat

| Comando | O que faz |
|---|---|
| `!sr música - artista` (ou `!música`, `!musica`, `!songrequest`) | pede uma música. Também aceita link de música do Spotify |
| `!song` ou `!tocando` | mostra o que está tocando, quem pediu e o link |
| `!fila` | mostra as próximas 3 e a posição do seu pedido |
| `!voteskip` | vota pra pular (3 votos, dá pra mudar) |
| `!skip` ou `!pular` | pula a música atual (quem não pode recebe a dica do `!voteskip`) |
| `!remover`, `!wrongsong` ou `!errada` | tira o seu último pedido |
| `!remover @fulano` | tira o último pedido do fulano |
| `!repeat` | toca a música atual de novo, logo depois dela (uma vez por música) |
| `!furarfila música` | pede uma música na frente da fila |
| `!volume` | mostra o volume |
| `!volume 50`, `!vol+`, `!vol-` | muda o volume, até o máximo escolhido |
| `!earrape` | volume no máximo por alguns segundos, depois volta sozinho |
| `!sron` / `!sroff` | abre / fecha os pedidos |

Quem pode usar cada comando muda em **Moderação → Permissões dos comandos**: marque Viewers, Subs ou VIPs em cada um. Mods, Moderador Líder e o dono do canal sempre podem tudo. Os nomes dos comandos mudam em **Configuração → Nomes dos comandos**, e quem pode pedir música muda em **Moderação → Regras de pedidos**.

## Pontos do canal

Só existem em canal **Afiliado ou Parceiro** da Twitch (é a Twitch que libera).

**Jeito recomendado (o app cuida de tudo):**
1. Faça o passo 3 da Sincronização entrando com **a conta do canal**.
2. Em **Configuração → Sincronização → passo 4 (Pontos do canal)**, escolha os custos e clique em **Criar recompensas na Twitch**.
3. Cada recompensa ganha um botão de liga/desliga. Desligada, ela some do chat. Se um pedido falhar (música não encontrada, banida, fila cheia), **os pontos voltam sozinhos**.

**Recompensas criadas à mão:** também funcionam, pelo botão **Detectar**. Nesse modo, o app não consegue desligar a recompensa nem devolver os pontos.

## Overlay no OBS

1. Em **Configuração → Overlay no OBS**, escolha **"Só a música tocando"** ou **"Música tocando + próximas 3 da fila"** e clique em **Copiar**.
2. No OBS: **Fontes → + → Navegador**, cole o link e use o tamanho indicado do lado.

A caixinha **Alinhar à direita** muda os dois links.
Com a opção **Esconder o overlay quando a música estiver pausada** (ligada no começo), o overlay sai da tela uns segundos depois de pausar e volta sozinho quando der play (pelo painel, chat ou Stream Deck é na hora; pelo próprio Spotify pode levar até uns 20 segundos).
Quando o app muda de versão, o overlay se recarrega sozinho no OBS: não precisa apagar e criar a fonte de novo.
Se o OBS abrir antes do app, ou o app reiniciar, o overlay espera e aparece sozinho quando o app ligar (vale depois que ele abrir uma vez com o app ligado).
Também continua existindo o arquivo `tocando_agora.txt`, pra quem prefere uma fonte de texto simples.

**Dica pro earrape:** coloque um filtro **Limitador** na fonte de áudio do Spotify no OBS, pra não estourar o som da live.

## Stream Deck

### FIFINE (AmpliGame D6)

1. Em **Configuração → Stream Deck**, clique em **Instalar no FIFINE**.
2. Feche o **Control Deck** pelo ícone perto do relógio (botão direito → sair) e abra de novo.
3. Na lista de ações do Control Deck, abra **StreamBeats** e arraste cada botão pra uma tecla: Play/Pausa, Pular, Voltar, Banir, Pedidos, Vol +, Vol - e Earrape.

A tecla manda o comando direto pro StreamBeats, sem abrir janela. Com o app fechado, ela mostra um sinal de alerta. Quando o app atualiza, o plugin se atualiza sozinho.

### Elgato e outros: atalhos

1. Em **Configuração → Stream Deck**, clique em **Criar atalhos**. Abre uma pasta com um atalho pra cada comando: tocar/pausar, pular, voltar, banir a atual, abrir/fechar pedidos, volume +10, volume -10 e earrape.
2. No programa do Stream Deck, **arraste cada atalho pra um botão** (ou use a ação de abrir programa/arquivo e escolha o atalho).
3. Apertar o botão manda o comando pro StreamBeats que já está aberto, sem abrir janela.

**Não funcionou?** No painel, clique em **Testar** ao lado do comando: ele abre o atalho do mesmo jeito que o Stream Deck faz e avisa se o comando chegou. Se funcionar no Testar e não no botão, o problema é no programa do Stream Deck: use a ação de abrir arquivo/programa e escolha o atalho. Se o app mudar de pasta ou de nome, os atalhos são refeitos sozinhos (aí é só arrastar de novo pro botão, se algum parar).

O **Pular** daqui respeita a fila de pedidos. As teclas de mídia comuns pulam pra próxima da playlist do Spotify. Os atalhos só funcionam no próprio PC, com uma chave que o app guarda na pasta dele (`controle.chave`).

## Abrir com o Windows e o ícone perto do relógio

Enquanto o app está aberto, o ícone do StreamBeats fica perto do relógio do Windows:

- **Clique** nele pra ver o painel. Se a janela já estiver aberta, ela vem pra frente.
- **Botão direito** mostra **Abrir o painel** e **Desligar o StreamBeats**.
- Não achou o ícone? Clique na **setinha (^)** ao lado do relógio: o Windows guarda os ícones novos ali. Dá pra arrastar o do StreamBeats pra fora, pra ele ficar sempre à vista.

Pra o app abrir sozinho quando você liga o PC, marque **Configuração → Automático → Abrir o StreamBeats junto com o Windows**. Ele abre sem janela, só com o ícone perto do relógio, e já fica pronto pra receber pedidos.

- Pra parar, é só desmarcar a caixinha. Também dá pra desativar pelo Gerenciador de Tarefas do Windows, em **Aplicativos de inicialização**.
- O app cria um atalho na pasta **Inicializar** do Windows. Se você mudar o app de pasta, abra ele uma vez: o atalho é refeito sozinho.
- O Spotify não precisa abrir junto: no primeiro pedido, o app abre ele e dá o play (veja abaixo).

## Play sozinho

O Spotify só aceita pedidos se já estiver tocando alguma coisa. Por isso, quando chega um pedido e ele está fechado ou parado, o app abre o Spotify (minimizado, sem tomar a tela) e dá o play no primeiro pedido da fila. Junto com "Abrir com o Windows", fica assim: ligou o PC, abriu o OBS, começou a live, e o chat já pode pedir música. Sem clicar em nada.

- **Pedido do chat só liga o som com a live no ar.** Assim a música não começa sozinha quando você não está (o app fica aberto o dia todo). Se alguém pedir com a live fora do ar, o pedido fica na fila; se a live começar em até 10 minutos, ele toca sozinho. Pedido feito por você, no painel ou no chat, toca sempre.
- **O app sabe que a live começou de dois jeitos:** pelo overlay no OBS (na hora em que você clica em Iniciar transmissão) e pela Twitch (que demora um ou dois minutos pra avisar, e precisa do login do passo 3). Quando você para a transmissão no OBS, o app também fica sabendo na hora.
- **Pausou no meio de uma música durante a live? O app respeita.** Os pedidos esperam você dar play (no Spotify ou no botão de play do painel). Música parada no começo ou no fim não conta como pausa.
- **A música acabou (ou foi pulada no Spotify) e ficou pedido esperando?** O app continua sozinho no próximo, sem esperar outro pedido.
- **Fechou o Spotify no meio da live?** O app não abre de novo por conta própria. Ele abre quando chegar o próximo pedido (ou se um pedido tinha acabado de chegar), ou quando você der play pelo painel.
- **O Spotify demorou pra abrir?** O app espera e tenta de novo sozinho, de minuto em minuto (até 3 vezes). Enquanto isso, o cartão do Spotify no painel mostra "Abrindo...".
- **Só toca no Spotify deste PC**, nunca no celular ou em outro aparelho da conta.
- **Não tem o Spotify instalado neste PC** (ouve pelo navegador, pelo celular ou em outro computador)? O app não tenta abrir nada: dê play no Spotify e os pedidos entram sozinhos, como sempre.
- **"Repetir" ligado no Spotify?** Quando é o app que dá o play, ele desliga o repetir (senão a música pedida ficaria voltando sem parar). Depois é só ligar de novo na sua playlist.
- **O Spotify aceitou o play e a música não começou?** O app tenta mais uma vez e avisa no registro, sem ficar insistindo.
- **Quer silêncio?** Pause a música: o app respeita a pausa. Fechar os pedidos (botão no topo do painel) também ajuda, mas mods e pontos do canal continuam podendo pedir.
- Quando os pedidos acabam, o Spotify para ou segue com músicas parecidas (depende da "Reprodução automática" nas configurações do Spotify). Se preferir escolher a música de fundo, dê play numa playlist: os pedidos entram no meio e depois o Spotify volta pra ela.
- Pra desligar: **Configuração → Automático → Abrir o Spotify e dar o play sozinho**.

## Atualizações (para quem publica o app no GitHub)

1. No `streambeats.js`, preencha `GITHUB_REPO` com `seuusuario/StreamBeats-TwitchSongRequest`.
2. Gere e publique uma versão com `.\publicar-versao.ps1 -Versao 1.0.1 -Notas "o que mudou"`. Precisa do GitHub CLI (`gh`) instalado e logado.
3. Quem usa o `.exe` vê o aviso **"Atualização"** no topo do painel e atualiza com um clique.

O app só baixa do repositório configurado e confere a assinatura SHA-256 antes de trocar o arquivo. As configurações, os logins e a fila continuam iguais depois de atualizar.

O `.gitignore` já impede que `tokens.json`, `config.json`, `fila.json` e `registro.log` subam pro GitHub.

## Arquivos que o app cria do lado dele

| Arquivo | O que é |
|---|---|
| `config.json` | as configurações do painel |
| `fila.json` | a fila, os pedidos esperando aprovação e o histórico das 3 últimas lives |
| `tokens.json` | os logins do Spotify e da Twitch. **Não mande para ninguém.** Se apagar, é só conectar de novo |
| `registro.log` | tudo que aconteceu. Mande esse arquivo quando for pedir ajuda com algum problema |
| `tocando_agora.txt` | a música atual, para o OBS |
| `config.json.bak` e `fila.json.bak` | cópias de segurança automáticas. Se o arquivo principal estragar (ex.: o PC desligou na hora de salvar), o app usa a cópia sozinho. Também não mande para ninguém |
| `controle.chave` | a chave dos atalhos do Stream Deck (troca sozinha toda vez que o app abre) |
| `Atalhos pro Stream Deck` | a pasta com os atalhos, criada pelo botão **Criar atalhos** |

## Bom saber

- **O login do Spotify se renova sozinho.** O acesso vale 1 hora e o app renova sem você perceber.
- **Chat caiu?** Ele reconecta sozinho, sem perder a fila. Os pontos do canal também reconectam sozinhos.
- **Histórico por live:** o app guarda as 3 últimas lives (a atual e as 2 anteriores). Escolha uma na lista e clique em **Criar playlist no Spotify**. A live nova começa sozinha quando a música volta a tocar depois de 4 horas parada. Com o login da Twitch, ela começa na hora em que você entra ao vivo (as músicas de "começando em breve" ficam na live nova), e uma pausa longa no meio da live não divide a live em duas. Quando entra uma 4ª live, a mais antiga sai da lista.
- **Pedidos fechados continuam fechados:** se o app reiniciar, os pedidos voltam do jeito que estavam (abertos ou fechados).
- **Login da Twitch vencido:** o app confere o login de hora em hora. Se vencer, o cartão da Twitch fica vermelho ("Login vencido") e o bot só lê o chat até você entrar de novo (passo 3 da Sincronização).
- **"O Spotify pediu para ir mais devagar":** o Spotify limita quantas vezes um app pode falar com ele. O Spotify não avisa quando a música troca, então o app precisa perguntar, mas pergunta o mínimo possível (modo econômico). Se aparecer esse aviso, ele espera sozinho (de 1 a 15 minutos) e volta. Todos os apps criados na mesma conta do site de desenvolvedor do Spotify dividem esse limite: se você tem outro app lá que ainda está rodando, ele gasta junto.
- **Outro bot de música no canal** (StreamElements, Nightbot e outros): se ele também atende `!sr` ou `!skip`, os dois respondem ao mesmo comando. Desligue o pedido de música do outro bot ou mude os nomes dos comandos do StreamBeats.
- **Erro inesperado** não derruba o app no meio da live: fica anotado no `registro.log` e o app continua.
- **O Client ID não é senha.** Os logins de verdade ficam no `tokens.json` e nunca aparecem no painel.
- **Segurança:** o painel só funciona no próprio PC, e outros sites não conseguem mexer nele.
- **Direitos autorais:** deixe o áudio do Spotify numa faixa do OBS que não vai pro VOD, pra evitar mutes e avisos de DMCA.
- Ícones baseados no Lucide (licença ISC). Veja `LICENCAS-DE-TERCEIROS.md`.
