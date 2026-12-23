<#
  HANDS-ON for KisakCOD VR - installer / instalador

  It never downloads anything and carries no game files. It takes the
  KisakCOD-sp.exe that the official KisakCOD VR v0.10.0-beta.19 already put in
  your game folder, keeps a copy of it, and applies hands-on.delta to it with
  msdelta.dll, which is part of Windows.

  HandsOn.ps1 [-GameDir <folder>] [-Remove]
#>
param([string]$GameDir = '', [switch]$Remove)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$spanish = (Get-Culture).TwoLetterISOLanguageName -eq 'es'

function Say([string]$English, [string]$Spanish, [string]$Color = 'Gray') {
    if ($spanish) { Write-Host $Spanish -ForegroundColor $Color } else { Write-Host $English -ForegroundColor $Color }
}
function Stop-Here([string]$English, [string]$Spanish) {
    Write-Host ''
    Say $English $Spanish 'Yellow'
    exit 1
}
if (-not (Test-Path -LiteralPath (Join-Path $here 'hands-on.json')) -or -not (Test-Path -LiteralPath (Join-Path $here 'hands-on.delta'))) {
    Stop-Here 'This is only the source. Download the HANDS-ON zip from the Releases page and run Install.bat from there.' 'Esto es solo el codigo. Baja el zip de HANDS-ON de la pagina Releases y abre su Install.bat.'
}
$info = Get-Content -LiteralPath (Join-Path $here 'hands-on.json') -Raw -Encoding UTF8 | ConvertFrom-Json

function Get-Sha([string]$Path) {
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}
function Test-GameDir([string]$Path) {
    $Path -and (Test-Path -LiteralPath (Join-Path $Path 'iw3sp.exe'))
}

function Find-GameDir {
    if (Test-GameDir $here) { return $here }
    $parent = Split-Path -Parent $here
    if (Test-GameDir $parent) { return $parent }
    $steam = @()
    foreach ($key in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam') {
        $entry = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        if ($entry) { $steam += $entry.SteamPath, $entry.InstallPath }
    }
    foreach ($root in ($steam | Where-Object { $_ } | Select-Object -Unique)) {
        $libraries = @($root)
        $list = Join-Path $root 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $list) {
            $libraries += [regex]::Matches((Get-Content -LiteralPath $list -Raw), '"path"\s+"([^"]+)"') |
                ForEach-Object { $_.Groups[1].Value -replace '\\\\', '\' }
        }
        foreach ($library in $libraries) {
            $folder = Join-Path $library 'steamapps\common\Call of Duty 4'
            if (Test-GameDir $folder) { return $folder }
        }
    }
    return ''
}

Write-Host ''
Write-Host "  HANDS-ON $($info.version)" -ForegroundColor White
Say '  An unofficial overhaul of KisakCOD VR. No game files included.' '  Mejora no oficial de KisakCOD VR. No incluye archivos del juego.'
Write-Host ''

