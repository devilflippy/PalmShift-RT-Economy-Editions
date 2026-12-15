param(
    [ValidateSet('Vanilla','VanillaPlus','Realistic')]
    [string]$Edition = 'VanillaPlus',
    [string]$InstallDir,
    [switch]$CheckOnly,
    [switch]$Yes
)
try { Clear-Host -ErrorAction Stop } catch { }
$ErrorActionPreference = 'Stop'
# Unofficial PalmShift RT 0.1.1 three-edition economy patch, GPL-3.0-or-later with NOTICE.
# Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)
# Reads only local files, performs no network requests and creates a timestamped backup.

function Find-Script([string]$Dir) {
    if ([string]::IsNullOrWhiteSpace($Dir)) { return }
    $Dir = [Environment]::ExpandEnvironmentVariables($Dir.Trim().Trim('"'))
    $candidates = @(
        (Join-Path $Dir 'scripts\palmshift_rt.luau'),
        (Join-Path $Dir 'bin\scripts\palmshift_rt.luau'),
        (Join-Path $Dir 'palmshift_rt.luau')
    )
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return (Get-Item -LiteralPath $candidate).FullName
        }
    }
}

$file = $null
if ($InstallDir) {
    $file = Find-Script $InstallDir
    if (-not $file) { throw 'PalmShift not found / PalmShift introuvable dans ce dossier.' }
} else {
    $roots = @($PSScriptRoot, (Get-Location).Path)
    foreach ($app in @('app.vglalala.vodka-rdna','app.skuza.vodka')) {
        $config = Join-Path $env:APPDATA "$app\launcher-config.json"
        if (Test-Path -LiteralPath $config -PathType Leaf) {
            try {
                $cfg = Get-Content -LiteralPath $config -Raw | ConvertFrom-Json
                if ($cfg.paths.larpExe) { $roots += Split-Path -Parent $cfg.paths.larpExe }
            } catch {
                Write-Host "Skipping unreadable config / Configuration illisible : $config" -ForegroundColor Yellow
            }
        }
    }
    $found = @($roots | ForEach-Object { Find-Script $_ } | Sort-Object -Unique)
    if ($found.Count -gt 0) {
        for ($i=0; $i -lt $found.Count; $i++) {
            Write-Host ("{0}: {1}" -f ($i+1),$found[$i])
        }
        Write-Host '0: Manual folder / Dossier manuel'
        $choice = Read-Host 'Select / Choisir'
        $n = 0
        if ([int]::TryParse($choice,[ref]$n) -and $n -ge 1 -and $n -le $found.Count) {
            $file = $found[$n-1]
        }
    }
    while (-not $file) {
        $folder = Read-Host 'Install, bin or scripts folder / Dossier du jeu, bin ou scripts (Q = quit)'
        if ($folder -eq 'Q') { return }
        $file = Find-Script $folder
        if (-not $file) { Write-Host 'PalmShift not found / PalmShift introuvable.' }
    }
}

Write-Host "Edition: $Edition"
Write-Host "Target / Cible: $file"
$csv = Join-Path $PSScriptRoot 'data\vehicle_prices.csv'
$legacyCsv = Join-Path $PSScriptRoot 'data\legacy_prices.csv'
if (-not (Test-Path -LiteralPath $csv -PathType Leaf)) { throw "Missing vehicle price data: $csv" }
if (-not (Test-Path -LiteralPath $legacyCsv -PathType Leaf)) { throw "Missing historical prices: $legacyCsv" }
$records = @(Import-Csv -LiteralPath $csv -Delimiter ';' -Encoding UTF8)
$legacy = @(Import-Csv -LiteralPath $legacyCsv -Delimiter ';' -Encoding UTF8)
if ($records.Count -ne 155 -or $legacy.Count -ne 155) {
    throw "Expected 155 price records in both files; got $($records.Count) and $($legacy.Count)."
}
$ids = @{}
$legacyMap = @{}
foreach ($old in $legacy) {
    if ($legacyMap.ContainsKey($old.Model)) { throw "Duplicate historical model: $($old.Model)" }
    $legacyMap[$old.Model] = $old
}
$rows = @()
foreach ($v in $records) {
    if ($v.Model -cnotmatch '^[a-z0-9_]+$') { throw "Invalid vehicle model: $($v.Model)" }
    if ($ids.ContainsKey($v.Model)) { throw "Duplicate vehicle model: $($v.Model)" }
    if (-not $legacyMap.ContainsKey($v.Model)) { throw "No historical entry for $($v.Model)" }
    $ids[$v.Model] = $true
    $old = $legacyMap[$v.Model]
    $nums = @()
    foreach ($pair in @(
        @($v, 'VanillaUSD'),
        @($v, 'VanillaPlusUSD'),
        @($v, 'RealisticUSD'),
        @($old, 'OriginalUSD'),
        @($old, 'RealisticUSD'),
        @($old, 'BalancedUSD')
    )) {
        $n = 0
        if (-not [int]::TryParse($pair[0].($pair[1]), [ref]$n) -or $n -le 0 -or $n -gt 2147483647) {
            throw "Invalid $($pair[1]) for $($v.Model)"
        }
        $nums += $n
    }
    # Keep prices from all prior Economy Editions as valid paid amounts so
    # switching from v1.0 does not invalidate saved garage ownership.
    $rows += ('    ["{0}"] = {{{1}, {2}, {3}, {4}, {5}, {6}}},' -f $v.Model,$nums[0],$nums[1],$nums[2],$nums[3],$nums[4],$nums[5])
}

