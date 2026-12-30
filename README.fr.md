# Support de servo d'aile à imprimer en 3D pour planeurs et avions RC

[English](README.md) · **Français** · [Deutsch](README.de.md)

[![Release](https://img.shields.io/github/v/release/guillaumef/wing-servo-frame)](https://github.com/guillaumef/wing-servo-frame/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/guillaumef/wing-servo-frame/total)](https://github.com/guillaumef/wing-servo-frame/releases)
[![License](https://img.shields.io/github/license/guillaumef/wing-servo-frame)](LICENSE)

<p align="center">
  <img src="assembly/p06-assembly.jpg" width="49%" alt="Support de servo d'aile avec roulement, servo BlueBird BMS-125WV" />
  <img src="real/bms-125wv/pix02.jpg" width="49%" alt="Support de servo d'aile ajouré imprimé en 3D, bras de servo en aluminium rouge" />
</p>

**wing-servo-frame** est un support de servo d'aile (cadre, platine ou berceau de servo) libre (GPL v3) et entièrement
paramétrique, pour planeurs RC et avions de modélisme. Il maintient les servos d'aile extra-plats **KST, MKS, BlueBird,
KingMax, GDW, Emax et TowerPro**, avec en option un **roulement à billes** qui soutient l'axe du bras de servo.

## Démarrage rapide

| 1. Télécharger | 2. Imprimer | 3. Assembler |
|---|---|---|
| Trouvez votre servo dans la [base de servos](#base-de-servos) et prenez son zip. Rien à installer. | ABS ou Nylon, remplissage à 100 %. Environ une heure. Voir [Impression](#impression). | Un roulement, une vis plus longue, quelques petites vis. Voir [Assemblage](#assemblage). |

[Pourquoi un roulement ?](#pourquoi-un-roulement-) · [Servos pris en charge](#servos-pris-en-charge) · [Quel STL choisir ?](#quel-stl-choisir-) · [Roulement et vis](#roulement-et-vis) · [Impression](#impression) · [Assemblage](#assemblage) · [Personnaliser](#personnaliser) · [Ajouter un servo](#ajouter-un-servo) · [Montage dans l'aile](#montage-dans-laile) · [FAQ](#faq) · [Base de servos](#base-de-servos)

## Pourquoi un roulement ?

Sans soutien (**A**), le pignon de sortie du servo porte seul le bras : chaque effort de la tringlerie le fait fléchir.
Avec le cadre (**B**), un roulement tient l'autre bout de l'axe. Les efforts passent dans le cadre au lieu des pignons et
du boîtier du servo, ce qui réduit le jeu et la flexion.

<img src="docs/bearing.svg" width="100%" alt="Bras de servo sans et avec le soutien du roulement à billes" />

**1** Servo · **2** Bras de servo · **3** Vis de bras plus longue · **4** Axe de roulement imprimé · **5** Roulement à billes · **6** Cadre imprimé · **7** Effort de la tringlerie

- **aucune surépaisseur** : un servo de 8 mm reste à 8 mm, même avec un roulement de 8 mm
- roulement à gauche, à droite, des deux côtés, ou sans roulement
- cadre plein ou ajouré (plus léger), avec un caisson en option (idéal pour les ailes à noyau mousse)

## Servos pris en charge

Choisissez une marque pour aller à ses servos et aux liens de téléchargement.

<!-- summary:start (make syncdoc) -->
| Marque | Modèles | Épaisseur |
|---|---:|---:|
| **[MKS](#supports-de-servo-mks)** | 15 | 7 - 10 mm |
| **[BlueBird](#supports-de-servo-bluebird)** | 32 | 8 - 15 mm |
| **[KST](#supports-de-servo-kst)** | 30 | 7 - 15 mm |
| **[Emax](#supports-de-servo-emax)** | 2 | 9.3 - 11.8 mm |
| **[TowerPro](#supports-de-servo-towerpro)** | 1 | 12 mm |
| **[KingMax](#supports-de-servo-kingmax)** | 17 | 8 - 12 mm |
| **[GDW](#supports-de-servo-gdw)** | 5 | 8 - 10 mm |
<!-- summary:end -->

Tous les types d'oreilles de fixation sont pris en charge (vue de face, puis de dessus) :

<img src="docs/servo-ears.svg" width="100%" alt="Types d'oreilles de servo : aucune, 2 horizontales, 2 verticales, 3 verticales" />

| Type | Oreilles | Exemple |
|:---:|---|---|
| 0 | aucune | KST X08N |
| 1 | 2 horizontales | BlueBird BMS-125WV |
| 2 | 2 verticales | KST X08H |
| 3 | 3 verticales | KST X10 |

## Quel STL choisir ?

Chaque zip des [releases](https://github.com/guillaumef/wing-servo-frame/releases) contient 8 STL et leurs fichiers de configuration. Chaque STL contient toutes les pièces à imprimer. Choisissez le cadre et le côté du roulement :

| Plein, sans roulement | Plein, roulement à droite | Ajouré, roulement des deux côtés |
|:---:|:---:|:---:|
| <img src="stls/KST-X10-HV/solid_nobearing.gif" width="250" alt="KST X10: Plein, sans roulement" /> | <img src="stls/KST-X10-HV/solid_bearingRight_2.5x6x2.6.gif" width="250" alt="KST X10: Plein, roulement à droite" /> | <img src="stls/KST-X10-HV/hollow_bearingLR_2.5x6x2.6.gif" width="250" alt="KST X10: Ajouré, roulement des deux côtés" /> |

Comment lire un nom de fichier : `solid_bearingRight_2.5x6x2.6.stl`

| Partie | Signification |
|---|---|
| `solid` | cadre plein (`solid`), ou ajouré (`hollow`) : plus léger, et les trous aident sans doute le collage |
| `bearingRight` | côté du roulement : `Right` (droite), `Left` (gauche), `LR` (les deux), ou `nobearing` (sans) |
| `2.5x6x2.6` | taille du roulement en mm : diamètre intérieur x diamètre extérieur x épaisseur |

> [!TIP]
> La droite et la gauche s'entendent cadre posé à plat, servo sur le dessus et pignon de sortie pointant à l'opposé de vous. En cas de doute, `LR` convient des deux côtés.

[Tous les aperçus animés](GIFSHOW.md)

## Roulement et vis

La vis du bras est remplacée par une plus longue, qui porte aussi le roulement. Ces pièces sont faciles à trouver,
réutilisables et bien plus économiques que les produits du commerce et leurs vis propriétaires.

| Vis du bras | Roulement | Taille (mm) | Axe du roulement |
|---|---|---|---|
| M2 | MR52ZZ | 2 x 5 x 2.5 | la vis elle-même |
| M2.5 | 682XZZ | 2.5 x 6 x 2.6 | la vis elle-même |
| M3 | MR63ZZ | 3 x 6 x 2.5 | la vis elle-même |
| M2, M2.5 ou M3 | MR85ZZ | 5 x 8 x 2.5 | imprimé |

Pour les STL fournis, la longueur filetée est en général de 12 à 13,5 mm ; une vis plus longue peut être coupée. Prévoyez
aussi des petites vis à bois (vis classiques de micro-servo) : 2 pour la bride du roulement, et 2 pour les supports avec
des oreilles horizontales.

Les roulements coûtent environ 2 $ les 10, 8 $ les 50 (aliexpress).

> [!IMPORTANT]
> **Servos vendus avec une vis M2.3 (KST X10, KingMax CLS0911W, ...)**<br>Les vis M2.3 sont difficiles à trouver. Retaraudez le pignon de sortie en M2.5 avec un jeu de tarauds (environ 5 $) : vous obtenez un M2.5 solide sur 3,5 mm de profondeur. Les tableaux indiquent M2.5 pour ces servos.

<details>
<summary><b>En savoir plus sur l'axe du roulement et la longueur de vis</b></summary>

Le fichier scad calcule l'espace entre le bras et le cadre, et génère l'axe du roulement, sauf dans deux cas :

- le diamètre de la vis est égal au diamètre intérieur du roulement : la vis sert d'axe
- le diamètre de la tête de vis est égal au diamètre intérieur du roulement : la tête de vis sert d'axe

La console d'OpenSCAD donne la longueur de vis pour vos réglages (à ajuster avec `frame_arm_clearance`) :

```
ECHO: "******************"
ECHO: "Bearing shaft/arm screw:"
ECHO: "**** 'arm_screw_dia' matches bearing internal diameter:"
ECHO: "**** >> the screw is the bearing shaft"
ECHO: "**** screw length (threaded part) should be approximately between 12 and 14.3 mm"
ECHO: "**** >> Tuning the length is possible with the 'frame_arm_clearance' parameter"
ECHO: "**** screw thread metric is M2.5"
ECHO: "******************"
```

</details>

## Impression

| Réglage | Valeur |
|---|---|
| Matière | ABS ou Nylon |
| Remplissage | 100 % |
| Hauteur de couche | faible de préférence, 0,1 mm pour une bonne qualité |
| Durée | environ une heure par cadre sur une Ultimaker 2 |

## Assemblage

<table>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p01-assembly.jpg" width="100%" alt="Les pièces" /><br><b>1. Les pièces</b><br>Servo, bras, cadre, supports d'oreilles, bride du roulement, axe imprimé, roulement, vis longue et 4 petites vis.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p02-assembly.jpg" width="100%" alt="L'axe" /><br><b>2. L'axe</b><br>Enfilez le roulement, puis l'axe imprimé sur la vis longue.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p03-assembly.jpg" width="100%" alt="Le bras" /><br><b>3. Le bras</b><br>Vissez le bras sur le servo avec cet axe.</td>
</tr>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p04-assembly.jpg" width="100%" alt="Les supports d'oreilles" /><br><b>4. Les supports d'oreilles</b><br>Oreilles horizontales seulement : placez les deux supports imprimés dans les oreilles.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p05-assembly.jpg" width="100%" alt="Le cadre" /><br><b>5. Le cadre</b><br>Posez le servo dans le cadre, le roulement dans son logement.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p06-assembly.jpg" width="100%" alt="La bride" /><br><b>6. La bride</b><br>Posez la bride sur le roulement et serrez les petites vis.</td>
</tr>
</table>

Les photos montrent un BlueBird BMS-125WV (oreilles horizontales). Vidéos : [BlueBird BMS-125WV](assembly/video.mp4), [KST X08N](assembly/video_x08n.mp4)

## Personnaliser

Les STL ne conviennent pas à votre bras, votre roulement ou votre aile ? Changez les paramètres et générez votre propre cadre.

**Avec OpenSCAD**

1. `git clone https://github.com/guillaumef/wing-servo-frame.git`
2. Ouvrez `servo-frame.scad` dans [OpenSCAD](https://openscad.org/)
3. Modifiez `configuration.scad` : chaque paramètre est documenté dans le fichier (en anglais)
4. Lancez le rendu avec F6, puis exportez le STL

| Paramètre | Effet |
|---|---|
| `servo_id` | servo, dans la base |
| `bearing_id` | roulement, dans la liste du fichier |
| `with_bearing` | 0 : sans, 1 : à droite, 2 : à gauche, 3 : des deux côtés |
| `frame_mode_light` | 0 : cadre plein, 1 : cadre ajouré |
| `frame_thickness` | épaisseur du cadre |
| `frame_extra_width` | largeur ajoutée autour du servo, pour le collage |
| `frame_arm_clearance` | espace pour le bras, détermine la longueur de vis |
| `ear_support_screw` | oreilles horizontales : encoche, vis, les deux ou rien |
| `with_boxed` | 1 : ajoute un caisson autour du cadre |

**Avec FreeCAD** : utilisez la [macro](FreeCad/README.md) de [ZINKTiti](https://github.com/ZINKTiti) (documentation en anglais).
Tous les réglages sont dans une feuille de calcul, et elle gère les inserts filetés Ruthex.

<details>
<summary><b>Fichiers du dépôt et génération de tous les STL</b></summary>

- `servo-frame.scad` : code OpenSCAD, bases de servos et de roulements
- `configuration.scad` : tous les paramètres
- `stls/` : configurations et aperçus de chaque servo (les STL sont dans les [releases](https://github.com/guillaumef/wing-servo-frame/releases))
- `FreeCad/` : macro FreeCAD et sa documentation
- `assembly/`, `real/` : photos, vidéos et réalisations
- `make release` : génère tous les STL dans `dist/` (demande OpenSCAD et zip, gourmand en calcul)
- `make syncdoc stlconfs` : met à jour la documentation et les configurations après l'ajout d'un servo
- pousser un tag `vX.Y.Z` génère les STL avec GitHub Actions dans une release brouillon

</details>

## Ajouter un servo

Prenez un pied à coulisse, ou le plan du fabricant, et relevez ces 13 cotes (en mm). Les deux dessins de droite montrent
la vue de dessus et un servo à oreilles horizontales.

<img src="docs/servo-dimensions.svg" width="100%" alt="Comment mesurer un servo pour le support de servo d'aile : cotes A à M" />

|  | Cote |
|:---:|---|
| **A** | hauteur du corps, du bas à la base du pignon (moteur compris s'il dépasse) |
| **B** | largeur du corps, sans les oreilles |
| **C** | épaisseur du corps |
| **D** | du bas du servo au bas des oreilles |
| **E** | du centre du pignon au côté le plus proche |
| **F** | hauteur du pignon |
| **G** | épaisseur des oreilles |
| **H** | largeur des oreilles |
| **I** | hauteur des oreilles (oreilles verticales) |
| **J** | largeur de l'oreille du bas (3 oreilles verticales) ; sinon hauteur de l'encoche arrière pour un moteur qui dépasse, ou 0 |
| **K** | diamètre du trou des oreilles, négatif si c'est une encoche |
| **L** | du bas du servo au bas du câble |
| **M** | diamètre de la vis du bras |

Ajoutez ensuite une ligne dans `servo-frame.scad`, à la fin du bloc de la marque, en commençant par le type d'oreilles
(0 à 3). Le commentaire au-dessus est important : `Servo #marque,numéro`, avec le numéro suivant.

```
/* Servo #2,1   - KST X10 HV                                                      */
/*  ears   A     B     C     D     E     F     G     H     I     J     K     L     M */
 ,[ 3, 35.5,   30,   10, 27.5,  6.6,  3.3,  1.8,    6,    8, 10.1,    3, 14.5,  2.5 ]
```

Lancez `make syncdoc stlconfs` (demande OpenSCAD) et ouvrez une pull request, ou donnez simplement les cotes dans une
[issue GitHub](https://github.com/guillaumef/wing-servo-frame/issues) : j'ajouterai votre servo avec plaisir.

## Montage dans l'aile

1. Sur carbone ou fibre de verre, poncez les surfaces au papier à gros grain et nettoyez-les à l'acétone.
2. Collez le cadre sur la peau de l'aile.
3. Mettez du frein-filet sur la vis du bras.
4. Ajoutez une bande (fibre de verre ou carbone, 1 à 2 mm) entre l'extrados et le servo ou son cadre.

> [!WARNING]
> N'utilisez jamais d'acétone sur l'ABS.

<details>
<summary><b>Pourquoi une bande ? Le conseil de la notice de l'Aeroic Schwing</b></summary>

> Le servo est ainsi tenu rigidement. Les servos qui se décollent le font à cause de la souplesse des peaux. Ici, la surface
> de collage est grande et rien ne fléchit : le servo ne peut pas se décoller. Un collage faible, sur un servo non préparé,
> suffit largement. Le servo est tenu par l'extrados et l'intrados, et sa tête par le logement du roulement, lui-même collé
> aux deux peaux !
>
> Pour le démonter, coupez la bande, dévissez l'axe et faites pivoter le servo : il sort proprement. Le plus souvent, seul
> le bras est à remplacer. C'est encore plus simple : dévissez l'axe et laissez le servo en place.
>
> *(traduit de l'anglais)*

</details>

## FAQ

### Quels servos sont pris en charge ?

Les servos d'aile de 7 mm à 15 mm d'épaisseur : KST, MKS, BlueBird, KingMax et GDW, plus quelques Emax et TowerPro. Voir la [base de servos](#base-de-servos).

### Le cadre augmente-t-il l'épaisseur du servo ?

Non, il n'ajoute aucune épaisseur.

### Faut-il OpenSCAD ou FreeCAD ?

Non, les STL des [releases](https://github.com/guillaumef/wing-servo-frame/releases) sont prêts à imprimer. L'un des deux n'est utile que pour changer les cotes ou les options.

### Pourquoi ajouter un roulement à un servo d'aile ?

Il tient l'autre bout de l'axe du bras : moins de jeu et de flexion, et les efforts passent dans le cadre. Voir [Pourquoi un roulement ?](#pourquoi-un-roulement-).

### Quelle matière utiliser ?

ABS ou Nylon, remplissage à 100 %. Voir [Impression](#impression).

### Peut-on utiliser le cadre sans roulement ?

Oui, prenez les STL `nobearing`.

### Mon servo n'est pas dans la liste, que faire ?

Comparez ses cotes aux tableaux : beaucoup de servos partagent le même boîtier. Sinon, [ajoutez-le](#ajouter-un-servo).

## Base de servos

> [!NOTE]
> Certaines entrées viennent des plans des fabricants et n'ont pas été testées sur un vrai servo : vérifiez les cotes au pied à coulisse avant d'imprimer. Vos retours sont les bienvenus.

- Cotes en mm, une ligne par modèle. Les modèles au boîtier identique partagent les mêmes STL.
- **Hauteur** : du bas du servo (moteur compris) à la base du pignon. **Pignon** : hauteur du pignon.
- **Vis** et **roulement** : ceux utilisés pour les STL, voir [Roulement et vis](#roulement-et-vis).
- Si le câble sort sous le servo, il peut être nécessaire de faire une encoche dans le cadre.

<!-- tables:start (make syncdoc) -->
### Supports de servo MKS

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | aucune | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | aucune | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

### Supports de servo BlueBird

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

### Supports de servo KST

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | aucune | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 verticales | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

### Supports de servo Emax

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

### Supports de servo TowerPro

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

### Supports de servo KingMax

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

### Supports de servo GDW

| Modèle | Épaisseur | Largeur | Hauteur | Pignon | Oreilles | Vis | Roulement | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 verticales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontales | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 verticales | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
<!-- tables:end -->

[Retour aux marques](#servos-pris-en-charge)
