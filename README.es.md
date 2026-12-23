<div align="center">

<img src="assets/streambeats_256x256.png" width="112" alt="StreamBeats">

# StreamBeats

### El chat pide. Spotify suena.

Pedidos de canciones de Twitch directo a Spotify: **gratis, sin límite y en tu propia PC.**

[Português](README.md) · [English](README.en.md) · **Español**

[![Descargar](https://img.shields.io/github/v/release/stuwnado/StreamBeats-TwitchSongRequest?label=descargar&color=9147ff&style=for-the-badge)](../../releases/latest)

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078d4)
![Licencia](https://img.shields.io/badge/licencia-MIT-1ed760)
![Sin dependencias](https://img.shields.io/badge/dependencias-cero-555)

<img src="docs/es/painel-fila.png" width="820" alt="Panel de StreamBeats: canción sonando y cola de pedidos con portadas">

</div>

---

## El chat pide, el bot responde

Un `!sr` y listo: la canción entra en la cola y el bot avisa la posición. Entiende errores de escritura y acepta enlaces de Spotify.

<p align="center"><img src="docs/es/chat.png" width="460" alt="Chat del directo: !sr de un sub, !volume de un mod, pedido rechazado en modo solo subs y !voteskip, con las respuestas del bot"></p>

## Overlay para OBS

Dale a tu directo un aspecto profesional mostrando la canción actual, quién la pidió y lo que viene. Fondo transparente, sin ensuciar el gameplay, y se oculta solo cuando pausas.

<p align="center"><img src="docs/es/overlay.png" width="760" alt="Directo de ejemplo: webcam, overlay con la canción actual y las próximas 3, y el chat con los pedidos"></p>

## Moderación sin dolores de cabeza

Límite por persona, cola máxima, duración máxima, canciones prohibidas y voto para saltar.

<p align="center"><img src="docs/es/painel-moderacao.png" width="760" alt="Pestaña Moderación: reglas de pedidos y límites"></p>

**Bandera roja:** la canción entra, pero queda marcada para que decidas si suena.

<p align="center"><img src="docs/es/bandeira.png" width="560" alt="Bandera roja: términos que marcan la canción en la cola"></p>

## Stream Deck

Un botón para cada comando. En FIFINE (AmpliGame D6), un clic instala el plugin de StreamBeats. En Elgato y otros, solo arrastra el acceso directo al botón.

<p align="center"><img src="docs/es/stream-deck.png" width="560" alt="Stream Deck con los botones de StreamBeats"></p>

## Puntos del canal

La app crea las recompensas en Twitch, enciende y apaga cada una y **se encarga sola de devolver los puntos**.

<p align="center"><img src="docs/es/pontos.png" width="560" alt="Recompensas de puntos del canal: pedir canción, saltar la cola y earrape"></p>

## Cada directo se vuelve playlist

Guarda los últimos 3 directos. Elige uno y crea la playlist en Spotify con un clic.

<p align="center"><img src="docs/es/historico.png" width="560" alt="Historial de los últimos 3 directos con el botón Crear playlist en Spotify"></p>

## Y más

- Búsqueda que entiende errores de escritura
- Cola guardada, aunque la PC se reinicie
- Aprobación manual de pedidos (opcional)
- `!volume`, `!earrape`, `!furarfila` y `!repeat` desde el chat
- Se actualiza solo, con verificación de firma
- Se abre junto con Windows (opcional) y queda en un ícono junto al reloj
- Abre Spotify y le da play sola cuando llega un pedido
- Panel y respuestas del bot en español, inglés o portugués

## Primeros pasos

> **Necesitas:** Windows 10/11 y **Spotify Premium** (Spotify solo deja que las cuentas Premium cambien la cola).

1. Descarga **`StreamBeats-TwitchSongRequest.exe`** en [**Releases**](../../releases/latest) y ponlo en una carpeta propia.
2. ¿Windows dijo "Windows protegió tu PC"? Haz clic en **Más información → Ejecutar de todas formas** (la app no tiene firma digital paga).
3. Sigue la **configuración** en el panel: Spotify, canal y, si quieres, inicio de sesión de Twitch y puntos. El paso a paso está adentro.
4. Listo. En el primer pedido, la app abre Spotify y le da play sola. ¿Quieres música entre pedidos? Pon una playlist: cuando se acaba la cola, vuelve a ella.

La app se abre en el idioma de tu Windows. Para cambiarlo, usa el botón de idioma arriba en el panel.

<p align="center"><img src="docs/es/sincronizacao.png" width="640" alt="Configuración lista: Spotify, canal y chat conectados"></p>

Manual completo, con todas las opciones (en portugués): [**LEIA-ME.md**](LEIA-ME.md).

## Comandos

| Comando | Qué hace |
|---|---|
| `!sr canción - artista` | pide una canción (acepta enlaces de Spotify) |
| `!song` · `!queue` | qué está sonando · las próximas |
| `!voteskip` · `!skip` | vota para saltar · salta |
| `!wrongsong` · `!wrongsong @usuario` | quita tu último pedido · el de otra persona |
| `!repeat` · `!furarfila` | pone la actual otra vez · pide al frente de la cola |
| `!volume` · `!earrape` | cambia el volumen · volumen al máximo |
| `!sron` · `!sroff` | abre · cierra los pedidos |

<sub>Los nombres de los comandos y quién puede usar cada uno se cambian en el panel.</sub>

## Privacidad

- Todo funciona en tu PC. La app solo habla con Spotify, Twitch y el GitHub de este proyecto (para buscar actualizaciones).
- El inicio de sesión de Spotify usa **PKCE**, sin contraseña guardada en la app. El panel solo acepta conexiones de tu propia PC.
- Los inicios de sesión quedan en `tokens.json`, al lado de la app. No compartas ese archivo.

<details>
<summary><b>Para desarrolladores</b></summary>

<br>

Sin dependencias: un único `streambeats.js` en Node.js puro, más `painel.html`, `overlay.html` e `idiomas.json` (traducciones).

```powershell
# ejecutar desde el código (Node.js 22 o más nuevo)
node streambeats.js            # o: iniciar-com-janela.bat

# generar el .exe (descarga el Node.js oficial, verifica el SHA-256, incluye ícono y versión)
.\gerar-exe.bat

# publicar una versión nueva (necesita GitHub CLI con sesión iniciada)
.\publicar-versao.ps1 -Versao 1.0.1 -Notas "qué cambió"
```

El `.exe` usa las [Single Executable Applications](https://nodejs.org/api/single-executable-applications.html) del propio Node.js. El ícono, la versión y el modo sin ventana se aplican con scripts en `ferramentas/`, solo con APIs de Windows.

</details>

## Licencia

[MIT](LICENSE). Íconos basados en [Lucide](https://lucide.dev) (ISC): mira [LICENCAS-DE-TERCEIROS.md](LICENCAS-DE-TERCEIROS.md). Las portadas en las imágenes son de los artistas y discográficas, mostradas como las muestra Spotify.

StreamBeats no está afiliado a Twitch ni a Spotify. La música con derechos de autor en el directo puede generar DMCA: pon el audio de Spotify en una pista de OBS que no vaya al VOD.
