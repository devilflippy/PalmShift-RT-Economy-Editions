param([string]$InstallDir,[switch]$CheckOnly)
try { Clear-Host -ErrorAction Stop } catch { }
$installer = Join-Path (Split-Path -Parent $PSScriptRoot) 'Install-PalmShift.ps1'
& $installer -Edition 'Balanced' -InstallDir $InstallDir -CheckOnly:$CheckOnly
