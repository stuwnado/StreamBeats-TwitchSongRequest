<div align="center">

<img src="assets/streambeats_256x256.png" width="112" alt="StreamBeats">

# StreamBeats

### Chat requests. Spotify plays.

Twitch song requests straight to Spotify: **free, unlimited and running on your own PC.**

[Português](README.md) · **English** · [Español](README.es.md)

[![Download](https://img.shields.io/github/v/release/stuwnado/StreamBeats-TwitchSongRequest?label=download&color=9147ff&style=for-the-badge)](../../releases/latest)

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078d4)
![License](https://img.shields.io/badge/license-MIT-1ed760)
![No dependencies](https://img.shields.io/badge/dependencies-zero-555)

<img src="docs/en/painel-fila.png" width="820" alt="StreamBeats panel: song playing and the request queue with covers">

</div>

---

## Chat requests, the bot replies

One `!sr` and that's it: the song goes into the queue and the bot tells the position. It handles typos and accepts Spotify links.

<p align="center"><img src="docs/en/chat.png" width="460" alt="Stream chat: a sub's !sr, a mod's !volume, a request refused in subs-only mode and !voteskip, with the bot's replies"></p>

## OBS overlay

Give your stream a professional look by showing the current song, who requested it and what's up next. Transparent background, no clutter over the gameplay, and it hides automatically when you pause.

<p align="center"><img src="docs/en/overlay.png" width="760" alt="Example stream: webcam, overlay with the current song and the next 3, and the chat with requests"></p>

## Moderation without headaches

Per-person limits, maximum queue size, maximum song length, banned songs and vote to skip.

<p align="center"><img src="docs/en/painel-moderacao.png" width="760" alt="Moderation tab: request rules and limits"></p>

**Red flag:** the song is added, but it's flagged so you can decide whether it plays.

<p align="center"><img src="docs/en/bandeira.png" width="560" alt="Red flag: terms that flag a song in the queue"></p>

## Stream Deck

One button per command. On FIFINE (AmpliGame D6), one click installs the StreamBeats plugin. On Elgato and others, just drag the shortcut onto the button.

<p align="center"><img src="docs/en/stream-deck.png" width="560" alt="Stream Deck with the StreamBeats buttons"></p>

## Channel points

The app creates the rewards on Twitch, turns each one on and off and **handles point refunds by itself**.

<p align="center"><img src="docs/en/pontos.png" width="560" alt="Channel point rewards: request a song, jump the queue and earrape"></p>

## Every stream becomes a playlist

Keeps your last 3 streams. Pick one and create the Spotify playlist in one click.

<p align="center"><img src="docs/en/historico.png" width="560" alt="History of the last 3 streams with the Create Spotify playlist button"></p>

## And more

- Search that understands typos
- Queue saved, even if the PC restarts
- Manual request approval (optional)
- `!volume`, `!earrape`, `!furarfila` and `!repeat` from chat
- Updates itself, with signature check
- Starts with Windows (optional) and stays in an icon next to the clock
- Opens Spotify and presses play by itself when a request comes in
- Panel and bot replies in English, Spanish or Portuguese

## Getting started

> **You need:** Windows 10/11 and **Spotify Premium** (Spotify only lets Premium accounts change the queue).

1. Download **`StreamBeats-TwitchSongRequest.exe`** from [**Releases**](../../releases/latest) and put it in its own folder.
2. Did Windows say "Windows protected your PC"? Click **More info → Run anyway** (the app has no paid digital signature).
3. Follow **Setup** in the panel: Spotify, channel and, if you want, Twitch login and points. The step by step is inside.
4. That's it. On the first request, the app opens Spotify and presses play by itself. Want music between requests? Start a playlist: when the queue runs out, it goes back to it.

The app opens in your Windows language. To change it, use the language button at the top of the panel.

<p align="center"><img src="docs/en/sincronizacao.png" width="640" alt="Setup done: Spotify, channel and chat connected"></p>

Full manual, with every option (in Portuguese): [**LEIA-ME.md**](LEIA-ME.md).

## Commands

| Command | What it does |
|---|---|
| `!sr song - artist` | requests a song (Spotify links work too) |
| `!song` · `!queue` | what's playing · what's next |
| `!voteskip` · `!skip` | votes to skip · skips |
| `!wrongsong` · `!wrongsong @user` | removes your last request · someone else's |
| `!repeat` · `!furarfila` | plays the current song again · requests at the front |
| `!volume` · `!earrape` | changes the volume · maximum volume |
| `!sron` · `!sroff` | opens · closes requests |

<sub>Command names and who can use each one can be changed in the panel.</sub>

## Privacy

- Everything runs on your PC. The app only talks to Spotify, Twitch and this project's GitHub (to check for updates).
- Spotify login uses **PKCE**, with no password stored in the app. The panel only accepts connections from your own PC.
- Logins are kept in `tokens.json`, next to the app. Don't share that file.

<details>
<summary><b>For developers</b></summary>

<br>

No dependencies: a single `streambeats.js` in plain Node.js, plus `painel.html`, `overlay.html` and `idiomas.json` (translations).

```powershell
# run from source (Node.js 22 or newer)
node streambeats.js            # or: iniciar-com-janela.bat

# build the .exe (downloads the official Node.js, checks the SHA-256, embeds icon and version)
.\gerar-exe.bat

# publish a new version (needs a signed-in GitHub CLI)
.\publicar-versao.ps1 -Versao 1.0.1 -Notas "what changed"
```

The `.exe` uses Node.js's own [Single Executable Applications](https://nodejs.org/api/single-executable-applications.html). Icon, version and windowless mode are applied by scripts in `ferramentas/`, using only Windows APIs.

</details>

## License

[MIT](LICENSE). Icons based on [Lucide](https://lucide.dev) (ISC): see [LICENCAS-DE-TERCEIROS.md](LICENCAS-DE-TERCEIROS.md). Covers in the images belong to the artists and labels, shown the way Spotify shows them.

StreamBeats isn't affiliated with Twitch or Spotify. Copyrighted music on stream can lead to DMCA strikes: put the Spotify audio on an OBS track that doesn't go to the VOD.