$s = [IO.File]::ReadAllText($file)
$s = $s.Replace(([string][char]13 + [string][char]10),[string][char]10)
$catalogMatches = [regex]::Matches($s,'(?m)^\{"[^"]*",\s*"[^"]*",\s*"[^"]*",\s*(\d+),\s*"([a-z0-9_]+)"')
if ($catalogMatches.Count -ne 155) { throw 'Unsupported PalmShift catalog (expected exactly 155 cars).' }
foreach ($car in $catalogMatches) {
    $id = $car.Groups[2].Value
    if (-not $legacyMap.ContainsKey($id) -or
        ([int]$legacyMap[$id].OriginalUSD -ne [int]$car.Groups[1].Value)) {
        throw "Unexpected model or original price: $id"
    }
}

function Replace-One([string]$Old,[string]$New) {
    if ([regex]::Matches($script:s,[regex]::Escape($Old)).Count -ne 1) {
        throw "Unsupported source layout, expected exactly once: $Old"
    }
    $script:s = $script:s.Replace($Old,$New)
}

if ($s.Contains('-- PALMSHIFT ECONOMY BEGIN')) {
    $rx = [regex]::new('(?s)-- PALMSHIFT ECONOMY BEGIN\n.*?-- PALMSHIFT ECONOMY END')
    if ($rx.Matches($s).Count -ne 1) { throw 'Invalid economy block, no file changed.' }
    $s = $rx.Replace($s,'-- ECONOMY INSERT',1)
} else {
    Replace-One '-- Palmshift 0.1.1 | GPL-3.0-or-later with NOTICE' (
        "-- ECONOMY INSERT" + [char]10 + '-- Palmshift 0.1.1 | GPL-3.0-or-later with NOTICE'
    )
    Replace-One 'prices[j]~=cars[slots[j]][4]' 'not historicalPrice(cars[slots[j]][5],prices[j])'
    Replace-One 'delta=p[slot]' 'delta=resale(p[slot],cars[car][4])'
    Replace-One 'local refund=if owned() then paid[owned()] else nil' (
        'local refund=if owned() then resale(paid[owned()],cars[car][4]) else nil'
    )
}
if (-not $s.Contains('local inputWas = {}')) {
    $originalInput = @'
local function press(k,pad)
    if vise.input.just_pressed(k) then return true end
    local ok,v=pcall(vise.input.pad_just_pressed,pad)
    return ok and v
end
'@
    $fixedInput = @'
local padCodes = { A = 0xC3, B = 0xC4, X = 0xC5, Y = 0xC6, DPAD_UP = 0xCB, DPAD_DOWN = 0xCC, DPAD_LEFT = 0xCD, DPAD_RIGHT = 0xCE }
local inputWas = {}
local function keyDown(code)
    local ok, value = pcall(vise.input.is_key_down, code)
    return ok and value == true
end
local function press(k,pad)
    local code = padCodes[pad]
    local keyboard = keyDown(k)
    local controller = code ~= nil and keyDown(code)
    local now = keyboard or controller
    local hit = now and not inputWas[k]
    inputWas[k] = now
    return hit
end
'@
    $originalInput = $originalInput.Replace(([string][char]13 + [string][char]10),[string][char]10)
    $fixedInput = $fixedInput.Replace(([string][char]13 + [string][char]10),[string][char]10)
    Replace-One $originalInput $fixedInput
}

$numbers = @{Vanilla=1;VanillaPlus=2;Realistic=3}
$rates = @{Vanilla=80;VanillaPlus=80;Realistic=80}
$block = @'
-- PALMSHIFT ECONOMY BEGIN
-- Unofficial Economy Editions 1.2 Beta, 3 profiles and 80% resale, modified 2026-12-15.
local economyPrices = {
-- Each model: Vanilla, VanillaPlus, Realistic, historical Original, historical Realistic, historical Balanced.
__VEHICLES__
}
local economyEdition = __EDITION__
local resalePercent = __RATE__
for _, c in cars do
    c[4] = economyPrices[c[5]][economyEdition]
end
local function historicalPrice(id,price)
    local p = economyPrices[id]
    return p ~= nil and table.find(p,price) ~= nil
end
local function resale(paid,current)
    return math.floor(math.min(paid,current)*resalePercent/100)
end
-- PALMSHIFT ECONOMY END
'@
$block = $block.Replace('__VEHICLES__',($rows -join [char]10))
$block = $block.Replace('__EDITION__',"$($numbers[$Edition])")
$block = $block.Replace('__RATE__',"$($rates[$Edition])")
$block = $block.Replace(([string][char]13 + [string][char]10),[string][char]10)
Replace-One '-- ECONOMY INSERT' $block

if (-not ($s.Contains('not historicalPrice(cars[slots[j]][5],prices[j])') -and
          $s.Contains('delta=resale(p[slot],cars[car][4])') -and
          $s.Contains('local inputWas = {}'))) {
    throw 'Patch verification failed / Echec de validation du correctif.'
}
if ($CheckOnly) {
    Write-Host 'VALIDATED (read-only) / VALIDATION OK (aucune modification)' -ForegroundColor Green
    return
}
if (-not $Yes) {
    if ((Read-Host 'Close game and launcher; install now? / Fermer le jeu et le launcher ; installer ? (Y/O)') -notin @('Y','y','O','o')) {
        Write-Host 'Cancelled / Annule.'
        return
    }
}
$backup = "$file.economy_$(Get-Date -Format 'yyyyMMdd_HHmmss_fff').bak"
$temporary = "$file.economy-stage_$([guid]::NewGuid().ToString('N')).tmp"
try {
    [IO.File]::WriteAllText($temporary,$s,[Text.UTF8Encoding]::new($false))
    # Windows atomic replacement; backup receives the original bytes.
    [IO.File]::Replace($temporary,$file,$backup)
} finally {
    if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary -Force }
}
Write-Host 'Economy installed / Edition installee.' -ForegroundColor Green
Write-Host "Backup / Sauvegarde : $backup"
