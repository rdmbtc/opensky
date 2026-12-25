<#
.SYNOPSIS
    Verifies Opensky v0.9.14 Windows source tests and Authenticode signatures.
.EXAMPLE
    .\verify_opensky_windows.ps1 -RepoPath "C:\opensky" -BinPath "C:\opensky_bin"
#>
param(
    [string]$RepoPath = ".\opensky",
    [string]$BinPath = ".\opensky_bin"
)
$ErrorActionPreference = "Stop"

if (Test-Path $RepoPath) {
    Push-Location $RepoPath
    Write-Host "=== Lockfile check ==="
    node scripts/check-lockfile.js
    Write-Host "=== Offline test suite (npm run check) ==="
    npm run check
    Pop-Location
}

if (Test-Path $BinPath) {
    Write-Host "`n=== Authenticode Signatures ==="
    @("Opensky.exe", "opensky-controls.exe", "llama-server.exe", "whisper-server.exe") | ForEach-Object {
        $file = Get-ChildItem $BinPath -Recurse -Filter $_ | Select-Object -First 1
        if ($file) {
            $sig = Get-AuthenticodeSignature $file.FullName
            $mb = [Math]::Round($file.Length / 1MB, 2)
            Write-Host ("{0,-24} {1,7} MB  {2}  {3}" -f $file.Name, $mb, $sig.Status, $sig.SignerCertificate.Subject)
        }
    }
}
