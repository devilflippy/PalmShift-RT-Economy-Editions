param([string]$InstallDir,[switch]$CheckOnly,[switch]$Yes)
try { Clear-Host -ErrorAction Stop } catch { }
$installer = Join-Path (Split-Path -Parent $PSScriptRoot) 'Install-PalmShift.ps1'
& $installer -Edition 'VanillaPlus' -InstallDir $InstallDir -CheckOnly:$CheckOnly -Yes:$Yes
