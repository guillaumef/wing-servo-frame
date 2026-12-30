# Servorahmen für die Tragfläche: Servohalterung aus dem 3D-Drucker für RC-Segler und Modellflugzeuge

[English](README.md) · [Français](README.fr.md) · **Deutsch**

[![Release](https://img.shields.io/github/v/release/guillaumef/wing-servo-frame)](https://github.com/guillaumef/wing-servo-frame/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/guillaumef/wing-servo-frame/total)](https://github.com/guillaumef/wing-servo-frame/releases)
[![License](https://img.shields.io/github/license/guillaumef/wing-servo-frame)](LICENSE)

<p align="center">
  <img src="assembly/p06-assembly.jpg" width="49%" alt="Servorahmen mit Kugellager, Servo BlueBird BMS-125WV" />
  <img src="real/bms-125wv/pix02.jpg" width="49%" alt="3D-gedruckter, durchbrochener Servorahmen mit rotem Aluminium-Servohebel" />
</p>

**wing-servo-frame** ist ein freier (GPL v3), vollständig parametrischer Servorahmen (Servohalterung, Servohalter)
für die Tragflächen von RC-Segelflugzeugen und Modellflugzeugen. Er hält flache Flächenservos von **KST, MKS, BlueBird,
KingMax, GDW, Emax und TowerPro**, auf Wunsch mit einem **Kugellager**, das die Achse des Servohebels abstützt.

## Schnellstart

| 1. Herunterladen | 2. Drucken | 3. Montieren |
|---|---|---|
| Servo in der [Servo-Datenbank](#servo-datenbank) suchen und das Zip laden. Keine Installation nötig. | ABS oder Nylon, 100 % Füllung. Etwa eine Stunde. Siehe [Druck](#druck). | Ein Kugellager, eine längere Schraube, ein paar kleine Schrauben. Siehe [Zusammenbau](#zusammenbau). |

[Warum ein Kugellager?](#warum-ein-kugellager) · [Unterstützte Servos](#unterstützte-servos) · [Welche STL-Datei?](#welche-stl-datei) · [Kugellager und Schraube](#kugellager-und-schraube) · [Druck](#druck) · [Zusammenbau](#zusammenbau) · [Anpassen](#anpassen) · [Servo hinzufügen](#servo-hinzufügen) · [Einbau in die Tragfläche](#einbau-in-die-tragfläche) · [FAQ](#faq) · [Servo-Datenbank](#servo-datenbank)

## Warum ein Kugellager?

Ohne Abstützung (**A**) trägt das Abtriebsritzel des Servos den Hebel allein: Jede Kraft aus dem Gestänge verbiegt es.
Mit dem Rahmen (**B**) hält ein Kugellager das andere Ende der Achse. Die Kräfte gehen in den Rahmen statt in Getriebe und
Gehäuse des Servos, was Spiel und Verformung verringert.

<img src="docs/bearing.svg" width="100%" alt="Servohebel ohne und mit Abstützung durch das Kugellager" />

**1** Servo · **2** Servohebel · **3** Längere Hebelschraube · **4** Gedruckte Lagerachse · **5** Kugellager · **6** Gedruckter Rahmen · **7** Kraft aus dem Gestänge

- **keine zusätzliche Bauhöhe**: Ein 8-mm-Servo bleibt 8 mm dick, auch mit einem 8-mm-Kugellager
- Kugellager links, rechts, beidseitig oder ohne Kugellager
- massiver oder durchbrochener (leichterer) Rahmen, auf Wunsch mit Box (ideal für Flächen mit Schaumkern)

## Unterstützte Servos

Marke wählen, um zu den Servos und Download-Links zu springen.

<!-- summary:start (make syncdoc) -->
| Marke | Modelle | Dicke |
|---|---:|---:|
| **[MKS](#mks-servorahmen)** | 15 | 7 - 10 mm |
| **[BlueBird](#bluebird-servorahmen)** | 32 | 8 - 15 mm |
| **[KST](#kst-servorahmen)** | 30 | 7 - 15 mm |
| **[Emax](#emax-servorahmen)** | 2 | 9.3 - 11.8 mm |
| **[TowerPro](#towerpro-servorahmen)** | 1 | 12 mm |
| **[KingMax](#kingmax-servorahmen)** | 17 | 8 - 12 mm |
| **[GDW](#gdw-servorahmen)** | 5 | 8 - 10 mm |
<!-- summary:end -->

Alle Laschenformen werden unterstützt (Vorderansicht, darunter Draufsicht):

<img src="docs/servo-ears.svg" width="100%" alt="Laschenformen: keine, 2 horizontal, 2 vertikal, 3 vertikal" />

| Form | Laschen | Beispiel |
|:---:|---|---|
| 0 | keine | KST X08N |
| 1 | 2 horizontal | BlueBird BMS-125WV |
| 2 | 2 vertikal | KST X08H |
| 3 | 3 vertikal | KST X10 |

## Welche STL-Datei?

Jedes Zip der [Releases](https://github.com/guillaumef/wing-servo-frame/releases) enthält 8 STL-Dateien mit ihren Konfigurationsdateien. Jede STL-Datei enthält alle zu druckenden Teile. Wähle Rahmen und Lagerseite:

| Massiv, ohne Kugellager | Massiv, Kugellager rechts | Durchbrochen, Kugellager beidseitig |
|:---:|:---:|:---:|
| <img src="stls/KST-X10-HV/solid_nobearing.gif" width="250" alt="KST X10: Massiv, ohne Kugellager" /> | <img src="stls/KST-X10-HV/solid_bearingRight_2.5x6x2.6.gif" width="250" alt="KST X10: Massiv, Kugellager rechts" /> | <img src="stls/KST-X10-HV/hollow_bearingLR_2.5x6x2.6.gif" width="250" alt="KST X10: Durchbrochen, Kugellager beidseitig" /> |

So liest man einen Dateinamen: `solid_bearingRight_2.5x6x2.6.stl`

| Teil | Bedeutung |
|---|---|
| `solid` | massiver Rahmen (`solid`) oder durchbrochen (`hollow`): leichter, und die Löcher helfen vermutlich beim Kleben |
| `bearingRight` | Lagerseite: `Right` (rechts), `Left` (links), `LR` (beidseitig) oder `nobearing` (ohne) |
| `2.5x6x2.6` | Größe des Kugellagers in mm: Innendurchmesser x Außendurchmesser x Dicke |

> [!TIP]
> Rechts und links gelten bei flach liegendem Rahmen, Servo obenauf und Abtriebsritzel von dir weg zeigend. Im Zweifel passt `LR` für beide Seiten.

[Alle animierten Vorschauen](GIFSHOW.md)

## Kugellager und Schraube

Die Hebelschraube wird durch eine längere ersetzt, die auch das Kugellager trägt. Diese Teile sind leicht zu bekommen,
wiederverwendbar und deutlich günstiger als kommerzielle Produkte mit ihren speziellen Schrauben.

| Hebelschraube | Kugellager | Größe (mm) | Lagerachse |
|---|---|---|---|
| M2 | MR52ZZ | 2 x 5 x 2.5 | die Schraube selbst |
| M2.5 | 682XZZ | 2.5 x 6 x 2.6 | die Schraube selbst |
| M3 | MR63ZZ | 3 x 6 x 2.5 | die Schraube selbst |
| M2, M2.5 oder M3 | MR85ZZ | 5 x 8 x 2.5 | gedruckt |

Für die fertigen STL-Dateien beträgt die Gewindelänge meist 12 bis 13,5 mm; eine längere Schraube lässt sich kürzen.
Dazu kleine Holzschrauben (übliche Micro-Servo-Schrauben): 2 für den Lagerdeckel und 2 für die Laschenhalter bei
horizontalen Laschen.

Die Kugellager kosten etwa 2 $ für 10 Stück, 8 $ für 50 Stück (aliexpress).

> [!IMPORTANT]
> **Servos mit M2.3-Schraube (KST X10, KingMax CLS0911W, ...)**<br>M2.3-Schrauben sind schwer zu finden. Schneide das Gewinde im Abtriebsritzel mit einem Gewindebohrersatz auf M2.5 nach (etwa 5 $): So erhältst du ein stabiles M2.5-Gewinde mit 3,5 mm Tiefe. In den Tabellen stehen diese Servos als M2.5.

<details>
<summary><b>Mehr zu Lagerachse und Schraubenlänge</b></summary>

Die scad-Datei berechnet den Abstand zwischen Hebel und Rahmen und erzeugt die Lagerachse, außer in zwei Fällen:

- Schraubendurchmesser gleich Innendurchmesser des Kugellagers: Die Schraube dient als Achse
- Durchmesser des Schraubenkopfs gleich Innendurchmesser des Kugellagers: Der Schraubenkopf dient als Achse

Die OpenSCAD-Konsole nennt die Schraubenlänge für deine Einstellungen (anpassbar mit `frame_arm_clearance`):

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

## Druck

| Einstellung | Wert |
|---|---|
| Material | ABS oder Nylon |
| Füllung | 100 % |
| Schichthöhe | möglichst gering, 0,1 mm für gute Qualität |
| Dauer | etwa eine Stunde pro Rahmen auf einem Ultimaker 2 |

## Zusammenbau

<table>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p01-assembly.jpg" width="100%" alt="Die Teile" /><br><b>1. Die Teile</b><br>Servo, Hebel, Rahmen, Laschenhalter, Lagerdeckel, gedruckte Achse, Kugellager, längere Schraube und 4 kleine Schrauben.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p02-assembly.jpg" width="100%" alt="Die Achse" /><br><b>2. Die Achse</b><br>Kugellager, dann die gedruckte Achse auf die längere Schraube schieben.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p03-assembly.jpg" width="100%" alt="Der Hebel" /><br><b>3. Der Hebel</b><br>Hebel mit dieser Achse am Servo festschrauben.</td>
</tr>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p04-assembly.jpg" width="100%" alt="Die Laschenhalter" /><br><b>4. Die Laschenhalter</b><br>Nur bei horizontalen Laschen: die beiden gedruckten Halter in die Laschen setzen.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p05-assembly.jpg" width="100%" alt="Der Rahmen" /><br><b>5. Der Rahmen</b><br>Servo in den Rahmen legen, das Kugellager in seinen Sitz.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p06-assembly.jpg" width="100%" alt="Der Lagerdeckel" /><br><b>6. Der Lagerdeckel</b><br>Lagerdeckel auf das Kugellager setzen und die kleinen Schrauben anziehen.</td>
</tr>
</table>

Die Bilder zeigen ein BlueBird BMS-125WV (horizontale Laschen). Videos: [BlueBird BMS-125WV](assembly/video.mp4), [KST X08N](assembly/video_x08n.mp4)

## Anpassen

Die STL-Dateien passen nicht zu deinem Hebel, Kugellager oder deiner Tragfläche? Ändere die Parameter und erzeuge deinen eigenen Rahmen.

**Mit OpenSCAD**

1. `git clone https://github.com/guillaumef/wing-servo-frame.git`
2. `servo-frame.scad` in [OpenSCAD](https://openscad.org/) öffnen
3. `configuration.scad` anpassen: Jeder Parameter ist in der Datei dokumentiert (auf Englisch)
4. Mit F6 rendern und die STL-Datei exportieren

| Parameter | Wirkung |
|---|---|
| `servo_id` | Servo aus der Datenbank |
| `bearing_id` | Kugellager aus der Liste in der Datei |
| `with_bearing` | 0: ohne, 1: rechts, 2: links, 3: beidseitig |
| `frame_mode_light` | 0: massiver Rahmen, 1: durchbrochener Rahmen |
| `frame_thickness` | Dicke des Rahmens |
| `frame_extra_width` | zusätzliche Breite um das Servo, zum Kleben |
| `frame_arm_clearance` | Platz für den Hebel, bestimmt die Schraubenlänge |
| `ear_support_screw` | horizontale Laschen: Kerbe, Schrauben, beides oder nichts |
| `with_boxed` | 1: Box um den Rahmen |

**Mit FreeCAD**: das [Makro](FreeCad/README.md) von [ZINKTiti](https://github.com/ZINKTiti) verwenden (Dokumentation auf Englisch).
Alle Einstellungen stehen in einer Tabelle, und Ruthex-Gewindeeinsätze werden unterstützt.

<details>
<summary><b>Dateien des Repositorys und Erzeugung aller STL-Dateien</b></summary>

- `servo-frame.scad`: OpenSCAD-Code, Servo- und Kugellager-Datenbank
- `configuration.scad`: alle Parameter
- `stls/`: Konfigurationen und Vorschauen jedes Servos (die STL-Dateien liegen in den [Releases](https://github.com/guillaumef/wing-servo-frame/releases))
- `FreeCad/`: FreeCAD-Makro mit Dokumentation
- `assembly/`, `real/`: Bilder, Videos und gebaute Beispiele
- `make release`: erzeugt alle STL-Dateien in `dist/` (benötigt OpenSCAD und zip, rechenintensiv)
- `make syncdoc stlconfs`: aktualisiert Dokumentation und Konfigurationen nach dem Hinzufügen eines Servos
- das Pushen eines Tags `vX.Y.Z` erzeugt die STL-Dateien mit GitHub Actions in einem Release-Entwurf

</details>

## Servo hinzufügen

Nimm einen Messschieber oder die Herstellerzeichnung und notiere diese 13 Maße (in mm). Die beiden rechten Zeichnungen
zeigen die Draufsicht und ein Servo mit horizontalen Laschen.

<img src="docs/servo-dimensions.svg" width="100%" alt="So misst man ein Servo für den Servorahmen: Maße A bis M" />

|  | Maß |
|:---:|---|
| **A** | Gehäusehöhe, von unten bis zum Fuß des Ritzels (mit Motor, falls er übersteht) |
| **B** | Gehäusebreite ohne Laschen |
| **C** | Gehäusedicke |
| **D** | Unterseite des Servos bis Unterseite der Laschen |
| **E** | Mitte des Ritzels bis zur nächsten Seite |
| **F** | Höhe des Ritzels |
| **G** | Dicke der Laschen |
| **H** | Breite der Laschen |
| **I** | Höhe der Laschen (vertikale Laschen) |
| **J** | Breite der unteren Lasche (3 vertikale Laschen); sonst Höhe der hinteren Kerbe für einen überstehenden Motor, oder 0 |
| **K** | Lochdurchmesser der Laschen, negativ bei einer Kerbe |
| **L** | Unterseite des Servos bis Unterseite des Kabels |
| **M** | Durchmesser der Hebelschraube |

Ergänze dann eine Zeile in `servo-frame.scad`, am Ende des Markenblocks, beginnend mit der Laschenform (0 bis 3). Der
Kommentar darüber ist wichtig: `Servo #Marke,Index`, mit dem nächsten freien Index.

```
/* Servo #2,1   - KST X10 HV                                                      */
/*  ears   A     B     C     D     E     F     G     H     I     J     K     L     M */
 ,[ 3, 35.5,   30,   10, 27.5,  6.6,  3.3,  1.8,    6,    8, 10.1,    3, 14.5,  2.5 ]
```

Führe `make syncdoc stlconfs` aus (benötigt OpenSCAD) und öffne einen Pull Request, oder nenne einfach die Maße in einem
[GitHub-Issue](https://github.com/guillaumef/wing-servo-frame/issues): Ich nehme dein Servo gerne auf.

## Einbau in die Tragfläche

1. Bei Kohle- oder Glasfaser die Flächen mit grobem Schleifpapier aufrauen und mit Aceton reinigen.
2. Den Rahmen auf die Flächenschale kleben.
3. Die Hebelschraube mit Schraubensicherung einsetzen.
4. Einen Streifen (Glas- oder Kohlefaser, 1 bis 2 mm) zwischen Oberschale und Servo bzw. Rahmen einkleben.

> [!WARNING]
> Niemals Aceton auf ABS verwenden.

<details>
<summary><b>Warum ein Streifen? Der Rat aus der Anleitung des Aeroic Schwing</b></summary>

> So sitzt das Servo starr. Servos lösen sich, weil die Schalen nachgeben. Hier ist die Klebefläche groß und nichts gibt
> nach: Das Servo kann sich nicht lösen. Eine schwache Verklebung mit unvorbereitetem Servo reicht völlig aus. Das Servo wird
> von Ober- und Unterschale gehalten, der Kopf vom Lagergehäuse, das selbst mit beiden Schalen verklebt ist!
>
> Zum Ausbau den Streifen durchtrennen, die Achse losschrauben und das Servo herausdrehen: Es löst sich sauber. Meist muss
> nur der Hebel ersetzt werden. Das ist noch einfacher: Achse losschrauben und das Servo eingebaut lassen.
>
> *(aus dem Englischen übersetzt)*

</details>

## FAQ

### Welche Servos werden unterstützt?

Flächenservos mit 7 mm bis 15 mm Dicke: KST, MKS, BlueBird, KingMax und GDW, dazu einige von Emax und TowerPro. Siehe [Servo-Datenbank](#servo-datenbank).

### Wird der Einbau durch den Rahmen dicker?

Nein, der Rahmen trägt nicht auf.

### Brauche ich OpenSCAD oder FreeCAD?

Nein, die STL-Dateien der [Releases](https://github.com/guillaumef/wing-servo-frame/releases) sind druckfertig. Eines der beiden Programme brauchst du nur, um Maße oder Optionen zu ändern.

### Warum ein Kugellager am Flächenservo?

Es hält das andere Ende der Hebelachse: weniger Spiel und Verformung, und die Kräfte gehen in den Rahmen. Siehe [Warum ein Kugellager?](#warum-ein-kugellager).

### Welches Material?

ABS oder Nylon mit 100 % Füllung. Siehe [Druck](#druck).

### Kann ich den Rahmen ohne Kugellager verwenden?

Ja, nimm die `nobearing`-Dateien.

### Mein Servo fehlt in der Liste, was tun?

Vergleiche seine Maße mit den Tabellen: Viele Servos haben das gleiche Gehäuse. Sonst [füge es hinzu](#servo-hinzufügen).

## Servo-Datenbank

> [!NOTE]
> Einige Einträge stammen aus Herstellerzeichnungen und wurden nicht an einem echten Servo getestet: Prüfe die Maße vor dem Druck mit einem Messschieber. Rückmeldungen sind willkommen.

- Maße in mm, eine Zeile pro Modell. Modelle mit gleichem Gehäuse teilen sich dieselben STL-Dateien.
- **Höhe**: von der Unterseite des Servos (mit Motor) bis zum Fuß des Ritzels. **Ritzel**: Höhe des Ritzels.
- **Schraube** und **Kugellager**: die für die STL-Dateien verwendeten, siehe [Kugellager und Schraube](#kugellager-und-schraube).
- Tritt das Kabel unter dem Servo aus, muss der Rahmen eventuell ausgeklinkt werden.

<!-- tables:start (make syncdoc) -->
### MKS Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | keine | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | keine | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

### BlueBird Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

### KST Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | keine | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 vertikal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

### Emax Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

### TowerPro Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

### KingMax Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

### GDW Servorahmen

| Modell | Dicke | Breite | Höhe | Ritzel | Laschen | Schraube | Kugellager | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 vertikal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 vertikal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
<!-- tables:end -->

[Zurück zu den Marken](#unterstützte-servos)
