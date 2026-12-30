# wing-servo-frame

Wing servo frame - fully parametric - arms/bearing - servo database

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/real/kingmax-cls0911w/pix03.jpg" width="300" alt="servo frame, servorahmen, Kingmax cls0911w, KST x10" align="center" />

<img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p01-assembly.jpg" width="300" alt="wing servo frame" align="center" /><img src="https://github.com/guillaumef/wing-servo-frame/blob/master/assembly/p06-assembly.jpg" width="300" alt="wing servo frame" align="center" />

Videos: [KST X08N](assembly/video_x08n.mp4), [BlueBird BMS-125WV](assembly/video.mp4)

[All animated gifs](GIFSHOW.md)


### Project description

- all servo ear formats
- parametric servo dimensions
- parametric bearing dimensions (like: MR83ZZ -> MR95ZZ ...)
- with or without external bearing (also with parametric bearing dimensions), left/right/both sides
- for horizontal ears, manages ear notch, screws or both
- many options (general thickness, arm clearance, frame round factor, light mode, ...)
- no added height to the servo thickness
- optional box (great for foam core wings)

### Directories/files

- servo-frame.scad : OpenSCAD code and embedded documentation
- configuration.scad : Configuration and constants with embedded documentation
- Makefile : generates the STLs for all known servos
- stls : configurations and previews for each servo in the KB (the STLs are in the [releases](https://github.com/guillaumef/wing-servo-frame/releases))
- FreeCad : FreeCAD macro version, by [ZINKTiti](https://github.com/ZINKTiti), with Ruthex inserts support ([documentation](FreeCad/README.md))
- assembly : pictures and video of the assembly

### Usage

You need OpenSCAD and a text editor.

```
git clone https://github.com/guillaumef/wing-servo-frame.git
```

- Launch OpenSCAD on servo-frame.scad
- Edit the configuration.scad file to fit your needs (OpenSCAD preview can be a bit tricked by the complexity, use F6 to render the final version if necessary)
- Generate the STL
- Print...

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

### STLs

Ready-to-print STLs are available in the
[releases](https://github.com/guillaumef/wing-servo-frame/releases), one zip per servo, in some configurations:
- hollow / solid frame
- bearing: none/left/right/both

The configuration file is provided for each STL.
The bearing size is chosen for the best case scenario per servo: screw as the bearing shaft.

- `make release` generates them locally in `dist/` (needs OpenSCAD and zip, CPU intensive)
- pushing a `vX.Y.Z` tag generates them with GitHub Actions in a draft release
- after adding a servo, run `make syncdoc stlconfs` and commit the result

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

##### Printing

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

### Servo database

If you add new servo dimensions to the list, I will be pleased to include them.
You can provide them via a GitHub issue. Thanks!

Servo list:

- MKS DS6100 / HV6100
- MKS DS75K
- MKS DS75K-N
- MKS HV6130
- BlueBird BMS-125WV / BMS-126WV / BMS-127WV
- BlueBird BMS-207WV
- BlueBird BMS-115HV
- BlueBird BMS-A10S
- BlueBird BMS-A10V
- BlueBird BMS-A10H
- KST X12-508 HV
- KST X10 HV / DS125MG / DS225MG
- KST X10 MINI HV / DS135MG
- KST X10-710 HV / DS145MG
- KST X08 HV
- KST X08H HV
- KST X08N HV
- KST X08 Plus HV
- KST X08H Plus HV
- KST X06 HV
- KST X06H HV
- KST X06N HV
- KST HS08B HV
- KST HS08A HV
- KST A08N
- KST A08
- KST A08H
- KST A12-S / A12-T
- KST A12-610
- KST X10 Pro-A
- KST X10 Pro-B
- KST X10 Mini Pro-A
- KST X10 Mini Pro-B
- KST X08 Pro
- Emax ES3352
- Emax ES08MDII
- TowerPro MG90D 15g
- KingMax CLS0911W / CLS2013W / CLS1011W
- KingMax CLS0612W
- KingMax C507
- KingMax CLS0512W / CLS0912W
- KingMax CLS2713WH
- KingMax CLS2713WV
- KingMax CLS0408W
- KingMax CLS0810WH / CLS0606WH
- KingMax CLS0810WV / CLS0606WV
- GDW DS1906-A
- GDW DS1906-B
