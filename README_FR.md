# PalmShift RT — Economy Editions (mod non officiel)

**Statut : v1.0.0-beta.1 — tests communautaires.** Ce dépôt publie le code source d'un **correctif pour [Palmshift 0.1.1](https://github.com/Piixell/Palmshift/releases/tag/v0.1.1)**. Ce n'est pas un mod autonome : il faut déjà installer Palmshift et ses dépendances officielles.

[🇬🇧 Read in English](README.md) · [Tableau complet des prix](data/vehicle_prices.csv) · [Code de l'installateur](Install-PalmShift.ps1) · [Projet original](https://github.com/Piixell/Palmshift)

## Les trois éditions

| Édition | Prix | Revente |
|---|---|---:|
| **Original Fixed** | Prix du mod original, avec correction des commandes | **100 %** |
| **Realistic** | Prix individuels inspirés du marché américain | **75 %** |
| **Balanced** | Prix adaptés à la progression dans le jeu | **85 %** |

Le catalogue contient **155 véhicules**. Les trois éditions conservent le correctif de navigation **DualSense**, déjà testé avec succès dans une installation réelle.

L'installateur cherche les configurations connues de **VODKA** et **VODKA RDNA**, puis propose une sélection. Tu peux aussi **indiquer le dossier manuellement**. Une seule édition est active à la fois, sans modification de l'interface du téléphone.

À la revente, la base du calcul correspond au **minimum entre le prix réellement payé et le prix catalogue actuel**, suivi de la décote de l'édition. Cela évite de gagner de l'argent uniquement en changeant d'édition. Le fichier du garage n'est pas modifié par l'installateur.

## Prérequis

Windows avec **PowerShell 5.1 ou 7**, Palmshift **0.1.1 déjà installé** et ses ressources originales, plus les dépendances GTA VI/LARP/VISE requises par le projet officiel. Compatibilité avec les autres versions, forks et launchers **non garantie**.

**Important : sauvegarder la partie et le dossier `scripts/.data` avant tout test d'achat ou de revente.** Les achats utilisent les fonds bancaires du jeu. Fermer le jeu et le launcher avant chaque installation.

## Installation

Télécharge le projet via **Code → Download ZIP** sur GitHub puis extrais **tout le dossier**. Ouvre PowerShell dans le dossier extrait. Exécute une seule des commandes suivantes :

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\1_Original.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\2_Realistic.ps1
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\3_Balanced.ps1
```

L'option `ExecutionPolicy Bypass` ne s'applique **qu'au processus PowerShell lancé** ; lis le code avant de l'exécuter. L'installateur propose les installations détectées ou permet de saisir le dossier du jeu, `bin` ou `scripts`.

Pour spécifier directement un dossier :

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\editions\2_Realistic.ps1 -InstallDir "D:\Mon dossier\Larp\bin"
```

Pour vérifier la compatibilité **sans modifier de fichier**, ajoute `-CheckOnly` à la commande choisie. Le script central `Install-PalmShift.ps1` peut aussi être lancé avec `-Edition Original`, `Realistic` ou `Balanced`.

Ne change jamais d'édition pendant une transaction bancaire. Ferme le jeu, installe l'édition voulue, puis vérifie la navigation du téléphone, l'achat, la livraison et la revente.

## Désinstaller nos éditions (conserver Palmshift original)

Un script de désinstallation dédié est maintenant disponible : [`Uninstall-Economy.ps1`](Uninstall-Economy.ps1). Il supprime uniquement **nos modifications Economy Editions** en restaurant la **plus ancienne sauvegarde valide datant d'avant l'installation de nos éditions**. Il **ne désinstalle pas Palmshift original**, ne supprime pas les images et ne modifie ni les sauvegardes du jeu ni les données du garage.

**Ferme le jeu et le launcher**, puis sauvegarde ta partie et `scripts/.data`. Si tu as acheté des véhicules aux nouveaux tarifs, le script original de Palmshift peut ne plus reconnaître ces achats après la restauration.

Depuis le dossier GitHub décompressé, commence par une **vérification sans modification** :

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Uninstall-Economy.ps1 -CheckOnly
```

Si une sauvegarde valide est trouvée, lance la restauration :

```powershell
Clear-Host
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Uninstall-Economy.ps1
```

La recherche est automatique pour les installations connues ; l'argument `-InstallDir "D:\Mon dossier\Larp\bin"` permet de choisir le dossier manuellement. Le script demande confirmation, conserve les sauvegardes précédentes et sauvegarde **le script actif ainsi que `scripts/.data/palmshift_rt.json`** (si présent) avant restauration. **Sans sauvegarde d'origine vérifiée, il ne modifie aucun fichier.** L'option `-Yes` est réservée à l'automatisation et aux tests.

En dépannage manuel, restaure la **première sauvegarde effectuée avant notre mod**, dans la série `palmshift_rt.luau.economy_YYYYMMDD_HHMMSS_mmm.bak`, et non simplement la dernière version, après sauvegarde du script courant et de tes données.

Pour **supprimer complètement Palmshift officiel**, utilise la procédure de désinstallation du projet original : notre script ne supprime volontairement pas le mod principal.

## Exemples de prix

| Véhicule | Original | Realistic | Balanced |
|---|---:|---:|---:|
| Banshee | 24 000 $ | 95 000 $ | 55 000 $ |
| Comet S2 | 44 000 $ | 135 000 $ | 80 000 $ |
| Itali RSX | 58 000 $ | 550 000 $ | 220 000 $ |
| Emerus | 72 000 $ | 1 200 000 $ | 480 000 $ |
| Zorrusso | 68 500 $ | 1 800 000 $ | 650 000 $ |

Les prix sont des **estimations pour le gameplay**, et non des cotations automobiles vérifiées individuellement. Les 155 lignes sont consultables dans [data/vehicle_prices.csv](data/vehicle_prices.csv).

## Tests et limitations

**Test réel :** un joueur a installé l'édition **Realistic** sous Windows, confirmé l'affichage des 155 véhicules, les prix de six véhicules et la navigation DualSense. **Test automatique Windows :** les trois installations successives, les changements d'édition et la restauration du script original à l'octet près réussissent sur une copie isolée de Palmshift 0.1.1.

**Reste en bêta :** les achats, les fonds bancaires, les livraisons, la revente et les migrations du garage n'ont pas encore été validés en jeu. Certaines installations personnalisées pourront être refusées par les contrôles de compatibilité. Pour signaler un problème, ouvre une *Issue* en précisant l'édition et les versions utilisées, sans publier de sauvegarde personnelle ni d'identifiants.

## Crédits et licences

**Based on vise-trailer by bagelshootingvertigo (https://github.com/bagelshootingvertigo/vise-trailer)**

Palmshift original : **Marco Morra** ([projet officiel](https://github.com/Piixell/Palmshift)). Modifications non officielles : correctif de la manette DualSense, économies, conservation des prix d'achat et installateur.

Licence **GPL-3.0-or-later**, avec obligations d'attribution dans [NOTICE](NOTICE). Composants originaux sous [licence MIT](LICENSE-MIT). Les fichiers [NOTICE](NOTICE) et [NOTICE.md](NOTICE.md) du projet officiel sont reproduits **sans modification**. Nous ne redistribuons ni les photos, ni les textures, ni les fichiers du jeu ou des exécutables.

Projet indépendant, non affilié à Rockstar Games, Take-Two Interactive, VISE ou aux développeurs de Palmshift.
