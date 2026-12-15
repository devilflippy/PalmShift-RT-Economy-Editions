# PalmShift RT — Economy Editions (unofficial)

**Status: v1.0.0-beta.1 — community testing.** This project is an open-source **patch for [Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. It is not a standalone copy of the game or of Palmshift; the official Palmshift files and dependencies must already be installed.

[🇫🇷 Lire en français](README_FR.md) · [Vehicle price table](data/vehicle_prices.csv) · [Source installer](Install-PalmShift.ps1) · [Upstream project](https://github.com/Piixell/Palmshift)

## Features

- **Original Fixed:** Palmshift's original catalogue prices, **100%** resale. Includes the input fix and safe recognition of purchases from any edition.
- **Realistic:** individually estimated, US-market-inspired prices for **155 vehicles**, **75%** resale.
- **Balanced:** lower prices tuned for game progression, **85%** resale.
- A **DualSense/controller input fix** for PalmShift RT, adapted from a fix tested in one real player installation.
- Automatically finds known VODKA / VODKA RDNA installation paths when possible, or accepts a **manual path**.
- Supports switching editions **without changing the phone UI**. Only one edition may be active at a time.
- Preserves the original purchase cost, accepts historical prices from any of the three editions, and caps resale to the **lower of amount paid and current listed price**, before applying the edition's resale rate. This prevents making money merely by changing editions.
- Creates a timestamped backup of the existing Luau script before replacing it. **Does not edit game executables, other mods, or Palmshift's .data files.**
- **No network calls, telemetry, executable downloads, obfuscation or hidden installer actions.** Source is readable in this repository.

## Requirements

Windows PowerShell **5.1 or 7**, an installed copy of **Palmshift 0.1.1** with its original image sheets and dependencies, and a compatible GTA VI/LARP/VISE setup as specified by upstream. Other versions, forks and launchers have **not** been validated.

> **Back up your story save and Palmshift's `scripts/.data` folder before testing purchases.** Purchases affect in-game bank funds; use a test save for initial economy testing. Close the game and launcher before installing or changing editions.

## Install / switch editions

Download the repository using **Code → Download ZIP**, extract the **whole folder** and open PowerShell in the extracted folder. Choose **exactly one** command:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\1_Original.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\2_Realistic.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\3_Balanced.ps1
```

The execution-policy override applies only to the launched PowerShell process. **Read the script before running it.** The installer shows any detected installation and lets you choose; otherwise, enter the installation root, `bin`, or `scripts` folder.

You can also specify a path directly, e.g.:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\2_Realistic.ps1 -InstallDir "D:\Your Folder\Larp\bin"
```

For a **read-only compatibility check** (does not modify files), append `-CheckOnly` to the chosen command. You can also use `Install-PalmShift.ps1 -Edition Original|Realistic|Balanced` directly.

**Do not switch editions during an active or pending payment.** Close the game before switching. Test the phone UI, buying, delivery and resale after installing. The current retail price will change, but a vehicle's recorded purchase price is retained in the garage data.

## Uninstall the Economy Editions (keep Palmshift)

There is now a **separate, open-source rollback script**: [`Uninstall-Economy.ps1`](Uninstall-Economy.ps1). It removes **our Economy Editions changes only** by restoring the **earliest verified pre-Economy backup** of `palmshift_rt.luau`. It **does not uninstall upstream Palmshift**, remove its image sheets, alter your game saves or delete your garage data.

**Close the game and launcher** first; keep a copy of your story save and `scripts/.data`. If you purchased vehicles at modified prices, the original Palmshift may not recognize those purchases after the rollback.

From the extracted repository folder, first run a **read-only compatibility check**:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Uninstall-Economy.ps1 -CheckOnly
```

If the script confirms a valid backup, restore it:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Uninstall-Economy.ps1
```

The installer/uninstaller will look for known locations and also accepts `-InstallDir "D:\Your Folder\Larp\bin"`. The uninstaller prompts for confirmation, preserves **all earlier backups**, and backs up the active patched script and `scripts/.data/palmshift_rt.json` (when present) before restoring. If it finds no verified original backup, it **refuses to modify files**. A `-Yes` switch exists for unattended testing; do not use it unless you are certain of the target.

Manual fallback: locate `palmshift_rt.luau.economy_YYYYMMDD_HHMMSS_mmm.bak` files next to your script and restore **the first one created before any Economy edition was installed** (not simply the latest backup), after separately backing up the current script and garage data.

For **complete removal of the upstream Palmshift app**, follow its original installation and removal instructions; this tool intentionally does not delete Palmshift itself.

## Comparison

| Example vehicle | Original | Realistic | Balanced |
|---|---:|---:|---:|
| Banshee | $24,000 | $95,000 | $55,000 |
| Comet S2 | $44,000 | $135,000 | $80,000 |
| Itali RSX | $58,000 | $550,000 | $220,000 |
| Emerus | $72,000 | $1,200,000 | $480,000 |
| Zorrusso | $68,500 | $1,800,000 | $650,000 |
| Default resale | 100% | 75% | 85% |

**Prices are gameplay estimates, not verified market valuations or official pricing.** The full 155-model editable table is in [data/vehicle_prices.csv](data/vehicle_prices.csv).

## Testing / limitations

- **Live test:** one player installed the **Realistic** edition on Windows, confirmed the 155-car catalog, six representative updated prices and working DualSense navigation.
- **Automated Windows test:** CI checks installing all three editions consecutively on an isolated Palmshift 0.1.1 fixture, switching editions, read-only rollback, full rollback with byte-identical restoration and repeat-safe uninstall.
- **Still beta:** live purchases, banking, delivery, resale and garage migration between editions have **not** been validated in gameplay. Do not treat any money or save handling as production-tested.
- Installation requires an already-installed compatible Palmshift 0.1.1 and refuses unexpected scripts/layouts when safety checks fail.
- Please report the edition, launcher/VISE version, installed upstream Palmshift version and the exact message when submitting an issue. **Never share personal save files or account identifiers.**

## Source, credits and license

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Original Palmshift by **Marco Morra** ([upstream](https://github.com/Piixell/Palmshift)). Our unofficial contributions: DualSense input correction, three economies, price-history checks and an installer for alternative paths. The combined work is subject to **GPL-3.0-or-later**, with mandatory attribution requirements from [NOTICE](NOTICE); the original MIT contributions retain [LICENSE-MIT](LICENSE-MIT). Both upstream notices [NOTICE](NOTICE) and [NOTICE.md](NOTICE.md) have been preserved, unchanged, from the official v0.1.1 package. We do not redistribute the upstream images, textures, game files or executables.

Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, VISE or the Palmshift developers.
