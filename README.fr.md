# Support de servo d'aile à imprimer en 3D pour planeurs et avions RC

[English](README.md) | **Français** | [Deutsch](README.de.md)

**wing-servo-frame** est un support de servo d'aile (cadre, platine ou berceau de servo) libre (GPL v3) et entièrement
paramétrique, pour planeurs RC et avions de modélisme. Il maintient les servos d'aile extra-plats **KST, MKS, BlueBird,
KingMax, GDW, Emax et TowerPro**, avec en option un **roulement à billes** qui soutient l'axe du bras de servo.

- **Imprimer tout de suite** : [téléchargez les fichiers STL de votre servo](#base-de-servos), rien à installer
- **Personnaliser** : source [OpenSCAD](#utilisation) ou [macro FreeCAD](FreeCad/README.md) (en anglais)
- **Servo absent ?** Le cadre est calculé à partir de 13 cotes : [ajoutez le vôtre](#comment-ajouter-un-servo-)

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/real/kingmax-cls0911w/pix03.jpg" width="300" alt="Support de servo d'aile imprimé en 3D avec roulement, servo KingMax CLS0911W" align="center" />

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p01-assembly.jpg" width="300" alt="Pièces du support de servo d'aile avant assemblage" align="center" /><img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p06-assembly.jpg" width="300" alt="Support de servo d'aile assemblé, avec roulement sur l'axe du bras" align="center" />

Vidéos : [KST X08N](assembly/video_x08n.mp4), [BlueBird BMS-125WV](assembly/video.mp4) - [Tous les aperçus animés](GIFSHOW.md)

### Sommaire

[Caractéristiques](#caractéristiques) - [Fichiers STL](#fichiers-stl) - [Utilisation](#utilisation) -
[Roulement et vis](#roulement-et-vis) - [Impression](#impression) - [FAQ](#faq) - [Base de servos](#base-de-servos)

### Caractéristiques

- tous les types d'oreilles : sans oreille, 2 horizontales, 2 verticales ou 3 verticales
- dimensions du servo paramétriques
- dimensions du roulement paramétriques (par exemple : MR83ZZ -> MR95ZZ ...)
- avec ou sans roulement externe, à gauche, à droite ou des deux côtés
- pour les oreilles horizontales : encoche, vis ou les deux
- nombreuses options (épaisseur, jeu du bras, arrondi du cadre, version allégée, ...)
- aucune surépaisseur par rapport au servo
- boîtier en option (idéal pour les ailes à noyau mousse)

### Fichiers STL

Des STL prêts à imprimer sont disponibles dans les [releases](https://github.com/guillaumef/wing-servo-frame/releases), un zip par servo (liens directs dans la
[base de servos](#base-de-servos)), en plusieurs configurations :
- cadre ajouré (hollow) ou plein (solid)
- roulement : sans, à gauche, à droite, des deux côtés

Le fichier de configuration est fourni avec chaque STL.
Le roulement est choisi pour le cas idéal de chaque servo : la vis sert d'axe dans le roulement.

- `make release` les génère localement dans `dist/` (demande OpenSCAD et zip, gourmand en calcul)
- pousser un tag `vX.Y.Z` les génère avec GitHub Actions dans une release brouillon

### Utilisation

Il vous faut OpenSCAD et un éditeur de texte.

```
git clone https://github.com/guillaumef/wing-servo-frame.git
```

- Ouvrez servo-frame.scad dans OpenSCAD
- Modifiez configuration.scad selon vos besoins (l'aperçu d'OpenSCAD peut être trompeur sur un modèle complexe : utilisez F6 pour le rendu final si nécessaire)
- Générez le STL
- Imprimez...

### Dossiers et fichiers

- servo-frame.scad : code OpenSCAD, base de servos et documentation intégrée
- configuration.scad : configuration et constantes, avec documentation intégrée
- Makefile : génère les STL de tous les servos connus
- stls : configurations et aperçus de chaque servo de la base (les STL sont dans les [releases](https://github.com/guillaumef/wing-servo-frame/releases))
- FreeCad : version macro FreeCAD, par [ZINKTiti](https://github.com/ZINKTiti), avec prise en charge des inserts Ruthex ([documentation](FreeCad/README.md))
- assembly : photos et vidéos de l'assemblage

### Roulement et vis

Ajouter un roulement et un guidage de l'axe est très simple.
Roulements et vis sont faciles à trouver, réutilisables et bien plus économiques que les produits du commerce et
leurs vis de bras propriétaires.

J'assemble au moins un avion par an : j'ai donc fait un stock de roulements de divers diamètres et de vis pour
quelques euros.

##### Vis

La vis du bras est remplacée par une plus longue.

Presque toutes les vis de bras de servo sont en M2, M2.5 ou M3.
Les exceptions sont les KST série X, les KingMax série CLS, ... en M2.3 (difficile à trouver).
Il suffit de passer en M2.5 avec un jeu de tarauds (environ 5 $). Vous obtenez un M2.5 solide sur 3,5 mm de profondeur.
Avec des vis M2, M2.5 ou M3 d'au moins 15 mm de long, vous êtes prêt pour n'importe quel servo.

##### Roulement

Le fichier scad génère le jeu demandé pour le bras de servo (l'espace entre le bras et le cadre).
Il génère aussi l'axe du roulement, sauf dans deux cas particuliers :
- si le diamètre de la vis est égal au diamètre intérieur du roulement : la vis sert directement d'axe
- si le diamètre de la tête de vis est égal au diamètre intérieur du roulement : la tête de vis sert directement d'axe

Prix des roulements : 2 $ les 10, 8 $ les 50... (aliexpress).

Le cadre accepte des roulements de 8 mm même pour les servos de 8 mm.

Pour couvrir tous les servos, au choix :
- pour un axe entièrement en acier, prenez des roulements de 2 mm, 2,5 mm et 3 mm de diamètre intérieur, par exemple :
  - MR52ZZ (2x5x2.5 mm)
  - 682XZZ (2.5x6x2.6 mm)
  - MR63ZZ (3x6x2.5 mm)
- pour un axe imprimé, prenez des roulements de 5 mm de diamètre intérieur, par exemple :
  - MR85ZZ (5x8x2.5 mm)

### Messages d'OpenSCAD

Le fichier scad vous renseigne sur la vis et le roulement.
Par exemple, avec un axe de roulement imprimé et une vis M3 :
```
ECHO: "******************"
ECHO: "Bearing shaft/arm screw:"
ECHO: "**** the shaft inserted in the bearing is printed"
ECHO: "**** screw length (threaded part) should be approximately between 15.5 and 18.3 mm"
ECHO: "**** >> Tuning the length is possible with the 'frame_arm_clearance' parameter"
ECHO: "**** screw thread metric is M3"
ECHO: "******************"
```
Ou, quand la vis M3 sert elle-même d'axe :
```
ECHO: "******************"
ECHO: "Bearing shaft/arm screw:"
ECHO: "**** 'arm_screw_dia' matches bearing internal diameter:"
ECHO: "**** >> the screw is the bearing shaft"
ECHO: "**** screw length (threaded part) should be approximately between 14.5 and 17.3 mm"
ECHO: "**** >> Tuning the length is possible with the 'frame_arm_clearance' parameter"
ECHO: "**** screw thread metric is M3"
ECHO: "******************"
```

La longueur de vis conseillée (partie filetée) se règle avec le paramètre `frame_arm_clearance`.

### Impression

Remplissage à 100 %, en ABS ou Nylon. Une faible hauteur de couche est préférable.
Sur une Ultimaker 2, environ un cadre par heure en bonne qualité (couche de 0,1 mm).

### Conseils de montage

- sur carbone ou fibre de verre, poncez les surfaces au papier de verre à gros grain et nettoyez à l'acétone (JAMAIS sur l'ABS)
- utilisez du frein-filet sur la vis du bras
- dans une aile, ajoutez une bande (fibre de verre ou carbone, 1 à 2 mm) entre l'extrados et le servo ou son cadre.
D'après les instructions de l'Aeroic Schwing : le servo est ainsi tenu rigidement. Les servos qui se décollent le font
à cause de la souplesse des peaux ; ici, la surface de collage est grande et rien ne fléchit. Un collage faible, sur un
servo non préparé, suffit largement. Le servo est tenu par l'extrados et l'intrados, et sa tête par le logement du
roulement, lui-même collé aux deux peaux. Pour le démonter, coupez la bande, dévissez l'axe et faites pivoter le servo :
il sort proprement. Le plus souvent, seul le bras est à remplacer : dévissez l'axe et laissez le servo en place.

### FAQ

##### Quels servos sont pris en charge ?

Voir la [base de servos](#base-de-servos) : servos d'aile de 7 mm à 15 mm d'épaisseur KST, MKS, BlueBird, KingMax et GDW,
plus quelques servos Emax et TowerPro.

##### Pourquoi ajouter un roulement à un servo d'aile ?

Le roulement tient l'extrémité libre de l'axe du bras. Les efforts passent dans le cadre au lieu des pignons
et du boîtier du servo, ce qui réduit le jeu et la flexion dans la commande.

##### Le cadre augmente-t-il l'épaisseur du servo ?

Non, il n'ajoute aucune épaisseur. Un servo de 8 mm reste à 8 mm, même avec un roulement de 8 mm.

##### Faut-il OpenSCAD ou FreeCAD ?

Non, les STL des [releases](https://github.com/guillaumef/wing-servo-frame/releases) sont prêts à imprimer.
L'un des deux n'est utile que pour changer les cotes ou les options.

##### Quelle matière utiliser ?

ABS ou Nylon, avec 100 % de remplissage et une faible hauteur de couche, voir [Impression](#impression).

##### Comment ajouter un servo ?

Ajoutez une ligne avec ses cotes dans `servo-frame.scad` (le format est documenté dans le fichier), lancez
`make syncdoc stlconfs` et ouvrez une pull request. Vous pouvez aussi donner simplement les cotes ou le plan du fabricant
dans une [issue GitHub](https://github.com/guillaumef/wing-servo-frame/issues).

### Base de servos

Certaines entrées viennent des plans des fabricants et n'ont pas été testées sur un vrai servo :
vérifiez les cotes au pied à coulisse avant d'imprimer. Vos retours sont les bienvenus.

- toutes les cotes sont en mm, une ligne par modèle ; les modèles au boîtier identique partagent les mêmes fichiers STL
- la hauteur va du bas du servo (moteur compris) à la base du pignon de sortie
- la vis du bras et le roulement sont ceux utilisés pour les STL, voir [Roulement et vis](#roulement-et-vis) pour les servos en M2.3
- si le câble sort sous le servo, il peut être nécessaire de faire une encoche dans le cadre

Liste des servos :

| Marque | Modèles |
|---|---:|
| [MKS](#supports-de-servo-mks) | 15 |
| [BlueBird](#supports-de-servo-bluebird) | 32 |
| [KST](#supports-de-servo-kst) | 30 |
| [Emax](#supports-de-servo-emax) | 2 |
| [TowerPro](#supports-de-servo-towerpro) | 1 |
| [KingMax](#supports-de-servo-kingmax) | 17 |
| [GDW](#supports-de-servo-gdw) | 5 |

#### Supports de servo MKS

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [MKS-HV70.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS65K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | aucune | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | aucune | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HV6130.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625mini.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

#### Supports de servo BlueBird

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | aucune | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | aucune | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | aucune | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A54H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-M15V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-207WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

#### Supports de servo KST

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KST-X06-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KST-X06H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | aucune | M2 | MR52ZZ (2x5x2.5) | [KST-X06N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KST-X08-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | aucune | M2 | MR52ZZ (2x5x2.5) | [KST-X08N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KST-X08-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KST-HS08B-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KST-HS08A-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | aucune | M2 | MR52ZZ (2x5x2.5) | [KST-A08N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KST-A08.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KST-A08H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X08-Pro.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X12-508-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KST-A12-610.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 verticales | M3 | MR63ZZ (3x6x2.5) | [KST-X15-1809A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

#### Supports de servo Emax

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [Emax-ES3352.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [Emax-ES08MDII.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

#### Supports de servo TowerPro

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [TowerPro-MG90D-15g.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

#### Supports de servo KingMax

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KingMax-C507.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0408W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0506W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0612W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontales | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

#### Supports de servo GDW

| Modèle | Épaisseur | Largeur | Hauteur | Hauteur du pignon | Oreilles | Vis du bras | Roulement | Fichiers STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 verticales | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontales | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 verticales | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS1901C.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
