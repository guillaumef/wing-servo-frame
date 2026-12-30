# Wing servo frame: 3D printable servo mounts for RC gliders and airplanes

**English** | [Français](README.fr.md) | [Deutsch](README.de.md)

**wing-servo-frame** is a free, open source (GPL v3) and fully parametric servo frame (servo mount, servo tray)
for the wings of RC gliders and model airplanes. It holds thin wing servos from **KST, MKS, BlueBird, KingMax, GDW,
Emax and TowerPro**, with an optional **ball bearing** supporting the servo arm axis.

- **Print it now**: [download the STL files of your servo](#servo-database), nothing to install
- **Customize it**: [OpenSCAD](#usage) source or [FreeCAD macro](FreeCad/README.md)
- **Servo missing?** The frame is computed from 13 dimensions: [add yours](#how-to-add-a-servo)

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/real/kingmax-cls0911w/pix03.jpg" width="300" alt="3D printed wing servo frame with bearing, KingMax CLS0911W servo" align="center" />

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p01-assembly.jpg" width="300" alt="Wing servo frame parts before assembly" align="center" /><img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p06-assembly.jpg" width="300" alt="Assembled wing servo frame with bearing on the servo arm axis" align="center" />

Videos: [KST X08N](assembly/video_x08n.mp4), [BlueBird BMS-125WV](assembly/video.mp4) - [All animated previews](GIFSHOW.md)

### Contents

[Features](#features) - [STL files](#stl-files) - [Usage](#usage) - [Bearing and screw](#bearing-and-screw) -
[Printing](#printing) - [FAQ](#faq) - [Servo database](#servo-database)

### Features

- all servo ear formats: no ears, 2 horizontal, 2 vertical or 3 vertical ears
- parametric servo dimensions
- parametric bearing dimensions (like: MR83ZZ -> MR95ZZ ...)
- with or without external bearing, left/right/both sides
- for horizontal ears, manages ear notch, screws or both
- many options (general thickness, arm clearance, frame round factor, light mode, ...)
- no added height to the servo thickness
- optional box (great for foam core wings)

### STL files

Ready-to-print STLs are available in the
[releases](https://github.com/guillaumef/wing-servo-frame/releases), one zip per servo (direct links in the
[servo database](#servo-database)), in some configurations:
- hollow / solid frame
- bearing: none/left/right/both

The configuration file is provided for each STL.
The bearing size is chosen for the best case scenario per servo: screw as the bearing shaft.

- `make release` generates them locally in `dist/` (needs OpenSCAD and zip, CPU intensive)
- pushing a `vX.Y.Z` tag generates them with GitHub Actions in a draft release

### Usage

You need OpenSCAD and a text editor.

```
git clone https://github.com/guillaumef/wing-servo-frame.git
```

- Launch OpenSCAD on servo-frame.scad
- Edit the configuration.scad file to fit your needs (OpenSCAD preview can be a bit tricked by the complexity, use F6 to render the final version if necessary)
- Generate the STL
- Print...

### Directories/files

- servo-frame.scad : OpenSCAD code, servo database and embedded documentation
- configuration.scad : Configuration and constants with embedded documentation
- Makefile : generates the STLs for all known servos
- stls : configurations and previews for each servo of the database (the STLs are in the [releases](https://github.com/guillaumef/wing-servo-frame/releases))
- FreeCad : FreeCAD macro version, by [ZINKTiti](https://github.com/ZINKTiti), with Ruthex inserts support ([documentation](FreeCad/README.md))
- assembly : pictures and videos of the assembly

### Bearing and screw

If you want a bearing and axial guidance, it is trivial.
Bearings and screws are easy to find, portable and far more cost-effective than commercial products and
proprietary arm screws.

I assemble at least one plane every year, so I stocked up on mixed bearing diameters and
screws for a few bucks.


##### Screw

The arm screw is replaced with a longer one.

Nearly all servo arm screws are M2, M2.5 or M3.
The exceptions are the KST X series, KingMax CLS series, ... with M2.3 screws (hard to find).
Simply change it to M2.5 with a tap set (cost $5). This way, you get a strong M2.5 with 3.5mm depth.
You need M2, M2.5 or M3 screws with a minimum length of 15mm and you are good to go for any servo.

##### Bearing

The scad file generates the specified servo arm clearance (space between the
arm and the frame).
It also generates the bearing shaft, except for two special modes:
- if screw diameter is equal to bearing internal diameter: screw is automatically used as bearing shaft
- if screw head diameter is equal to bearing internal diameter: screw head is automatically used as bearing shaft

Bearing price is $2 for 10pcs, $8 for 50pcs... (aliexpress).

The servo frame accepts 8mm bearings even for 8mm servos.

To manage any kind of servo, choose your way:
- To get a full steel shaft, buy a bunch of them with 2mm, 2.5mm, 3mm internal diameter, e.g.:
  - MR52ZZ (2x5x2.5 mm)
  - 682XZZ (2.5x6x2.6 mm)
  - MR63ZZ (3x6x2.5 mm)
- To get a printed shaft, buy a bunch with 5mm internal diameter, e.g.:
  - MR85ZZ (5x8x2.5 mm)

### OpenSCAD feedback

The scad file gives you information on the screw/bearing.
Like this:
```
ECHO: "******************"
ECHO: "Bearing shaft/arm screw:"
ECHO: "**** the shaft inserted in the bearing is printed"
ECHO: "**** screw length (threaded part) should be approximately between 15.5 and 18.3 mm"
ECHO: "**** >> Tuning the length is possible with the 'frame_arm_clearance' parameter"
ECHO: "**** screw thread metric is M3"
ECHO: "******************"
```
Or:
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

### Printing

100% infill, ABS or Nylon material. Small layer height is better.
On an Ultimaker 2, ~ one servo frame per hour in good quality (layer 0.1mm).

### Miscellaneous

- on carbon/fiberglass, use coarse grit sandpaper to roughen up the surfaces and
clean with acetone (NEVER on ABS)
- use a thread-locking fluid for the arm screw.
- for wings, add a strap (1-2mm Fiberglass, carbon) between the wing
top skin and the servo/frame. I quote the "Aeroic Schwing instructions":
This all ensures a rigidly held servo. Servos that pop off do so because of flex in
the skins. Doing it this way there’s a lot of gluing area and no flex so the servo
cannot pop off. A weak glue joint with an unprepared servo is perfectly adequate.
The servo is held on the top skin, bottom skin and the head is held by the bearing
housing which itself is bonded to both skins! To remove just cut the strap, unbolt
the shaft and twist the servo. It pops out clean! But most of the time it may be you
just need to replace the arm. Then it’s even easier as you just unbolt the shaft and
leave the servo in situ.

### FAQ

##### Which servos are supported?

See the [servo database](#servo-database): 7 mm to 15 mm thick wing servos from KST, MKS, BlueBird, KingMax and GDW,
plus some Emax and TowerPro servos.

##### Why add a bearing to a wing servo?

The bearing holds the outer end of the servo arm axis. The control loads go to the frame instead of the servo
gear train and case, which reduces play and flex in the linkage.

##### Does the frame make the servo installation thicker?

No, the frame adds no height to the servo thickness. An 8 mm servo stays 8 mm thick, even with an 8 mm bearing.

##### Do I need OpenSCAD or FreeCAD?

No, the STLs in the [releases](https://github.com/guillaumef/wing-servo-frame/releases) are ready to print.
You need one of them only to change the dimensions or the options.

##### Which material should I use?

ABS or Nylon with 100% infill and a small layer height, see [Printing](#printing).

##### How to add a servo?

Add a line with its dimensions to `servo-frame.scad` (the format is documented in the file), run
`make syncdoc stlconfs` and open a pull request. You can also just give the dimensions or the manufacturer drawing in a
[GitHub issue](https://github.com/guillaumef/wing-servo-frame/issues).

### Servo database

Some entries come from the manufacturer drawings and have not been tested on a real servo:
check the dimensions with a caliper before printing, and feedback is welcome.

- all the dimensions are in mm, one row per model; models with the same case share the same STL files
- the height goes from the bottom of the servo (motor included) to the base of the output gear
- the arm screw and the bearing are the ones used for the STLs, see [Bearing and screw](#bearing-and-screw) for the M2.3 servos
- if the cable goes out below the servo, you may have to cut a notch in the frame

Servo list:

| Brand | Models |
|---|---:|
| [MKS](#mks-servo-frames) | 15 |
| [BlueBird](#bluebird-servo-frames) | 32 |
| [KST](#kst-servo-frames) | 30 |
| [Emax](#emax-servo-frames) | 2 |
| [TowerPro](#towerpro-servo-frames) | 1 |
| [KingMax](#kingmax-servo-frames) | 17 |
| [GDW](#gdw-servo-frames) | 5 |

#### MKS servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [MKS-HV70.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [MKS-HS75H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS65K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | none | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | none | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS75K-R.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-DS6100.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HV6130.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [MKS-HBL6625mini.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

#### BlueBird servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | none | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A10H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | none | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A12S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | none | M2 | MR52ZZ (2x5x2.5) | [BlueBird-BMS-A14S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-125WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-115HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A56V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A54H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-M15V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontal | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-207WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BMS-A206V.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ (3x6x2.5) | [BlueBird-BLS-A932.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

#### KST servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X06-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KST-X06H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | none | M2 | MR52ZZ (2x5x2.5) | [KST-X06N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X08-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | none | M2 | MR52ZZ (2x5x2.5) | [KST-X08N-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-X08-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KST-X08H-Plus-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-HS08B-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KST-HS08A-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | none | M2 | MR52ZZ (2x5x2.5) | [KST-A08N.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KST-A08.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KST-A08H.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X08-Pro.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-MINI-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-710-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X10-Mini-Pro-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-X12-508-HV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [KST-A12-S.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KST-A12-610.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 vertical | M3 | MR63ZZ (3x6x2.5) | [KST-X15-1809A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

#### Emax servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [Emax-ES3352.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [Emax-ES08MDII.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

#### TowerPro servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [TowerPro-MG90D-15g.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

#### KingMax servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KingMax-C507.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0512W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0408W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0506W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [KingMax-CLS0309WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0810WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0911W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS0612W.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WH.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontal | M2.5 | 682XZZ (2.5x6x2.6) | [KingMax-CLS2713WV.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

#### GDW servo frames

| Model | Thickness | Width | Height | Gear height | Mounting ears | Arm screw | Bearing | STL files |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 vertical | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-A.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontal | M2 | MR52ZZ (2x5x2.5) | [GDW-DS1906-B.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS190X.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 vertical | M2.5 | 682XZZ (2.5x6x2.6) | [GDW-DS1901C.zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
