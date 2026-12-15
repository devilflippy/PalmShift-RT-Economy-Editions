# PalmShift RT — Economy Editions v1.2.0-beta.1

**First official GitHub pre-release / Première préversion GitHub officielle.**

An **unofficial, open-source patch for [Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. The upstream mod and its original files must already be installed. **No upstream assets or executables are included.**

## English

### Three separate economy presets — all with 80% resale

| Edition | Pricing | Example: Banshee | Example: Thrax |
|---|---|---:|---:|
| **Vanilla** | Community-reported GTA VI stolen-car registration fee | $24,500 | $100,000 |
| **Vanilla+** | Registration cost plus a moderate convenience premium; **same prices as our previous v1.1 “Realistic”** | $40,000 | $175,000 |
| **Realistic** | Inspired by our original high-price Realistic profile, compressed for the GTA VI in-game economy | $71,000 | $540,000 |

**Included:** individual prices for 155 vehicles; source links and confidence labels; DualSense menu-navigation fix; safe backups; reversible Economy Editions uninstaller; old Original/Realistic/Balanced purchase-price history preserved for garage compatibility; Windows PowerShell 5.1/7 support.

**Changes since the previous beta:** the previous `Realistic` has been **renamed to `Vanilla+` with unchanged prices**. This release adds a new, more expensive `Realistic`, while keeping `Vanilla`. All three resale rates are **80%**, with a cap to prevent a profit from switching profiles.

### Download & install

Download **`PalmShift-RT-Economy-Editions-v1.2.0-beta.1.zip`** from the assets below (optionally verify against **`SHA256SUMS.txt`**). Extract the entire folder, then open PowerShell in its root. **Close the game/launcher and back up your story save and Palmshift's `scripts/.data` first.**

**Install ONE edition**, optionally adding `-InstallDir "D:\Jeux\Vodka RDNA"`:

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Vanilla.ps1" -CheckOnly
```

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\2_VanillaPlus.ps1" -CheckOnly
```

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\3_Realistic.ps1" -CheckOnly
```

**`-CheckOnly` is read-only.** Remove it to apply the selected edition after reviewing the compatibility result. For manual restore use `Uninstall-Economy.ps1`. Installation backs up the replaced script; the uninstaller restores the earliest verified pre-Economy script and preserves garage files.

**Beta warning:** prices and DualSense navigation have had limited in-game testing, but **real purchases, money transfer, car delivery, resale, garage migration and rollback in an active save have not all been fully verified**. Windows CI validates the 155 records, edition switching, previous-version upgrade and byte-identical upstream rollback on an isolated Palmshift 0.1.1 test fixture. Avoid testing with your only save.

**Vanilla price caveat:** community reports are not official Rockstar prices. **'32 Golfer and '92 Patriot** are reported not registerable in the base game, and **'95 Bison** uses a provisional fee proxy. These exceptions are labelled in `data/vehicle_prices.csv`.

## Français

### Trois éditions économiques — revente à 80 % pour les trois

| Édition | Politique de prix | Banshee | Thrax |
|---|---|---:|---:|
| **Vanilla** | Frais d'immatriculation GTA VI, d'après les relevés communautaires | 24 500 $ | 100 000 $ |
| **Vanilla+** | Frais d'immatriculation + supplément raisonnable ; **prix inchangés par rapport à notre précédente édition « Realistic » v1.1** | 40 000 $ | 175 000 $ |
| **Realistic** | Inspirée de notre toute première Realistic, mais adaptée à l'économie du jeu | 71 000 $ | 540 000 $ |

Cette préversion comprend les **155 véhicules**, le **correctif DualSense**, la sauvegarde automatique du script, un **désinstallateur**, la préservation des **anciens prix d'achat enregistrés** et une documentation bilingue. Le taux de revente est **80 % dans les trois éditions**, avec un garde-fou contre les bénéfices artificiels lors d'un changement d'édition.

**Installation :** télécharge l'archive `PalmShift-RT-Economy-Editions-v1.2.0-beta.1.zip`, décompresse-la entièrement, ferme GTA VI et VODKA RDNA, et sauvegarde ta partie et le dossier `scripts/.data`. Ouvre PowerShell **dans le dossier extrait**, puis lance le script de l'édition choisie sous `editions\`, d'abord avec **`-CheckOnly`**, puis **sans cette option** pour appliquer le correctif. Tu peux préciser `-InstallDir "D:\Jeux\Vodka RDNA"`.

**Attention : cette version est une bêta.** Les tests automatiques Windows réussissent sur une copie de Palmshift 0.1.1, mais les achats, livraisons, transactions et migrations de garage ne sont pas encore validés intégralement dans une vraie partie. Teste sur une sauvegarde séparée. Trois tarifs Vanilla restent des exceptions ou approximations (Golfer '32, Patriot '92 et Bison '95).

**Sources et crédits :** projet original **Palmshift** par Marco Morra ; basé sur **vise-trailer** par bagelshootingvertigo. Licence du correctif **GPL-3.0-or-later** ; mentions et licences d'origine conservées. Données de référence des frais GTA VI : **Leonida Bay, GTA VI vehicles reference table** (CC BY 4.0, contrôlé le 8 décembre 2026), avec liens et provenance par véhicule dans le CSV.

**Not affiliated with Rockstar Games, Take-Two Interactive, VISE or the original Palmshift author.**

Full docs: [English](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/blob/main/README.md) · [Français](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/blob/main/README_FR.md) · [Price list](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/blob/main/data/vehicle_prices.csv).
