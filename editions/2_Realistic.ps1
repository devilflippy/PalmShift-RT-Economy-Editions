param([string]$InstallDir,[switch]$CheckOnly)
Clear-Host
$installer = Join-Path (Split-Path -Parent $PSScriptRoot) 'Install-PalmShift.ps1'
& $installer -Edition 'Realistic' -InstallDir $InstallDir -CheckOnly:$CheckOnly
