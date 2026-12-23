<#
  Make-Delta.ps1 -Base <official KisakCOD-sp.exe> -Built <your KisakCOD-sp.exe> -Version beta.19-1

  Writes installer\hands-on.delta and installer\hands-on.json. The delta only
  holds the differences: it is useless without the official file.
#>
param(
    [Parameter(Mandatory = $true)][string]$Base,
    [Parameter(Mandatory = $true)][string]$Built,
    [Parameter(Mandatory = $true)][string]$Version,
    [string]$BaseName = 'KisakCOD VR v0.10.0-beta.19',
    [string]$BasePage = 'https://github.com/jplakon/CallOfDuty4_VR/releases/tag/v0.10.0-beta.19',
    [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
if (-not $Out) { $Out = Join-Path (Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)) 'installer' }
$Base = (Resolve-Path -LiteralPath $Base).ProviderPath
$Built = (Resolve-Path -LiteralPath $Built).ProviderPath
$delta = Join-Path $Out 'hands-on.delta'

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class HandsOnDelta {
    [StructLayout(LayoutKind.Sequential)]
    public struct Input { public IntPtr Start; public UIntPtr Size; public int Editable; }
    [DllImport("msdelta.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool CreateDeltaW(long fileTypes, long setFlags, long resetFlags, string source, string target,
        string sourceOptions, string targetOptions, Input globalOptions, IntPtr targetTime, uint hash, string delta);
    [DllImport("msdelta.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool ApplyDeltaW(long flags, string source, string delta, string target);
    public static bool Create(string source, string target, string delta) {
        // 15: raw, x86, IA-64 and x64 images. 0x8003: MD5 inside the delta.
        return CreateDeltaW(15, 0, 0, source, target, null, null, new Input(), IntPtr.Zero, 0x8003, delta);
    }
}
'@

if (Test-Path -LiteralPath $delta) { Remove-Item -LiteralPath $delta -Force }
if (-not [HandsOnDelta]::Create($Base, $Built, $delta)) { throw "CreateDelta failed: $([Runtime.InteropServices.Marshal]::GetLastWin32Error())" }

$sha = { param($p) (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant() }
$check = [IO.Path]::GetTempFileName()
try {
    if (-not [HandsOnDelta]::ApplyDeltaW(0, $Base, $delta, $check)) { throw "ApplyDelta failed: $([Runtime.InteropServices.Marshal]::GetLastWin32Error())" }
    if ((& $sha $check) -ne (& $sha $Built)) { throw 'The delta does not give the same file back.' }
}
finally { Remove-Item -LiteralPath $check -Force -ErrorAction SilentlyContinue }

$json = [ordered]@{
    version      = $Version
    base         = $BaseName
    basePage     = $BasePage
    baseSha256   = & $sha $Base
    targetSha256 = & $sha $Built
} | ConvertTo-Json
[IO.File]::WriteAllText((Join-Path $Out 'hands-on.json'), ($json -replace "`r`n", "`n") + "`n", (New-Object Text.UTF8Encoding $false))
"delta: {0:N0} bytes for a {1:N0} byte file" -f (Get-Item -LiteralPath $delta).Length, (Get-Item -LiteralPath $Built).Length
