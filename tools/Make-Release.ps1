<#
  Make-Release.ps1 [-Out <folder>]

  Packs what a player downloads: HANDS-ON-<version>.zip, with the installer, the
  documents, the licence and the patches (the source of what is inside).
  Run Make-Delta.ps1 first.
#>
param([string]$Out = '')
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
if (-not $Out) { $Out = $root }
$info = Get-Content -LiteralPath (Join-Path $root 'installer\hands-on.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$name = "HANDS-ON-$($info.version)"
$stage = Join-Path ([IO.Path]::GetTempPath()) ("hands-on-" + [guid]::NewGuid().ToString('N'))
$folder = Join-Path $stage $name
New-Item -ItemType Directory -Path $folder -Force | Out-Null
try {
    foreach ($item in 'Install.bat', 'Uninstall.bat', 'README.md', 'README.es.md', 'SETTINGS.md', 'CHANGELOG.md', 'LICENSE', 'docs', 'installer', 'patches') {
        $from = Join-Path $root $item
        if (-not (Test-Path -LiteralPath $from)) { throw "$item is missing" }
        Copy-Item -LiteralPath $from -Destination $folder -Recurse
    }
    $loose = Get-ChildItem -LiteralPath $folder -Recurse -File | Where-Object { $_.Extension -in '.exe', '.pdb', '.dll', '.ff', '.iwd' }
    if ($loose) { throw "This must not be in the package: $($loose.Name -join ', ')" }
    $zip = Join-Path $Out "$name.zip"
    if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }
    Compress-Archive -LiteralPath $folder -DestinationPath $zip -CompressionLevel Optimal
    '{0}: {1:N0} bytes, SHA-256 {2}' -f (Split-Path -Leaf $zip), (Get-Item -LiteralPath $zip).Length, (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
}
finally { Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue }
