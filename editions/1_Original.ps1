param([string]$InstallDir,[switch]$CheckOnly)
try { Clear-Host -ErrorAction Stop } catch { }
$installer = Join-Path (Split-Path -Parent $PSScriptRoot) 'Install-PalmShift.ps1'
& $installer -Edition 'Original' -InstallDir $InstallDir -CheckOnly:$CheckOnly
