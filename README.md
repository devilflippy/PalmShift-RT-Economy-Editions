# PalmShift RT — Three Economy Editions (unofficial)

> **📦 Published pre-release:** **[v1.2.0-beta.1](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/tag/v1.2.0-beta.1)** · **[Download the ready-to-install ZIP](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/download/v1.2.0-beta.1/PalmShift-RT-Economy-Editions-v1.2.0-beta.1.zip)** · [SHA-256 checksum](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/download/v1.2.0-beta.1/SHA256SUMS.txt). Unzip the complete folder and select **one** of the three edition launchers. **Beta: back up your saves before buying or switching.**


**Status: v1.2.0-beta.1 — community testing.** An open-source patch for **[Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. You need the official Palmshift app, its original resources, and a compatible VISE/GTA VI setup.

[🇫🇷 Lire en français](README_FR.md) · [155-vehicle price table](data/vehicle_prices.csv) · [Source installer](Install-PalmShift.ps1) · [Original Palmshift](https://github.com/Piixell/Palmshift)

## Three editions — 80% resale in all three

| Edition | Pricing approach | Resale |
|---|---|---:|
| **1. Vanilla** | Community-reported GTA VI stolen-car **registration fees**. | **80%** |
| **2. Vanilla+** | Exactly the same price table as the former **two-tier Realistic** edition (registration plus ~55–75% convenience markup). | **80%** |
| **3. Realistic** | Inspired by the **earliest, more expensive Realistic** edition, but **rescaled to GTA VI's game economy**. Higher than Vanilla+, without the prior multi-million-dollar outliers. | **80%** |

**Name change:** The v1.1 `Realistic` edition is now **`VanillaPlus`** with its original v1.1 prices **unchanged**. The first beta's very high `Realistic` prices (e.g. $95,000 Banshee; $3,000,000 Thrax) inform the **new** `Realistic` tier, but are **not copied over**. Only one edition is installed at a time; there is no phone settings menu.

### In-game dollar comparison

| Vehicle | Vanilla | Vanilla+ | Realistic |
|---|---:|---:|---:|
| '92 Grouse | $1,400 | $2,500 | **$4,250** |
| Montagne XL | $3,400 | $5,500 | **$14,500** |
| Dominator | $9,900 | $16,000 | **$27,500** |
| Baller | $10,000 | $16,000 | **$26,000** |
| Banshee | $24,500 | $40,000 | **$71,000** |
| Cavalcade XL | $28,250 | $45,000 | **$80,000** |
| Gauntlet Hellfire | $28,400 | $45,000 | **$76,000** |
| Comet S2 | $31,250 | $50,000 | **$92,000** |
| Itali RSX | $40,650 | $70,000 | **$170,000** |
| Emerus | $59,900 | $105,000 | **$285,000** |
| Furia | $66,250 | $115,000 | **$210,000** |
| Zorrusso | $87,400 | $150,000 | **$410,000** |
| Thrax | $100,000 | $175,000 | **$540,000** |

Every vehicle is individually represented in the [155-row pricing table](data/vehicle_prices.csv).

### New Realistic: how older valuations were adapted

Rather than using the previous extremely high prices directly, the new Realistic tier compresses those prices relative to Vanilla+ using:

`Realistic = Vanilla+ + 0.5 × √(original Realistic × Vanilla+)`, **rounded up**.

Rounding increments are $250 below $10k, $500 below $50k, $1k below $150k, $5k below $400k, and $10k at or above $400k. GitHub Actions verifies all 155 calculations.

This yields a **$540,000 Thrax** instead of the earlier **$3,000,000** while keeping it notably more expensive than the Vanilla+ Thrax. **These are gameplay balancing choices, not verified real-world dealership prices.**

### Source of the Vanilla fees

The fees are taken primarily from **[Leonida Bay's GTA VI reference table](https://leonidabay.com/en/open-data)** (checked December 8, 2026, released under **CC BY 4.0**; original [CSV](https://leonidabay.com/datos/vehiculos.csv)). Additional community sources such as GTABase, Dexerto, and Viced.gg are linked per vehicle in the data table.

Each row includes **SourceStatus, SourceURL and Note**: **146 community-recorded** fee estimates, **6 additionally reported**, **2 not-registerable exceptions**, and **1 provisional proxy**. The **'32 Golfer** and **'92 Patriot** reportedly **cannot be registered in base-game GTA VI** and retain nominal values to keep the catalog complete. The **'95 Bison** (`bison4`) uses a provisional comparable-vehicle estimate. **These three Vanilla entries are not verified registration fees.**

**Vanilla is not an official sale price.** In GTA VI these fees generally apply to registering a *stolen* vehicle. Palmshift instead offers a catalog purchase with delivery. **80% resale is an addon rule, not Rockstar's stolen-car resale rate.**

## Features

- DualSense/controller input fix for Palmshift RT, tested on one player's setup.
- VODKA / VODKA RDNA installation detection or manual directory selection.
- **80% resale in all three profiles**, capped on the **lower of recorded paid price and current catalog price** to stop edition-switching resale exploits.
- Historical ownership prices from our prior Original/Realistic/Balanced editions are retained in [data/legacy_prices.csv](data/legacy_prices.csv) **for save compatibility only**, not as selectable profiles.
- Timestamped backup of every script replaced; rollback uninstaller; no garage-data edits during installation.
- Auditable source PowerShell scripts with no hidden executable download, telemetry or obfuscation.

**Requirements:** Windows PowerShell **5.1 or 7**, installed official **Palmshift 0.1.1** with all official assets and dependencies, compatible game and launcher. Other versions/forks are unsupported until tested.

## Installation

**Back up your story save and Palmshift's `scripts/.data` first.** Purchases change in-game money. Close the game and launcher before changing editions, and preferably test on a separate save.

Use **Code → Download ZIP**, extract the **whole folder**, and open PowerShell **in the extracted repository root**. Run exactly one:

**Vanilla**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Vanilla.ps1"
```

**Vanilla+**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\2_VanillaPlus.ps1"
```

**Realistic**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\3_Realistic.ps1"
```

The installer proposes detected installations or lets you enter the game folder, `bin`, or `scripts`. For an explicit directory and **read-only compatibility check**:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\3_Realistic.ps1" -InstallDir "D:\Games\Vodka RDNA" -CheckOnly
```

Remove `-CheckOnly` to install after verification. The `ExecutionPolicy Bypass` option applies only to the launched PowerShell process; read the script first. **Switching editions:** close the game, launch the other edition's script and verify prices. **Do not switch during a pending payment.**

## Uninstall only OUR changes

[`Uninstall-Economy.ps1`](Uninstall-Economy.ps1) restores the **earliest verified pre-Economy original script backup** and keeps upstream Palmshift, images, other mods and game saves. It backs up the active script and (if present) Palmshift's garage JSON.

**Dry run:**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1" -CheckOnly
```

**Restore after closing the game and backing up your save:**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1"
```

**Warning:** the unmodified upstream Palmshift script may not recognize garage purchases made at custom prices. Keep your story save and `scripts/.data` backup. The uninstaller **does not remove original Palmshift**.

## Beta tests, credits and license

**In-game confirmed so far:** a prior Realistic edition installed, its catalog appeared, and DualSense navigation worked. **Automated testing:** Windows checks 155 prices, installation, edition switching, PowerShell compatibility, old beta upgrades and byte-perfect rollback against a clean Palmshift 0.1.1 fixture. **Still untested in complete live gameplay:** new tier pricing, payments, delivery, resale, and save migration.

Report vehicle/model and exact details via GitHub Issues; **never post personal save data**.

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Original Palmshift by **Marco Morra** ([official repository](https://github.com/Piixell/Palmshift)). Modified code: community Economy Editions. **GPL-3.0-or-later**, with original [LICENSE](LICENSE), [LICENSE-MIT](LICENSE-MIT), [NOTICE](NOTICE) and [NOTICE.md](NOTICE.md) retained. No upstream images, textures, game assets or executables redistributed.

Data attribution: **Leonida Bay (2026), GTA VI vehicles: reference table**, **CC BY 4.0**, verified December 8, 2026, linked above. Not affiliated with Rockstar Games, Take-Two Interactive, VISE or the original authors.
