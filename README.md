# PalmShift RT — Realistic & Vanilla Economy Editions (unofficial)

**Status: v1.1.0-beta.1 — source available, gameplay economy testing pending.** This project is a transparent, open-source **patch for [Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. It requires the official Palmshift app, its resources, and a compatible GTA VI/VISE setup.

[🇫🇷 Français](README_FR.md) · [155-vehicle price table](data/vehicle_prices.csv) · [Source installer](Install-PalmShift.ps1) · [Original Palmshift](https://github.com/Piixell/Palmshift)

## Only TWO editions — both with 80% resale

| Edition | Purchase price | Resale |
|---|---|---|
| **Realistic** | GTA VI's reported stolen-car registration fee **plus a moderate premium** for a legitimate purchase and delivery | **80%** |
| **Vanilla** | The **reported GTA VI registration fee**, with clearly marked exceptions where no fee exists or is reliably known | **80%** |

**Important:** Vanilla here means **base game's registration fee**, **not** the previous Palmshift author's original catalogue price. GTA VI does not generally sell these cars through Palmshift. Neither edition reproduces GTA VI's actual stolen-vehicle sale value: **80% resale is a deliberate rule of this addon, chosen by the project owner.**

### Comparison (in-game dollars)

| Vehicle | Vanilla fee | Realistic premium |
|---|---:|---:|
| '92 Grouse | $1,400 | $2,500 |
| Montagne XL | $3,400 | $5,500 |
| Dominator | $9,900 | $16,000 |
| Baller | $10,000 | $16,000 |
| Banshee | $24,500 | $40,000 |
| Cavalcade XL | $28,250 | $45,000 |
| Gauntlet Hellfire | $28,400 | $45,000 |
| Comet S2 | $31,250 | $50,000 |
| Itali RSX | $40,650 | $70,000 |
| Emerus | $59,900 | $105,000 |
| Furia | $66,250 | $115,000 |
| Zorrusso | $87,400 | $150,000 |
| Thrax | $100,000 | $175,000 |

Realistic premium pricing: a documented fee with a category-dependent **~55–75% markup**, rounded to convenient amounts, with the shown comparison vehicles individually tuned. The difference covers buying and convenient delivery rather than stealing and registering a car. Prices can be inspected and proposed for correction via [data/vehicle_prices.csv](data/vehicle_prices.csv).

## Price provenance and known exceptions

The GTA VI fees are **community-reported**, not an official Rockstar price file. The main open dataset is **[Leonida Bay, GTA VI vehicles reference table, checked 8 December 2026](https://leonidabay.com/en/open-data)**, provided under **CC BY 4.0**, attributed here as required (data download: [vehiculos.csv](https://leonidabay.com/datos/vehiculos.csv)). Additional model checks use GTABase, Dexerto, Viced.gg and game scan guides, linked per vehicle.

Every one of the **155 rows** includes a **SourceStatus, SourceURL and Note** so anyone can audit or challenge individual fees. The classifications are: **146 community-recorded**, **6 additional reported**, **2 exceptions**, **1 provisional proxy**. **Do not present all 155 prices as independently verified vanilla fees.**

**Known exceptions:** The **'32 Golfer** and **'92 Patriot** are reported **not registerable** in the base game, despite nominal community values used here to keep the 155-car Palmshift catalogue usable. The **'95 Bison** (model `bison4`) has no reliably documented registration fee in the selected sources; its Vanilla column uses a **provisional comparison with the Bison 1800**. These **three values are not verified vanilla registration prices**. Help us correct them using a reproducible in-game scan and precise model ID.

## Features and compatibility

- Two separate, openly auditable PowerShell entry points. **No phone settings menu** and only one edition installed at a time.
- DualSense/controller fix for Palmshift RT, previously tested on one player's setup.
- Installation discovery from common VODKA and VODKA RDNA configuration locations, or **manual directory**.
- **80% resale on both editions**, calculated from the **lower of recorded purchase price and current catalogue price**. Switching editions cannot inflate existing recorded purchases.
- Garage ownership accepts historical purchase prices from the previously published **Original / Realistic / Balanced** package. Those three old purchase-price columns remain in [data/legacy_prices.csv](data/legacy_prices.csv) for **save compatibility only**; they are not installable editions.
- Timestamped backup of the script before each change, reversible uninstaller, no edits to `scripts/.data` during installation, no network requests from the installer, no telemetry or obfuscation.

**Requirements:** Windows PowerShell **5.1 or 7**, existing **official Palmshift 0.1.1** installation and files, and the compatible game/launcher environment required upstream. Other versions/forks are unsupported until tested.

## Installation / switching

**Back up your story save and Palmshift's `scripts/.data` first.** Purchases affect in-game money. Close the game and launcher before changing editions.

Download via **Code → Download ZIP** and extract the *entire* folder. Open PowerShell in the extracted repository root and run exactly one:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Realistic.ps1"
```

or

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\2_Vanilla.ps1"
```

The installer shows detected installations or requests a manual location. Specify one directly:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Realistic.ps1" -InstallDir "D:\Your Folder\Larp\bin" -CheckOnly
```

The optional **`-CheckOnly` performs a read-only compatibility test**. Remove that option to install after checking the result. The `ExecutionPolicy Bypass` flag affects only this process; read the script first. The same installer is called internally from both entry points.

To switch edition, **close the game and launcher**, run the other entry point, then verify price display and garage ownership before making a purchase. **Never change editions during an active or pending payment.**

## Uninstall only OUR modifications

The [`Uninstall-Economy.ps1`](Uninstall-Economy.ps1) script restores the earliest verified pre-Economy `palmshift_rt.luau` backup and preserves the original Palmshift mod, other mods and game data. It first saves the active script and (if present) Palmshift's garage JSON.

Read-only check:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1" -CheckOnly
```

Restore after closing the game/launcher and independently backing up your save:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1"
```

**Warning:** vehicles bought at new economy prices may not be recognized by the unmodified upstream Palmshift script. Keep the saved game and `scripts/.data` backup and review the displayed pre-mod backup before confirming. Full removal of *original Palmshift* is not included.

## Beta status, contributions, credits

The previous three-edition beta was tested by one player for **Realistic price display and DualSense navigation**. The **new two-edition pricing, purchases, deliveries, resale, saved-vehicle migration and rollback under live gameplay remain to be tested**. Automated Windows tests use an isolated official Palmshift 0.1.1 fixture; they are **not a substitute for in-game tests**. Open an Issue for mismatched fees and include a source/WAiNK screenshot and vehicle model (no personal save files).

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Original Palmshift: **Marco Morra** ([upstream](https://github.com/Piixell/Palmshift)). Modified code: community Economy Editions. License: **GPL-3.0-or-later**, with original [NOTICE](NOTICE), [NOTICE.md](NOTICE.md), [LICENSE](LICENSE) and [LICENSE-MIT](LICENSE-MIT) retained. No upstream images, textures, executable files or game assets redistributed.

GTA VI price dataset reference: **Leonida Bay (2026), GTA VI vehicles: reference table**, CC BY 4.0, data checked 8 December 2026, linked above.

Not affiliated with Rockstar Games, Take-Two Interactive, the upstream author or VISE.
