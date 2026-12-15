# PalmShift RT — 3 éditions économiques (non officiel)

> **📦 Préversion publiée :** **[v1.2.0-beta.1](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/tag/v1.2.0-beta.1)** · **[Télécharger le ZIP prêt à installer](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/download/v1.2.0-beta.1/PalmShift-RT-Economy-Editions-v1.2.0-beta.1.zip)** · [Empreinte SHA-256](https://github.com/devilflippy/PalmShift-RT-Economy-Editions/releases/download/v1.2.0-beta.1/SHA256SUMS.txt). Décompresse le dossier entier et utilise **un seul** des trois installateurs. **Bêta : sauvegarde ta partie avant de tester les achats ou de changer d'édition.**


**Version : v1.2.0-beta.1 (en test).** Ce projet modifie les prix du catalogue de **[Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. Il faut déjà posséder Palmshift et ses ressources originales, ainsi qu'un environnement VISE/GTA VI compatible.

[🇬🇧 English](README.md) · [Prix des 155 véhicules](data/vehicle_prices.csv) · [Installateur](Install-PalmShift.ps1) · [Projet original](https://github.com/Piixell/Palmshift)

## Trois éditions, toutes avec 80 % de revente

| Édition | Politique de prix | Revente |
|---|---|---:|
| **1. Vanilla** | Tarifs d'immatriculation des véhicules volés dans GTA VI, d'après les relevés communautaires. | **80 %** |
| **2. Vanilla+** | Les prix de notre précédente édition « Realistic » à deux profils : immatriculation + un supplément modéré (environ 55 à 75 %). | **80 %** |
| **3. Realistic** | Inspirée des **prix de notre première Realistic**, mais fortement rééquilibrée pour l'économie de GTA VI. Plus chère que Vanilla+ sans reprendre les montants excessifs de plusieurs millions. | **80 %** |

**Attention aux noms :** l'ancien profil `Realistic` de la version **v1.1** s'appelle désormais **`VanillaPlus`**, avec **exactement les mêmes tarifs**. Notre première version Realistic (95 000 $ pour une Banshee, 3 000 000 $ pour une Thrax) sert uniquement de **référence de valeur relative** pour calculer la **nouvelle Realistic**. Ce sont **trois éditions séparées**, installées **une par une**, sans menu supplémentaire dans le téléphone.

### Comparaison des prix

| Véhicule | Vanilla | Vanilla+ | Realistic |
|---|---:|---:|---:|
| '92 Grouse | 1 400 $ | 2 500 $ | **4 250 $** |
| Montagne XL | 3 400 $ | 5 500 $ | **14 500 $** |
| Dominator | 9 900 $ | 16 000 $ | **27 500 $** |
| Baller | 10 000 $ | 16 000 $ | **26 000 $** |
| Banshee | 24 500 $ | 40 000 $ | **71 000 $** |
| Cavalcade XL | 28 250 $ | 45 000 $ | **80 000 $** |
| Gauntlet Hellfire | 28 400 $ | 45 000 $ | **76 000 $** |
| Comet S2 | 31 250 $ | 50 000 $ | **92 000 $** |
| Itali RSX | 40 650 $ | 70 000 $ | **170 000 $** |
| Emerus | 59 900 $ | 105 000 $ | **285 000 $** |
| Furia | 66 250 $ | 115 000 $ | **210 000 $** |
| Zorrusso | 87 400 $ | 150 000 $ | **410 000 $** |
| Thrax | 100 000 $ | 175 000 $ | **540 000 $** |

Les montants des trois éditions sont enregistrés **individuellement pour les 155 véhicules**, dans [data/vehicle_prices.csv](data/vehicle_prices.csv).

### Comment la nouvelle Realistic est-elle calculée ?

Pour garder l'identité de notre **ancienne Realistic** tout en respectant mieux les moyens financiers du jeu, nous comprimons son échelle avec une moyenne géométrique :

`Realistic = Vanilla+ + 0,5 × √(ancienne Realistic × Vanilla+)`, **arrondie au palier supérieur**.

Paliers : 250 $ (moins de 10 000 $), 500 $ (moins de 50 000 $), 1 000 $ (moins de 150 000 $), 5 000 $ (moins de 400 000 $) et 10 000 $ au-delà. Les 155 calculs sont contrôlés par les tests automatiques.

Cela produit par exemple une Thrax à **540 000 $** au lieu des **3 000 000 $** de notre toute première version, sans la rendre aussi accessible que dans Vanilla+. Il s'agit **d'un équilibrage de gameplay**, pas d'une estimation officielle de prix de concessionnaire.

### D'où viennent les tarifs Vanilla ?

Les frais d'immatriculation proviennent principalement du jeu de données communautaire **[Leonida Bay — GTA VI vehicles reference table](https://leonidabay.com/en/open-data)**, contrôlé le 8 décembre 2026 et publié sous **CC BY 4.0** ([source CSV](https://leonidabay.com/datos/vehiculos.csv)). Des renseignements supplémentaires sont tirés de sources liées individuellement dans notre CSV (GTABase, Dexerto, Viced.gg).

Chaque voiture contient un **SourceStatus**, un **SourceURL** et, si nécessaire, une **Note** : **146 tarifs communautaires recensés**, **6 valeurs supplémentaires rapportées**, **2 exceptions non immatriculables** et **1 estimation provisoire**. Le **Golfer '32** et le **Patriot '92** ne sont normalement pas immatriculables dans le jeu original ; pour le **Bison '95**, nous utilisons provisoirement la valeur d'un modèle comparable. Ces **trois prix ne sont donc pas des tarifs Vanilla vérifiés**.

**Vanilla ≠ prix d'achat officiel :** dans GTA VI, il s'agit normalement des **frais pour légaliser une voiture volée**, pas du prix de vente d'un concessionnaire. Les trois profils Palmshift proposent quant à eux un achat direct avec livraison.

## Fonctionnalités

- **Correctif DualSense** de l'app Palmshift RT, confirmé fonctionnel sur une installation utilisateur.
- Recherche des emplacements VODKA et VODKA RDNA connus et **saisie manuelle du dossier**.
- **80 % de revente dans chaque édition**, calculés sur la **plus petite valeur entre le prix réellement payé et le prix catalogue actuel** (prévention des profits liés aux changements d'édition).
- Conservation des **anciens prix d'achat enregistrés** : les tarifs de nos anciennes éditions Original, Realistic et Balanced sont maintenus dans [data/legacy_prices.csv](data/legacy_prices.csv) uniquement pour la **compatibilité du garage**.
- Sauvegarde horodatée du script avant remplacement, désinstallation réversible, **aucune modification automatique des données du garage** lors de l'installation.
- Installateurs open source **sans téléchargement d'exécutable, télémétrie ni code obfusqué**.

## Installation des trois éditions

**Prérequis :** Windows PowerShell **5.1 ou 7**, **Palmshift 0.1.1 original** avec ses images et ses dépendances officielles, jeu/launcher compatible.

**Avant toute manipulation :** ferme le jeu et le launcher ; sauvegarde ta partie et le dossier `scripts/.data`. Les achats modifient l'argent du jeu, donc teste de préférence sur une sauvegarde séparée.

Télécharge **Code → Download ZIP** sur GitHub puis décompresse le **dossier complet**. Ouvre PowerShell **à la racine du dossier extrait**. Lance une seule des commandes suivantes :

**Vanilla :**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Vanilla.ps1"
```

**Vanilla+ :**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\2_VanillaPlus.ps1"
```

**Realistic :**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\3_Realistic.ps1"
```

Chaque script accepte aussi **`-InstallDir`** (pour sélectionner le dossier du jeu) et **`-CheckOnly`** (vérification sans modification). Exemple :

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\3_Realistic.ps1" -InstallDir "D:\Jeux\Vodka RDNA" -CheckOnly
```

Si le test affiche `VALIDATED (read-only)`, tu peux retirer `-CheckOnly` et suivre la confirmation. `ExecutionPolicy Bypass` ne s'applique qu'au processus lancé : lis le script avant de l'exécuter.

**Pour changer de profil**, ferme le jeu, lance le script de l'autre édition, puis contrôle les prix. Ne change jamais pendant une transaction ou un paiement en attente.

## Désinstaller notre correctif (pas Palmshift original)

[`Uninstall-Economy.ps1`](Uninstall-Economy.ps1) restaure la **plus ancienne sauvegarde valide datant d'avant nos modifications**. Il garde Palmshift original, ses images, les autres mods et les fichiers de jeu. Il sauvegarde également le script actif et les données de garage lorsqu'elles existent.

**Vérifier sans modifier :**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1" -CheckOnly
```

**Restaurer après avoir fermé le jeu et sauvegardé la partie :**
```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1"
```

**Attention :** des voitures achetées aux prix de nos éditions peuvent ne plus être reconnues par Palmshift d'origine après restauration. Garde des sauvegardes de la partie et de `scripts/.data`. Le script ne désinstalle pas le **Palmshift original**.

## Bêta, contributions et crédits

**Validé en jeu :** installation d'une ancienne édition Realistic, affichage du catalogue, navigation DualSense. **Validé automatiquement :** génération des prix, installation, changement d'édition, contrôle PowerShell et restauration sur une copie de Palmshift 0.1.1. **Non encore validé par un test réel complet :** achats, livraisons, transactions bancaires, revente, migration du garage avec les nouveaux tarifs.

Tu peux signaler les erreurs via les *Issues* du dépôt, avec l'identifiant de la voiture et le prix observé, **sans diffuser de sauvegarde personnelle**.

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Palmshift original par **Marco Morra** ([dépôt officiel](https://github.com/Piixell/Palmshift)). Modifications : projet communautaire Economy Editions. Code sous **GPL-3.0-or-later**, avec [LICENSE](LICENSE), [LICENSE-MIT](LICENSE-MIT), [NOTICE](NOTICE) et [NOTICE.md](NOTICE.md) d'origine conservés. Aucune image, texture, donnée de jeu ou exécutable original redistribué.

Attribution données : **Leonida Bay (2026), GTA VI vehicles: reference table**, **CC BY 4.0**, source liée ci-dessus. Ce projet n'est affilié ni à Rockstar Games, ni à Take-Two Interactive, ni aux auteurs originaux.
