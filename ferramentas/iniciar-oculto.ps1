# Abre o StreamBeats (versao com Node.js) sem a janela preta.
# -Bandeja: usado pelo "abrir junto com o Windows". Abre sem a janela do painel, so com o icone perto do relogio.
# -Pasta e -Porta: so para testes (outra pasta de dados ou outra porta).
param([switch]$Bandeja, [string]$Pasta = '', [int]$Porta = 0)
$raiz = Split-Path $PSScriptRoot -Parent
$script = Join-Path $raiz 'streambeats.js'
$argumentos = @(('"' + $script + '"'), '--oculto')
if ($Bandeja) { $argumentos += '--bandeja' }
if ($Pasta) { $argumentos += ('"--pasta=' + $Pasta + '"') }
if ($Porta) { $argumentos += "--porta=$Porta" }
Start-Process -FilePath 'node' -ArgumentList $argumentos -WorkingDirectory $raiz -WindowStyle Hidden
