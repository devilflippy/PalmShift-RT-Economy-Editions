param(
    [string]$InstallDir,
    [switch]$CheckOnly,
    [switch]$Yes
)
try { Clear-Host -ErrorAction Stop } catch { }
$ErrorActionPreference = 'Stop'
# PalmShift RT Economy Editions rollback (not the upstream Palmshift uninstaller).
# GPL-3.0-or-later with the original NOTICE preserved.
# Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)
# No internet access. Preserves Palmshift's assets and .data; restores the oldest
# verified pre-Economy installer backup, keeping another copy of the active file.

function Find-Script([string]$Dir) {
    if ([string]::IsNullOrWhiteSpace($Dir)) { return }
    $Dir = [Environment]::ExpandEnvironmentVariables($Dir.Trim().Trim('"'))
    if (Test-Path -LiteralPath $Dir -PathType Leaf) {
        if ((Split-Path $Dir -Leaf) -ieq 'palmshift_rt.luau') {
            return (Get-Item -LiteralPath $Dir).FullName
        }
        return
    }
    foreach ($candidate in @(
        (Join-Path $Dir 'scripts\palmshift_rt.luau'),
        (Join-Path $Dir 'bin\scripts\palmshift_rt.luau'),
        (Join-Path $Dir 'palmshift_rt.luau')
    )) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return (Get-Item -LiteralPath $candidate).FullName
        }
    }
}

$file = $null
if ($InstallDir) {
    $file = Find-Script $InstallDir
    if (-not $file) {
        throw 'PalmShift not found in specified folder / PalmShift introuvable dans ce dossier.'
    }
} else {
    $roots = @($PSScriptRoot, (Get-Location).Path)
    foreach ($app in @('app.vglalala.vodka-rdna','app.skuza.vodka')) {
        $config = Join-Path $env:APPDATA "$app\launcher-config.json"
        if (Test-Path -LiteralPath $config -PathType Leaf) {
            try {
                $cfg = Get-Content -LiteralPath $config -Raw | ConvertFrom-Json
                if ($cfg.paths.larpExe) {
                    $roots += Split-Path -Parent $cfg.paths.larpExe
                }
            } catch {
                Write-Host "Skipping unreadable config / Configuration illisible : $config" -ForegroundColor Yellow
            }
        }
    }
    $found = @($roots | ForEach-Object { Find-Script $_ } | Sort-Object -Unique)
    if ($found.Count -gt 0) {
        for ($i = 0; $i -lt $found.Count; $i++) {
            Write-Host ("{0}: {1}" -f ($i + 1), $found[$i])
        }
        Write-Host '0: Manual folder / Dossier manuel'
        $choice = Read-Host 'Select / Choisir'
        $n = 0
        if ([int]::TryParse($choice, [ref]$n) -and $n -ge 1 -and $n -le $found.Count) {
            $file = $found[$n - 1]
        }
    }
    while (-not $file) {
        $folder = Read-Host 'Game folder, bin, scripts or file / Dossier ou fichier (Q = quit)'
        if ($folder -eq 'Q') { return }
        $file = Find-Script $folder
        if (-not $file) {
            Write-Host 'PalmShift not found / PalmShift introuvable.' -ForegroundColor Yellow
        }
    }
}

Write-Host "Target / Cible : $file"
$current = [IO.File]::ReadAllText($file)
$marker = '-- PALMSHIFT ECONOMY BEGIN'
if (-not $current.Contains($marker)) {
    Write-Host 'No Economy Editions patch is active; nothing was modified.' -ForegroundColor Green
    Write-Host 'Aucun correctif Economy Editions actif : rien a modifier.' -ForegroundColor Green
    return
}

$directory = Split-Path -Parent $file
$backups = @(Get-ChildItem -LiteralPath $directory -File |
    Where-Object { $_.Name -match '^palmshift_rt\.luau\.economy_[0-9]{8}_[0-9]{6}_[0-9]{3}\.bak$' } |
    Sort-Object Name)

$restore = $null
foreach ($backup in $backups) {
    # Never restore an older Economy Edition in place of the unpatched script.
    $candidate = [IO.File]::ReadAllText($backup.FullName)
    if ((-not $candidate.Contains($marker)) -and
        $candidate.Contains('local cars={') -and
        $candidate.Contains('Palmshift 0.1.1')) {
        $restore = $backup
        break
    }
}
if (-not $restore) {
    throw 'No verified pre-Economy backup found. Nothing was changed. / Pas de sauvegarde originale valide. Aucune modification.'
}
Write-Host "Pre-mod script / Script avant modification : $($restore.FullName)" -ForegroundColor Cyan
Write-Host 'Restoring this file removes all three Economy Editions but keeps Palmshift itself.'
Write-Host 'Cette restauration retire les editions Economy, mais conserve Palmshift officiel.'
Write-Host 'WARNING: Save your game and scripts\.data separately if you bought vehicles with modified prices.' -ForegroundColor Yellow
Write-Host 'ATTENTION : Sauvegardez votre partie et scripts\.data si vous avez achete des vehicules aux nouveaux prix.' -ForegroundColor Yellow

if ($CheckOnly) {
    Write-Host 'VALIDATED (read-only): verified rollback available, no files modified.' -ForegroundColor Green
    Write-Host 'VALIDATION OK (lecture seule) : restauration possible, aucun fichier modifie.' -ForegroundColor Green
    return
}
if (-not $Yes) {
    $answer = Read-Host 'Close the game and launcher. Restore previous script? / Fermer le jeu et restaurer ? (Y/O)'
    if ($answer -notin @('Y','y','O','o')) {
        Write-Host 'Cancelled / Annule.'
        return
    }
}

$suffix = Get-Date -Format 'yyyyMMdd_HHmmss_fff'
$currentBackup = "$file.economy_before_uninstall_$suffix.bak"
$stage = "$file.economy-restore_$([guid]::NewGuid().ToString('N')).tmp"
$data = Join-Path $directory '.data\palmshift_rt.json'
$dataBackup = "$data.economy_before_uninstall_$suffix.bak"
try {
    # Do not silently drop garage information: make a separate copy before restoring.
    if (Test-Path -LiteralPath $data -PathType Leaf) {
        Copy-Item -LiteralPath $data -Destination $dataBackup -ErrorAction Stop
        Write-Host "Garage data backup / Sauvegarde garage : $dataBackup"
    }
    # Preserve exact script bytes; no text decoding or re-encoding.
    [IO.File]::Copy($restore.FullName, $stage)
    # Atomic replacement on the same volume; Windows saves the active patch in
    # economy_before_uninstall_<timestamp>.bak. All earlier backups are retained.
    [IO.File]::Replace($stage, $file, $currentBackup)
} finally {
    if (Test-Path -LiteralPath $stage) {
        Remove-Item -LiteralPath $stage -Force
    }
}
if ([IO.File]::ReadAllText($file).Contains($marker)) {
    throw 'The restored script still contains an Economy marker. Please review backups.'
}
Write-Host 'Economy Editions removed successfully; original Palmshift preserved.' -ForegroundColor Green
Write-Host 'Economy Editions desinstalle ; Palmshift original conserve.' -ForegroundColor Green
Write-Host "Previous active script / Ancien script actif : $currentBackup"
Write-Host 'The game save, garage data, images and other mods were not removed.'
