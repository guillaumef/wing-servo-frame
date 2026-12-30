# Servorahmen für die Tragfläche: Servohalterung aus dem 3D-Drucker für RC-Segler und Modellflugzeuge

[English](README.md) | [Français](README.fr.md) | **Deutsch**

**wing-servo-frame** ist ein freier (GPL v3), vollständig parametrischer Servorahmen (Servohalterung, Servohalter)
für die Tragflächen von RC-Segelflugzeugen und Modellflugzeugen. Er hält flache Flächenservos von **KST, MKS, BlueBird,
KingMax, GDW, Emax und TowerPro**, auf Wunsch mit einem **Kugellager**, das die Achse des Servohebels abstützt.

- **Sofort drucken**: [STL-Dateien für dein Servo herunterladen](#servo-datenbank), ohne Installation
- **Anpassen**: [OpenSCAD](#verwendung)-Quelltext oder [FreeCAD-Makro](FreeCad/README.md) (auf Englisch)
- **Servo fehlt?** Der Rahmen wird aus 13 Maßen berechnet: [füge deines hinzu](#wie-füge-ich-ein-servo-hinzu)

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/real/kingmax-cls0911w/pix03.jpg" width="300" alt="3D-gedruckter Servorahmen mit Kugellager, Servo KingMax CLS0911W" align="center" />

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p01-assembly.jpg" width="300" alt="Teile des Servorahmens vor dem Zusammenbau" align="center" /><img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p06-assembly.jpg" width="300" alt="Montierter Servorahmen mit Kugellager auf der Achse des Servohebels" align="center" />

Videos: [KST X08N](assembly/video_x08n.mp4), [BlueBird BMS-125WV](assembly/video.mp4) - [Alle animierten Vorschauen](GIFSHOW.md)

### Inhalt

[Merkmale](#merkmale) - [STL-Dateien](#stl-dateien) - [Verwendung](#verwendung) -
[Kugellager und Schraube](#kugellager-und-schraube) - [Druck](#druck) - [FAQ](#faq) - [Servo-Datenbank](#servo-datenbank)

### Merkmale

- alle Laschenformen: ohne Laschen, 2 horizontale, 2 vertikale oder 3 vertikale
- parametrische Servomaße
- parametrische Kugellagermaße (z. B. MR83ZZ -> MR95ZZ ...)
- mit oder ohne externes Kugellager, links, rechts oder beidseitig
- bei horizontalen Laschen: Kerbe, Schrauben oder beides
- viele Optionen (Materialstärke, Freiraum für den Hebel, Rundung des Rahmens, Leichtbauversion, ...)
- keine zusätzliche Bauhöhe gegenüber dem Servo
- optionales Gehäuse (ideal für Flächen mit Schaumkern)

### STL-Dateien

Druckfertige STL-Dateien gibt es in den [Releases](https://github.com/guillaumef/wing-servo-frame/releases), ein Zip pro Servo (direkte Links in der
[Servo-Datenbank](#servo-datenbank)), in mehreren Varianten:
- Rahmen durchbrochen (hollow) oder massiv (solid)
- Kugellager: ohne, links, rechts, beidseitig

Zu jeder STL-Datei liegt die Konfigurationsdatei bei.
Das Kugellager ist für jedes Servo ideal gewählt: Die Schraube dient als Lagerachse.

- `make release` erzeugt sie lokal in `dist/` (benötigt OpenSCAD und zip, rechenintensiv)
- das Pushen eines Tags `vX.Y.Z` erzeugt sie mit GitHub Actions in einem Release-Entwurf

### Verwendung

Du brauchst OpenSCAD und einen Texteditor.

```
git clone https://github.com/guillaumef/wing-servo-frame.git
```

- Öffne servo-frame.scad in OpenSCAD
- Passe configuration.scad an deine Bedürfnisse an (die Vorschau von OpenSCAD kann bei komplexen Modellen täuschen, bei Bedarf mit F6 endgültig rendern)
- Erzeuge die STL-Datei
- Drucken...

### Ordner und Dateien

- servo-frame.scad : OpenSCAD-Code, Servo-Datenbank und eingebettete Dokumentation
- configuration.scad : Konfiguration und Konstanten mit eingebetteter Dokumentation
- Makefile : erzeugt die STL-Dateien aller bekannten Servos
- stls : Konfigurationen und Vorschauen für jedes Servo der Datenbank (die STL-Dateien liegen in den [Releases](https://github.com/guillaumef/wing-servo-frame/releases))
- FreeCad : FreeCAD-Makro von [ZINKTiti](https://github.com/ZINKTiti), mit Unterstützung für Ruthex-Gewindeeinsätze ([Dokumentation](FreeCad/README.md))
- assembly : Bilder und Videos vom Zusammenbau

### Kugellager und Schraube

Ein Kugellager und eine Achsführung lassen sich sehr einfach ergänzen.
Kugellager und Schrauben sind leicht zu bekommen, wiederverwendbar und deutlich günstiger als kommerzielle Produkte mit
ihren speziellen Hebelschrauben.

Ich baue jedes Jahr mindestens ein Flugzeug und habe mir deshalb für wenig Geld einen Vorrat an Kugellagern
verschiedener Durchmesser und an Schrauben angelegt.

##### Schraube

Die Schraube des Servohebels wird durch eine längere ersetzt.

Fast alle Hebelschrauben sind M2, M2.5 oder M3.
Ausnahmen sind die KST X-Serie, die KingMax CLS-Serie, ... mit M2.3-Schrauben (schwer zu finden).
Schneide das Gewinde einfach mit einem Gewindebohrersatz auf M2.5 nach (etwa 5 $). So erhältst du ein stabiles M2.5-Gewinde mit 3,5 mm Tiefe.
Mit Schrauben in M2, M2.5 oder M3 und mindestens 15 mm Länge bist du für jedes Servo gerüstet.

##### Kugellager

Die scad-Datei erzeugt den angegebenen Freiraum für den Servohebel (Abstand zwischen Hebel und Rahmen).
Sie erzeugt auch die Lagerachse, außer in zwei Sonderfällen:
- Schraubendurchmesser gleich Innendurchmesser des Kugellagers: Die Schraube dient direkt als Lagerachse
- Durchmesser des Schraubenkopfs gleich Innendurchmesser des Kugellagers: Der Schraubenkopf dient direkt als Lagerachse

Preis der Kugellager: 2 $ für 10 Stück, 8 $ für 50 Stück... (aliexpress).

Der Rahmen nimmt auch bei 8-mm-Servos Kugellager mit 8 mm auf.

Für alle Servotypen hast du die Wahl:
- für eine Achse ganz aus Stahl: Kugellager mit 2 mm, 2,5 mm und 3 mm Innendurchmesser, z. B.:
  - MR52ZZ (2x5x2.5 mm)
  - 682XZZ (2.5x6x2.6 mm)
  - MR63ZZ (3x6x2.5 mm)
- für eine gedruckte Achse: Kugellager mit 5 mm Innendurchmesser, z. B.:
  - MR85ZZ (5x8x2.5 mm)

### Ausgaben von OpenSCAD

Die scad-Datei informiert über Schraube und Kugellager.
Zum Beispiel mit gedruckter Lagerachse und M3-Schraube:
```
ECHO: "******************"
ECHO: "Bearing shaft/arm screw:"
ECHO: "**** the shaft inserted in the bearing is printed"
ECHO: "**** screw length (threaded part) should be approximately between 15.5 and 18.3 mm"
ECHO: "**** >> Tuning the length is possible with the 'frame_arm_clearance' parameter"
ECHO: "**** screw thread metric is M3"
ECHO: "******************"
```
Oder wenn die M3-Schraube selbst als Lagerachse dient:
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

Die empfohlene Schraubenlänge (Gewindeteil) lässt sich mit dem Parameter `frame_arm_clearance` anpassen.

### Druck

100 % Füllung, ABS oder Nylon. Eine geringe Schichthöhe ist besser.
Auf einem Ultimaker 2 dauert ein Rahmen in guter Qualität etwa eine Stunde (Schichthöhe 0,1 mm).

### Montagetipps

- auf Kohle- oder Glasfaser die Flächen mit grobem Schleifpapier aufrauen und mit Aceton reinigen (NIEMALS bei ABS)
- die Schraube des Servohebels mit Schraubensicherung einsetzen
- in der Tragfläche einen Streifen (Glas- oder Kohlefaser, 1-2 mm) zwischen Oberschale und Servo bzw. Rahmen einkleben.
Nach der Anleitung des Aeroic Schwing sitzt das Servo so starr. Servos lösen sich, weil die Schalen nachgeben; hier ist
die Klebefläche groß und nichts gibt nach. Eine schwache Verklebung mit unvorbereitetem Servo reicht völlig aus. Das Servo
wird von Ober- und Unterschale gehalten, der Kopf vom Lagergehäuse, das selbst mit beiden Schalen verklebt ist. Zum
Ausbau den Streifen durchtrennen, die Achse losschrauben und das Servo herausdrehen: Es löst sich sauber. Meist muss nur
der Hebel ersetzt werden: Dann einfach die Achse losschrauben und das Servo eingebaut lassen.

### FAQ

##### Welche Servos werden unterstützt?

Siehe [Servo-Datenbank](#servo-datenbank): Flächenservos mit 7 mm bis 15 mm Dicke von KST, MKS, BlueBird, KingMax und GDW,
dazu einige Servos von Emax und TowerPro.

##### Warum ein Kugellager am Flächenservo?

Das Kugellager hält das äußere Ende der Hebelachse. Die Ruderkräfte gehen in den Rahmen statt in Getriebe und Gehäuse
des Servos, was Spiel und Verformung in der Anlenkung verringert.

##### Wird der Einbau durch den Rahmen dicker?

Nein, der Rahmen trägt nicht auf. Ein 8-mm-Servo bleibt 8 mm dick, auch mit einem 8-mm-Kugellager.

##### Brauche ich OpenSCAD oder FreeCAD?

Nein, die STL-Dateien in den [Releases](https://github.com/guillaumef/wing-servo-frame/releases) sind druckfertig.
Eines der beiden Programme brauchst du nur, um Maße oder Optionen zu ändern.

##### Welches Material soll ich verwenden?

ABS oder Nylon mit 100 % Füllung und geringer Schichthöhe, siehe [Druck](#druck).

##### Wie füge ich ein Servo hinzu?

Ergänze in `servo-frame.scad` eine Zeile mit den Maßen (das Format ist in der Datei dokumentiert), führe
`make syncdoc stlconfs` aus und öffne einen Pull Request. Du kannst auch einfach die Maße oder die Herstellerzeichnung in
einem [GitHub-Issue](https://github.com/guillaumef/wing-servo-frame/issues) angeben.

### Servo-Datenbank

Einige Einträge stammen aus Herstellerzeichnungen und wurden nicht an einem echten Servo getestet:
Prüfe die Maße vor dem Druck mit einem Messschieber. Rückmeldungen sind willkommen.

- alle Maße in mm, eine Zeile pro Modell; Modelle mit gleichem Gehäuse teilen sich dieselben STL-Dateien
- die Höhe reicht von der Unterseite des Servos (einschließlich Motor) bis zum Fuß des Abtriebsritzels
- Hebelschraube und Kugellager sind die für die STL-Dateien verwendeten, siehe [Kugellager und Schraube](#kugellager-und-schraube) für Servos mit M2.3
- tritt das Kabel unter dem Servo aus, muss der Rahmen eventuell ausgeklinkt werden

Servoliste:

| Marke | Modelle |
|---|---:|
| [MKS](#mks-servorahmen) | 15 |
| [BlueBird](#bluebird-servorahmen) | 32 |
| [KST](#kst-servorahmen) | 30 |
| [Emax](#emax-servorahmen) | 2 |
| [TowerPro](#towerpro-servorahmen) | 1 |
| [KingMax](#kingmax-servorahmen) | 17 |
| [GDW](#gdw-servorahmen) | 5 |

#### MKS Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [MKS-HV70.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS65K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | keine | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | keine | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HV6130.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625mini.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

#### BlueBird Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | keine | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | keine | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | keine | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A54H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-M15V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-207WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 vertikal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

#### KST Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X06-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KST-X06H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | keine | M2 | MR52ZZ (2x5x2.5) | [KST-X06N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X08-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | keine | M2 | MR52ZZ (2x5x2.5) | [KST-X08N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X08-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-HS08B-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KST-HS08A-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | keine | M2 | MR52ZZ (2x5x2.5) | [KST-A08N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-A08.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KST-A08H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X08-Pro.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X12-508-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-A12-610.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 vertikal | M3 | MR63ZZ (3x6x2.5) | [KST-X15-1809A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

#### Emax Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [Emax-ES3352.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [Emax-ES08MDII.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

#### TowerPro Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [TowerPro-MG90D-15g.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

#### KingMax Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KingMax-C507.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0408W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0506W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0612W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

#### GDW Servorahmen

| Modell | Dicke | Breite | Höhe | Höhe Abtriebsritzel | Befestigungslaschen | Hebelschraube | Kugellager | STL-Dateien |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 vertikal | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 vertikal | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS1901C.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
