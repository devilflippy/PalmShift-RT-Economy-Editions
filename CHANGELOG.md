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
