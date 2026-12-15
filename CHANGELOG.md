# Changelog / Historique

## v1.2.0-beta.1 — 2026-12-15

### Français

- **Trois éditions** : **Vanilla** (frais d'immatriculation GTA VI), **Vanilla+** (tarifs à l'identique de l'ancienne v1.1 Realistic), **Realistic** (prix de notre première version Realistic compressés pour s'adapter à l'économie du jeu).
- **Revente : 80 % pour les trois éditions**, plafonnée selon le prix réellement payé et le prix catalogue actuel.
- Ajout des trois tarifs individuels pour chacun des **155 véhicules** dans `data/vehicle_prices.csv`.
- Calcul de la nouvelle Realistic par `Vanilla+ + 0,5 × √(ancienne Realistic × Vanilla+)`, avec arrondi au palier supérieur.
- Conservation de tous les anciens prix d'achat enregistrés pour l'intégrité du garage, corrections DualSense, sauvegardes et désinstallateur.
- Installateurs renommés : `1_Vanilla.ps1`, `2_VanillaPlus.ps1`, `3_Realistic.ps1`. Les anciens noms ambigus ont été supprimés.
- Tests Windows sur les trois économies, leur changement et la restauration du script officiel, avec vérification des prix historiques.
- **Bêta :** les achats, les livraisons, la revente et la migration du garage n'ont pas encore été testés complètement en jeu.

### English

- **Three editions:** **Vanilla** (GTA VI registration fees), **Vanilla+** (prices identical to the former v1.1 Realistic), and **Realistic** (original expensive Realistic valuations compressed to fit GTA VI's game economy).
- **Resale: 80% in all three**, capped by the lower of paid purchase cost and current catalog price.
- Added all three individual prices for the **155 vehicle models** in `data/vehicle_prices.csv`.
- New Realistic derived as `Vanilla+ + 0.5 × √(old Realistic × Vanilla+)`, rounded upwards.
- Preserves legacy purchase-price compatibility, DualSense fix, backup/uninstaller and bilingual documentation.
- Three new launchers: `1_Vanilla.ps1`, `2_VanillaPlus.ps1`, `3_Realistic.ps1`. Ambiguous older launchers removed.
- Windows tests cover all three editions, price math and returning to the upstream source after rollback.
- **Beta:** purchases, delivery, resale and saved-garage migration still require live gameplay tests.

---

## v1.1.0-beta.1 — 2026-12-15

### English

- **Exactly two choices:** **Realistic** (slightly higher than the GTA VI registration cost) and **Vanilla** (same reported registration cost), with **80% resale on BOTH**.
- Replaced all 155 price rows with per-model GTA VI registration references and a moderate Realistic markup.
- Added source URL and status on every vehicle, using the Leonida Bay CC BY 4.0 dataset with attribution plus six additional community-reported sources.
- Clearly marked **three Vanilla exceptions**: Golfer '32 and Patriot '92 are not registerable in the base game, and Bison '95 has a provisional proxy fee.
- Archived prior Original/Realistic/Balanced prices in data/legacy_prices.csv **only to preserve existing garage purchase records**. Old editions are removed from installation choices.
- Kept the controller fix, safe backups and Economy Editions rollback. Windows CI validates both new editions and rollback on a clean upstream Palmshift 0.1.1 fixture.
- **Beta:** new pricing/transactions have not yet been validated through full gameplay.

### Français

- **Deux éditions uniquement : Realistic** (légèrement plus chère que l'immatriculation dans GTA VI) et **Vanilla** (tarif d'immatriculation communautaire), avec **80 % de revente dans les DEUX**.
- Recalcul des 155 prix avec traçabilité des relevés et ajustement raisonnable pour Realistic.
- Chaque ligne indique sa source et son statut : dataset Leonida Bay sous CC BY 4.0 avec attribution, plus six sources complémentaires.
- **Trois exceptions signalées :** Golfer '32 et Patriot '92 non immatriculables, Bison '95 au prix provisoire.
- Anciens tarifs Original/Realistic/Balanced conservés uniquement dans data/legacy_prices.csv pour éviter de perdre les véhicules achetés auparavant ; ces éditions ne sont plus installables.
- Correctif DualSense et restauration conservés. Les tests Windows utilisent une copie de Palmshift 0.1.1 officiel.
- **Bêta :** nouvelles transactions et nouveaux tarifs encore à valider en jeu.

---

# Changelog / Historique

## v1.0.0-beta.1 — 2026-12-15

Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)

### English

- Added a bilingual, automatic `Uninstall-Economy.ps1` which restores the earliest verified pre-Economy script backup without deleting Palmshift or garage data. Read-only dry-run and manual folder selection available.
- Added safe active-script and optional garage-JSON backup before rollback.
- Expanded Windows CI to test installing all three editions consecutively and byte-perfect restoration of the upstream script.
- Realistic catalog pricing and DualSense navigation validated in one real player installation; financial transactions remain untested.
- Three switchable economy editions: Original (100% resale), Realistic (75%), Balanced (85%).
- Separate, editable price records for 155 vehicles; individually estimated, not certified real-world values.
- DualSense / controller input fix validated in one player installation.
- Detects known installations; supports manual installation folder and a read-only `-CheckOnly` mode.
- Timestamped rollback of the original script; no changes to garage data.
- Protects historical purchase prices between economy editions; resale capped by actual purchase cost or current price.
- Open-source PowerShell installer, bilingual documentation, upstream licensing and attribution, Windows CI static checks.

**Beta limitation:** install, banking, saves and economy switching have not been verified through a complete live gameplay test. No stable release is claimed.

### Français

- Ajout de `Uninstall-Economy.ps1`, un désinstalleur bilingue restaurant la première sauvegarde valide avant nos modifications, sans supprimer Palmshift ni les données du garage.
- Sauvegarde du script courant et, si présent, du JSON du garage avant restauration ; vérification en lecture seule et sélection manuelle du dossier.
- Tests automatiques Windows étendus pour les trois éditions successives et le retour octet pour octet au script original.
- Affichage Realistic et navigation DualSense confirmés sur une installation réelle ; transactions encore non testées.
- Trois économies interchangeables : Original (revente 100 %), Realistic (75 %) et Balanced (85 %).
- Tableau éditable des prix de 155 véhicules, avec des estimations non certifiées.
- Correctif de la manette DualSense validé sur une installation utilisateur.
- Détection des installations connues, saisie manuelle du dossier et vérification sans écriture avec `-CheckOnly`.
- Sauvegarde horodatée de l'ancien script sans modification des données du garage.
- Préservation des prix d'achat historiques entre éditions et plafonnement de la revente.
- Installateur PowerShell ouvert, documentation bilingue, licences/crédits et contrôles statiques sous Windows.

**Limite de la bêta :** les achats, sauvegardes, reventes et changements d'économie n'ont pas encore été validés par un test complet en jeu.