if ($GameDir -and -not (Test-GameDir $GameDir)) { Stop-Here 'iw3sp.exe is not in that folder. Nothing was changed.' 'En esa carpeta no esta iw3sp.exe. No se cambio nada.' }
if (-not $GameDir) { $GameDir = Find-GameDir }
if (-not (Test-GameDir $GameDir)) {
    Say 'The game folder was not found. In Steam: right-click the game > Manage > Browse local files, and copy that address here.' `
        'No encontre la carpeta del juego. En Steam: clic derecho en el juego > Administrar > Ver archivos locales, y copia aqui esa direccion.'
    $GameDir = (Read-Host '>').Trim().Trim('"')
    if (-not (Test-GameDir $GameDir)) { Stop-Here 'iw3sp.exe is not in that folder. Nothing was changed.' 'En esa carpeta no esta iw3sp.exe. No se cambio nada.' }
}
$GameDir = (Resolve-Path -LiteralPath $GameDir).ProviderPath
$exe = Join-Path $GameDir 'KisakCOD-sp.exe'
$keep = Join-Path $GameDir 'HANDS-ON-backup'
$copy = Join-Path $keep 'KisakCOD-sp.exe'
Say "Game folder: $GameDir" "Carpeta del juego: $GameDir"

if (Get-Process -Name 'KisakCOD-sp' -ErrorAction SilentlyContinue) {
    Stop-Here 'The game is open. Close it and run this again. Nothing was changed.' 'El juego esta abierto. Cierralo y vuelve a intentarlo. No se cambio nada.'
}
if (-not (Test-Path -LiteralPath $exe)) {
    Stop-Here "KisakCOD VR is not installed here. Install $($info.base) first: $($info.basePage)" "Aqui no esta instalado KisakCOD VR. Instala primero $($info.base): $($info.basePage)"
}

if ($Remove) {
    if (-not (Test-Path -LiteralPath $copy) -or (Get-Sha $copy) -ne $info.baseSha256) {
        Stop-Here 'There is no good copy of the original file. Repair KisakCOD VR with its own Setup.' 'No hay una copia buena del archivo original. Repara KisakCOD VR con su propio instalador.'
    }
    Copy-Item -LiteralPath $copy -Destination $exe -Force
    if ((Get-Sha $exe) -ne $info.baseSha256) { Stop-Here 'The copy back failed. Is the game folder protected?' 'No se pudo copiar de vuelta. La carpeta del juego esta protegida?' }
    Remove-Item -LiteralPath $copy -Force
    if (-not (Get-ChildItem -LiteralPath $keep -Force)) { Remove-Item -LiteralPath $keep -Force }
    Say 'Done: the official KisakCOD VR is back.' 'Listo: regreso el KisakCOD VR oficial.' 'Green'
    exit 0
}

$now = Get-Sha $exe
if ($now -eq $info.targetSha256) {
    Say 'This version is already installed.' 'Esta version ya esta instalada.' 'Green'
    exit 0
}
$source = ''
if ($now -eq $info.baseSha256) { $source = $exe }
elseif ((Test-Path -LiteralPath $copy) -and (Get-Sha $copy) -eq $info.baseSha256) { $source = $copy }
if (-not $source) {
    Stop-Here "KisakCOD-sp.exe is not the one from $($info.base). Install that version first: $($info.basePage) - Nothing was changed." `
        "KisakCOD-sp.exe no es el de $($info.base). Instala primero esa version: $($info.basePage) - No se cambio nada."
}

Add-Type -Namespace HandsOn -Name Delta -MemberDefinition @'
[System.Runtime.InteropServices.DllImport("msdelta.dll", CharSet = System.Runtime.InteropServices.CharSet.Unicode, SetLastError = true)]
[return: System.Runtime.InteropServices.MarshalAs(System.Runtime.InteropServices.UnmanagedType.Bool)]
public static extern bool ApplyDeltaW(long flags, string source, string delta, string target);
'@

$new = Join-Path $GameDir 'KisakCOD-sp.hands-on.tmp'
try {
    if ($source -eq $exe) {
        New-Item -ItemType Directory -Path $keep -Force | Out-Null
        Copy-Item -LiteralPath $exe -Destination $copy -Force
        if ((Get-Sha $copy) -ne $info.baseSha256) { throw 'backup' }
    }
    if (-not [HandsOn.Delta]::ApplyDeltaW(0, $copy, (Join-Path $here 'hands-on.delta'), $new)) {
        throw "msdelta $([System.Runtime.InteropServices.Marshal]::GetLastWin32Error())"
    }
    if ((Get-Sha $new) -ne $info.targetSha256) { throw 'sha-256' }
    Move-Item -LiteralPath $new -Destination $exe -Force
    if ((Get-Sha $exe) -ne $info.targetSha256) { throw 'move' }
}
catch {
    if (Test-Path -LiteralPath $new) { Remove-Item -LiteralPath $new -Force }
    Stop-Here "It could not be installed ($_). Your original file was not touched." "No se pudo instalar ($_). Tu archivo original no se toco."
}
Say 'Done. Start the game as always, with the KisakCOD VR shortcut.' 'Listo. Abre el juego como siempre, con el acceso de KisakCOD VR.' 'Green'
Say 'To go back: Uninstall.bat' 'Para regresar al original: Uninstall.bat'
