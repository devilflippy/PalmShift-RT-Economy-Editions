# PalmShift RT — Éditions Realistic et Vanilla (mod non officiel)

**Statut : v1.1.0-beta.1 — code source public, tests économiques en jeu à terminer.** Ce dépôt propose un **correctif open source pour [Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. Le mod Palmshift original, ses images et ses dépendances doivent déjà être installés.

[🇬🇧 English](README.md) · [Prix des 155 véhicules](data/vehicle_prices.csv) · [Installateur open source](Install-PalmShift.ps1) · [Projet officiel](https://github.com/Piixell/Palmshift)

## Seulement DEUX éditions — toutes deux avec revente à 80 %

| Édition | Prix d'achat | Revente |
|---|---|---:|
| **Realistic** | Coût d'immatriculation dans GTA VI **augmenté modérément**, pour acheter et se faire livrer la voiture sans la voler | **80 %** |
| **Vanilla** | **Coût d'immatriculation communiqué pour GTA VI**, avec exceptions explicitement indiquées quand aucun tarif fiable n'existe | **80 %** |

**Précision :** « Vanilla » signifie ici **le tarif d'immatriculation du jeu d'origine**, pas les anciens prix proposés par l'auteur de Palmshift. Dans GTA VI, il ne s'agit pas d'un tarif d'achat chez un concessionnaire. Les **80 % de revente** sont un choix de notre mod : ce n'est **pas** le montant payé par les revendeurs du jeu original pour une voiture volée.

### Exemples (dollars du jeu)

| Véhicule | Vanilla | Realistic |
|---|---:|---:|
| '92 Grouse | 1 400 $ | 2 500 $ |
| Montagne XL | 3 400 $ | 5 500 $ |
| Dominator | 9 900 $ | 16 000 $ |
| Baller | 10 000 $ | 16 000 $ |
| Banshee | 24 500 $ | 40 000 $ |
| Cavalcade XL | 28 250 $ | 45 000 $ |
| Gauntlet Hellfire | 28 400 $ | 45 000 $ |
| Comet S2 | 31 250 $ | 50 000 $ |
| Itali RSX | 40 650 $ | 70 000 $ |
| Emerus | 59 900 $ | 105 000 $ |
| Furia | 66 250 $ | 115 000 $ |
| Zorrusso | 87 400 $ | 150 000 $ |
| Thrax | 100 000 $ | 175 000 $ |

Dans l'édition **Realistic**, une majoration d'environ **55 à 75 %**, selon la catégorie, rémunère la commodité de l'achat et de la livraison. Les tarifs sont arrondis, avec des ajustements individuels pour certains modèles. Les **155 valeurs** sont consultables et modifiables dans [data/vehicle_prices.csv](data/vehicle_prices.csv).

## Origine des données et limites

Ces tarifs viennent de **sources communautaires**, pas d'une liste officielle de prix publiée par Rockstar. La source principale est **[Leonida Bay, jeu de données GTA VI, vérifié le 8 décembre 2026](https://leonidabay.com/en/open-data)**, diffusé sous **licence CC BY 4.0**, dont l'attribution figure ici ([CSV d'origine](https://leonidabay.com/datos/vehiculos.csv)). Pour certains véhicules, les données sont complétées par GTABase, Dexerto et Viced.gg, avec un lien par ligne.

Le tableau affiche pour chaque voiture **SourceStatus, SourceURL et Note**. Bilan : **146 tarifs communautaires recensés**, **6 tarifs supplémentaires rapportés**, **2 exceptions** et **1 estimation provisoire**. Il serait donc inexact de présenter toutes les valeurs comme 155 prix officiellement vérifiés.

**Trois exceptions à connaître :** le **Golfer '32** et le **Patriot '92** ne peuvent normalement **pas être immatriculés** dans GTA VI ; des valeurs de référence communautaires ont été retenues pour les conserver dans le catalogue Palmshift. Le **Bison '95** (identifiant `bison4`) n'a pas de tarif fiable trouvé : sa valeur est **provisoirement déduite d'un autre Bison**. Ces trois montants ne sont **pas des tarifs d'immatriculation Vanilla vérifiés**. Les corrections accompagnées d'un relevé en jeu et de l'identifiant du modèle sont les bienvenues.

## Fonctionnalités

- Deux éditions distinctes sélectionnées à l'installation, **pas de nouveau menu dans le téléphone**.
- Correctif DualSense pour Palmshift RT, validé précédemment sur une installation utilisateur.
- Détection des dossiers VODKA / VODKA RDNA connus, ou **saisie manuelle du chemin**.
- **Revente à 80 % dans les deux éditions**, calculée sur la **plus petite valeur entre prix payé historiquement et prix catalogue actuel**. Changer d'édition ne permet donc pas de revendre plus cher que la base réellement payée.
- Compatibilité prévue avec les garages ayant enregistré des achats dans les anciennes éditions **Original / Realistic / Balanced** : leurs prix historiques sont conservés dans [data/legacy_prices.csv](data/legacy_prices.csv), **mais ces éditions ne sont plus installables**.
- Sauvegarde horodatée à chaque modification, désinstallateur de nos changements, aucune modification directe du garage pendant l'installation, aucun téléchargement caché ni télémétrie.

**Prérequis :** Windows PowerShell **5.1 ou 7**, **Palmshift 0.1.1 officiel déjà installé**, dépendances officielles et un environnement de jeu compatible. Les autres versions ou forks ne sont pas encore pris en charge.

## Installation et changement d'édition

**Sauvegarde ta partie et le dossier `scripts/.data` avant tout test d'achat.** Les transactions utilisent l'argent du jeu. Ferme GTA VI et le launcher avant d'installer.

Sur GitHub, clique **Code → Download ZIP**, puis décompresse **tout le dossier**. Dans PowerShell ouvert à la racine du dossier, exécute **une seule édition** :

**Realistic :**

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Realistic.ps1"
```

**Vanilla :**

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\2_Vanilla.ps1"
```

L'installateur liste les installations détectées, ou demande un chemin manuel. Pour cibler un dossier explicitement et **vérifier sans rien modifier** :

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\editions\1_Realistic.ps1" -InstallDir "D:\Mon dossier\Larp\bin" -CheckOnly
```

Retire `-CheckOnly` pour installer après vérification. `ExecutionPolicy Bypass` n'affecte que le processus lancé ; tu peux **lire tout le code** avant exécution.

Pour changer d'édition : **ferme le jeu**, exécute l'autre script et vérifie ton garage avant d'acheter. Ne change **jamais** d'édition pendant une transaction ou une opération bancaire en attente.

## Désinstaller nos éditions sans supprimer Palmshift

Le script [`Uninstall-Economy.ps1`](Uninstall-Economy.ps1) restaure la première sauvegarde valide datant d'avant nos modifications ; il conserve Palmshift officiel, les autres mods et les fichiers du jeu. Il sauvegarde également le script actif et les données de garage lorsqu'elles existent.

**Vérification en lecture seule :**

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1" -CheckOnly
```

**Restauration :** après fermeture du jeu et copie de sauvegarde de la partie :

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Uninstall-Economy.ps1"
```

**Attention :** un véhicule acheté avec de nouveaux prix peut ne pas être reconnu par le script original non modifié. Conserve une sauvegarde de ta partie et de `scripts/.data`. La désinstallation du Palmshift **original** est une opération distincte, non réalisée ici.

## Bêta, contributions et crédits

L'ancienne version à trois éditions a été validée par un joueur pour **l'affichage du catalogue et les commandes DualSense**. **Les nouveaux tarifs des deux éditions, les achats, les livraisons, la revente, les changements de profil sur une sauvegarde et le retour arrière en jeu restent à tester**. Les tests automatiques Windows utilisent une copie isolée de Palmshift 0.1.1, pas une partie GTA VI réelle. Pour signaler un prix erroné, ouvre une *Issue* en indiquant le modèle et une preuve WAiNK (sans diffuser ta sauvegarde).

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Palmshift original : **Marco Morra** ([projet officiel](https://github.com/Piixell/Palmshift)). Modifications : projet communautaire Economy Editions. Licence du code : **GPL-3.0-or-later**, avec [NOTICE](NOTICE), [NOTICE.md](NOTICE.md), [LICENSE](LICENSE) et [LICENSE-MIT](LICENSE-MIT) conservés. Nous ne redistribuons ni images, ni textures, ni exécutables, ni fichiers du jeu original.

Jeu de données de référence : **Leonida Bay (2026), GTA VI vehicles: reference table**, CC BY 4.0, vérifié le 8 décembre 2026, liens ci-dessus.

Projet non affilié à Rockstar Games, Take-Two Interactive, VISE ou l'auteur original.
