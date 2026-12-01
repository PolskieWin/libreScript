# libreScript PowerShell Loader (irm | iex)
# https://github.com/PolskieWin/libreScript

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$batUrl = 'https://raw.githubusercontent.com/PolskieWin/libreScript/main/libreScript.bat'
$batPath = Join-Path $env:TEMP 'libreScript.bat'

Write-Host '[*] Downloading libreScript.bat...' -ForegroundColor Cyan
Invoke-RestMethod -Uri $batUrl -OutFile $batPath

if ($args.Count -gt 0) {
    & $batPath @args
} elseif ($env:LIBRESCRIPT_ARGS) {
    $argList = $env:LIBRESCRIPT_ARGS -split '\s+'
    & $batPath @argList
} else {
    & $batPath
}
