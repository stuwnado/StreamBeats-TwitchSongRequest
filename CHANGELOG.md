# Novidades do StreamBeats

O que mudou em cada versão, em poucas palavras.

## v1.4.1 (2026-12-23)

Ligou o PC, começou a live, o chat pediu música: agora toca sem você abrir o Spotify nem clicar em nada.

- Play sozinho: chegou um pedido e o Spotify está fechado ou parado? O app abre o Spotify (minimizado) e toca o pedido.
- Pedido do chat só liga o som com a live no ar. Com o overlay no OBS, o app sabe na hora que a live começou. Pedido feito por você toca sempre.
- Pausou no meio de uma música? O app respeita: os pedidos esperam você dar play. Fechou o Spotify? Ele só abre de novo no próximo pedido.
- A música acabou ou foi pulada e ficou pedido esperando? O app continua sozinho no próximo.
- Já vem ligado (Configuração → Automático). Marque ali também "Abrir o StreamBeats junto com o Windows": aí é só ligar o PC e abrir o OBS.
- Ligou o PC antes de a internet conectar? O app conecta sozinho quando ela voltar. O cartão do Spotify fica cinza ("Em espera") quando ele está fechado: deixou de ser erro.

## v1.4.0 (2026-12-23)

O app agora pode abrir junto com o Windows e ganhou um ícone perto do relógio.

- Opção nova em Configuração → Abrir com o Windows: o StreamBeats abre sozinho quando você liga o PC, sem janela, só com o ícone perto do relógio. Ela vem desligada: é só marcar a caixinha.
- Ícone do StreamBeats perto do relógio enquanto o app está aberto: clique nele pra ver o painel (se a janela já estiver aberta, ela vem pra frente). Com o botão direito dá pra desligar o app.
- Não achou o ícone? Clique na setinha (^) ao lado do relógio: o Windows guarda os ícones novos ali. Dá pra arrastar o do StreamBeats pra fora, pra ele ficar sempre à vista.
- Em inglês, faltava um espaço numa frase da Ajuda.

## v1.3.0 (2026-12-11)

Painel com visual novo, overlay que volta sozinho no OBS e plugin pro FIFINE.

- Overlay: se o OBS abrir antes do app, ou o app reiniciar, o overlay espera e aparece sozinho. Não precisa mais colar o link de novo a cada live (vale depois que o overlay abrir uma vez com esta versão e o app ligado).
- Stream Deck da FIFINE (AmpliGame D6): botão novo "Instalar no FIFINE" em Configuração → Stream Deck. Depois feche o Control Deck pelo ícone perto do relógio, abra de novo e arraste os botões da categoria StreamBeats. São 8 botões com ícone próprio e não abrem nenhuma janela.
- Visual "Palco": a capa da música pinta o fundo do player e as bordas, onda sonora no lugar da barra (clique nela pra ir pra aquele ponto da música), destaque pra próxima música da fila e mini player nas outras abas.
- Tirar música da fila mostra "Desfazer" por 5 segundos. Enviar Pedido mostra "Buscando…" e "Na fila".
- Os nomes do menu não somem mais com a janela estreita, e o Edge não oferece mais traduzir o painel.
- Em inglês e espanhol, o cartão de pontos do canal agora aparece todo traduzido, e as frases novas aparecem traduzidas logo depois de atualizar.

## v1.2.0 (2026-11-30)

Permissão por comando, !repeat, inglês e espanhol e um painel mais caprichado.

- Moderação → Permissões dos comandos: em cada comando, marque se Viewers, Subs ou VIPs podem usar. Mods, Moderador Líder e o dono do canal sempre podem tudo.
- Comando novo !repeat: a música que está tocando toca de novo logo depois dela (uma vez por música).
- Botão de idioma no topo do painel: português, inglês ou espanhol. O bot responde no chat no mesmo idioma. No Automático, segue o idioma do Windows.
- Stream Deck: o botão Testar agora abre o atalho de verdade e avisa se funcionou. Se o app mudar de pasta, os atalhos são refeitos sozinhos.
- Caixinhas de marcar, barra de volume e setinhas no estilo do app, e os comandos agrupados por assunto nas tabelas.

