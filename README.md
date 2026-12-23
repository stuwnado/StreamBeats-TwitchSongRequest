<div align="center">

<img src="assets/streambeats_256x256.png" width="112" alt="StreamBeats">

# StreamBeats

### O chat pede. O Spotify toca.

Pedidos de música da Twitch direto no Spotify: **grátis, sem limite e rodando no seu PC.**

**Português** · [English](README.en.md) · [Español](README.es.md)

[![Baixar](https://img.shields.io/github/v/release/stuwnado/StreamBeats-TwitchSongRequest?label=baixar&color=9147ff&style=for-the-badge)](../../releases/latest)

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078d4)
![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-1ed760)
![Sem dependências](https://img.shields.io/badge/depend%C3%AAncias-zero-555)

<img src="docs/painel-fila.png" width="820" alt="Painel do StreamBeats: música tocando e fila de pedidos com capas">

</div>

---

## O chat pede, o bot responde

Um `!sr` e pronto: a música entra na fila e o bot avisa a posição. Entende erro de digitação e aceita link do Spotify.

<p align="center"><img src="docs/chat.png" width="460" alt="Chat da live: !sr de um sub, !volume de um mod, pedido recusado no modo só subs e !voteskip, com as respostas do bot"></p>

## Overlay pro OBS

Deixe a live com cara profissional mostrando a música atual, quem pediu e o que vem a seguir. Fundo transparente, sem poluir a gameplay, e some automaticamente quando você pausa.

<p align="center"><img src="docs/overlay.png" width="760" alt="Live de exemplo: webcam, overlay com a música tocando e as próximas 3, e o chat com os pedidos"></p>

## Moderação sem dor de cabeça

Limite por pessoa, fila máxima, duração máxima, músicas banidas e voto pra pular.

<p align="center"><img src="docs/painel-moderacao.png" width="760" alt="Aba Moderação: regras de pedidos e limites"></p>

**Bandeira vermelha:** a música entra, mas fica marcada pra você decidir se toca.

<p align="center"><img src="docs/bandeira.png" width="560" alt="Bandeira vermelha: termos que marcam a música na fila"></p>

## Stream Deck

Um botão pra cada comando. No FIFINE (AmpliGame D6), um clique instala o plugin do StreamBeats. Na Elgato e outros, é só arrastar o atalho pro botão.

<p align="center"><img src="docs/stream-deck.png" width="560" alt="Stream Deck com os botões do StreamBeats"></p>

## Pontos do canal

O app cria as recompensas na Twitch, liga e desliga cada uma e **cuida sozinho da devolução dos pontos**.

<p align="center"><img src="docs/pontos.png" width="560" alt="Recompensas de pontos do canal: pedir música, furar fila e earrape"></p>

## Cada live vira playlist

Guarda as 3 últimas lives. Escolha uma e crie a playlist no Spotify com um clique.

<p align="center"><img src="docs/historico.png" width="560" alt="Histórico das 3 últimas lives com o botão Criar playlist no Spotify"></p>

## E mais

- Busca que entende erro de digitação
- Fila salva, mesmo se o PC reiniciar
- Aprovação manual dos pedidos (opcional)
- `!volume`, `!earrape`, `!furarfila` e `!repeat` pelo chat
- Atualiza sozinho, com conferência de assinatura
- Abre junto com o Windows (opcional) e fica num ícone perto do relógio
- Abre o Spotify e dá o play sozinho quando chega um pedido
- Painel e respostas do bot em português, inglês ou espanhol

## Começando

> **Precisa:** Windows 10/11 e **Spotify Premium** (é o Spotify que só deixa conta Premium mexer na fila).

1. Baixe o **`StreamBeats-TwitchSongRequest.exe`** em [**Releases**](../../releases/latest) e coloque numa pasta própria.
2. O Windows avisou "O Windows protegeu o computador"? Clique em **Mais informações → Executar assim mesmo** (o app não tem assinatura digital paga).
3. Siga a **Sincronização** no painel: Spotify, canal e, se quiser, login da Twitch e pontos. O passo a passo está lá dentro.
4. Pronto. No primeiro pedido, o app abre o Spotify e dá o play sozinho. Quer música entre os pedidos? Dê play numa playlist: quando a fila acaba, ele volta pra ela.

<p align="center"><img src="docs/sincronizacao.png" width="640" alt="Sincronização pronta: Spotify, canal e chat conectados"></p>

Manual completo, com todas as opções: [**LEIA-ME.md**](LEIA-ME.md).

## Comandos

| Comando | O que faz |
|---|---|
| `!sr música - artista` | pede uma música (aceita link do Spotify) |
| `!song` · `!fila` | o que está tocando · as próximas |
| `!voteskip` · `!skip` | vota pra pular · pula |
| `!wrongsong` · `!remover @fulano` | tira o seu último pedido · o de outra pessoa |
| `!repeat` · `!furarfila` | toca a atual de novo · pede na frente da fila |
| `!volume` · `!earrape` | muda o volume · volume no máximo |
| `!sron` · `!sroff` | abre · fecha os pedidos |

<sub>Os nomes dos comandos e quem pode usar cada um são editáveis no painel.</sub>

## Privacidade

- Tudo roda no seu PC. O app só fala com o Spotify, a Twitch e o GitHub deste projeto (pra procurar atualizações).
- Login do Spotify com **PKCE**, sem senha guardada no app. O painel só aceita acessos do próprio PC.
- Os logins ficam em `tokens.json`, do lado do app. Não compartilhe esse arquivo.

<details>
<summary><b>Para desenvolvedores</b></summary>

<br>

Sem dependências: um único `streambeats.js` em Node.js puro, mais o `painel.html` e o `overlay.html`.

```powershell
# rodar a partir do código (Node.js 22 ou mais novo)
node streambeats.js            # ou: iniciar-com-janela.bat

# gerar o .exe (baixa o Node.js oficial, confere o SHA-256, embute ícone e versão)
.\gerar-exe.bat

# publicar uma versão nova (precisa do GitHub CLI logado)
.\publicar-versao.ps1 -Versao 1.0.1 -Notas "o que mudou"
```

O `.exe` usa o [Single Executable Applications](https://nodejs.org/api/single-executable-applications.html) do próprio Node.js. Ícone, versão e modo sem janela são aplicados por scripts em `ferramentas/`, só com APIs do Windows.

</details>

## Licença

[MIT](LICENSE). Ícones baseados no [Lucide](https://lucide.dev) (ISC): veja [LICENCAS-DE-TERCEIROS.md](LICENCAS-DE-TERCEIROS.md). As capas nas imagens são dos artistas e gravadoras, mostradas como o Spotify mostra.

O StreamBeats não é afiliado à Twitch nem ao Spotify. Música com direitos autorais na live pode gerar DMCA: deixe o áudio do Spotify numa faixa do OBS que não vai pro VOD.