## v1.1.3 (2026-11-22)

Moderador Líder agora é reconhecido como mod.

- Quem é Moderador Líder no canal pode usar os comandos de mod (como !skip, !sroff e !volume). Antes, o app não reconhecia o selo novo da Twitch e ignorava esses comandos.
- Quando um viewer manda !skip, o bot responde que o comando é só pra mods e sugere o !voteskip.

## v1.1.2 (2026-11-22)

Modo econômico: o app fala bem menos com o Spotify.

- Com a música tocando, o app pergunta ao Spotify só na hora de mandar o próximo pedido, quando a música acaba e numa conferência a cada 20 segundos. Pausado, a cada 20 segundos. Com a live fora do ar, bem menos.
- Comandos pelo painel, chat e Stream Deck continuam aparecendo na hora. Se você pausar ou pular pelo próprio Spotify, o painel e o overlay podem levar até uns 20 segundos pra perceber.

## v1.1.1 (2026-11-22)

Correção do erro "O Spotify pediu para ir mais devagar".

- O app pergunta ao Spotify o que está tocando com menos frequência, principalmente com a música pausada ou a live fora do ar. O Spotify passou a limitar bem mais os apps desse tipo.
- Se o Spotify pedir pra esperar, o app espera o tempo certo e volta sozinho, sem ficar insistindo. O registro avisa quando o Spotify volta.

## v1.1.0 (2026-11-22)

Painel novo, mais limpo, e controle pelo Stream Deck.

- Painel novo, com menu na lateral: Reprodução, Moderação, Configuração e Ajuda.
- Dois cartões no canto mostram se a Twitch e o Spotify estão funcionando. Clique neles pra reconectar.
- Use os botões do seu Stream Deck (Fifine, Elgato e outros) pra tocar, pausar, pular, mudar o volume e mais.
- O overlay do OBS some sozinho quando você pausa a música e volta quando der play.
- As opções salvam sozinhas: é só mudar. Os campos mostram a unidade (seg, min, %) dentro da caixinha.
- Pra tirar um pedido da fila, use a lixeira. Ela não bane a música.
- A janela abre sempre do mesmo tamanho, com tudo no lugar.
- O histórico guarda as 3 últimas lives: escolha uma e crie a playlist dela no Spotify. O botão "Começar do zero" saiu: o app separa as lives sozinho.
- Esta janela de novidades aparece uma vez a cada versão nova.

## v1.0.2 (2026-11-21)

Visual mais caprichado, com as mesmas cores.

- Fila mais limpa e fácil de ler.
- Botões e trocas de tela com animações curtas e suaves. Quem desliga as animações no Windows não vê nenhuma.
- No overlay do OBS, a música nova entra deslizando.
- Textos com mais contraste, pra ler melhor.

## v1.0.1 (2026-11-21)

Painel mais compacto.

- O topo do painel cabe numa linha só.
- As abas ficam fixas no topo quando você rola a tela.
- As partes do painel voltam a aparecer abertas.
- A janela do painel abre num tamanho melhor.

## v1.0.0 (2026-11-21)

Primeira versão.

- O chat pede música com !sr e ela entra no Spotify do streamer, numa fila que você controla (arrastar, mandar pro topo, tocar agora, tirar).
- Você pode aprovar os pedidos antes, banir músicas, bloquear pessoas e limitar quantos pedidos cada um faz.
- A busca entende erro de digitação e recusa o que não é música.
- Comandos pro chat: ver a música atual, ver a fila, tirar o próprio pedido, votar pra pular, volume, furar fila e earrape.
- Pontos do canal: o app cria as recompensas e devolve os pontos se o pedido não der certo.
- Overlay pro OBS, histórico da live e playlist no Spotify com tudo que tocou.
- O app avisa quando sai versão nova e atualiza com um clique.
