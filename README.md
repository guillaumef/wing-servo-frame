# Wing servo frame: 3D printable servo mounts for RC gliders and airplanes

**English** · [Français](README.fr.md) · [Deutsch](README.de.md)

[![Release](https://img.shields.io/github/v/release/guillaumef/wing-servo-frame)](https://github.com/guillaumef/wing-servo-frame/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/guillaumef/wing-servo-frame/total)](https://github.com/guillaumef/wing-servo-frame/releases)
[![License](https://img.shields.io/github/license/guillaumef/wing-servo-frame)](LICENSE)

<p align="center">
  <img src="assembly/p06-assembly.jpg" width="49%" alt="Wing servo frame with bearing on the BlueBird BMS-125WV servo" />
  <img src="real/bms-125wv/pix02.jpg" width="49%" alt="3D printed hollow wing servo frame with a red aluminium servo arm" />
</p>

**wing-servo-frame** is a free, open source (GPL v3) and fully parametric servo frame (servo mount, servo tray)
for the wings of RC gliders and model airplanes. It holds thin wing servos from **KST, MKS, BlueBird, KingMax, GDW,
Emax and TowerPro**, with an optional **ball bearing** supporting the servo arm shaft.

## Quick start

| 1. Download | 2. Print | 3. Assemble |
|---|---|---|
| Find your servo in the [servo database](#servo-database) and get its zip. Nothing to install. | ABS or Nylon, 100% infill. About one hour. See [Printing](#printing). | One bearing, one longer screw, a few small screws. See [Assembly](#assembly). |

[Why a bearing?](#why-a-bearing) · [Supported servos](#supported-servos) · [Which STL?](#which-stl) · [Bearing and screw](#bearing-and-screw) · [Printing](#printing) · [Assembly](#assembly) · [Customize](#customize) · [Add a servo](#add-a-servo) · [Install in the wing](#install-in-the-wing) · [FAQ](#faq) · [Servo database](#servo-database)

## Why a bearing?

Without support (**A**), the servo output gear carries the arm alone: every load of the pushrod bends it.
With the frame (**B**), a bearing holds the other end of the shaft. The loads go to the frame instead of the servo
gear train and case, which reduces play and flex.

<img src="docs/bearing.svg" width="100%" alt="Servo arm without and with the ball bearing support" />

**1** Servo · **2** Servo arm · **3** Longer arm screw · **4** Printed bearing shaft · **5** Ball bearing · **6** Printed frame · **7** Pushrod load

- **no added height**: an 8 mm servo stays 8 mm thick, even with an 8 mm bearing
- bearing on the left, on the right, on both sides, or no bearing
- solid or hollow (lighter) frame, with an optional box (great for foam core wings)

## Supported servos

Pick a brand to jump to its servos and download links.

<!-- summary:start (make syncdoc) -->
| Brand | Models | Thickness |
|---|---:|---:|
| **[MKS](#mks-servo-frames)** | 15 | 7 - 10 mm |
| **[BlueBird](#bluebird-servo-frames)** | 32 | 8 - 15 mm |
| **[KST](#kst-servo-frames)** | 30 | 7 - 15 mm |
| **[Emax](#emax-servo-frames)** | 2 | 9.3 - 11.8 mm |
| **[TowerPro](#towerpro-servo-frames)** | 1 | 12 mm |
| **[KingMax](#kingmax-servo-frames)** | 17 | 8 - 12 mm |
| **[GDW](#gdw-servo-frames)** | 5 | 8 - 10 mm |
<!-- summary:end -->

All the mounting ear formats are supported (front view, then top view):

<img src="docs/servo-ears.svg" width="100%" alt="Servo ear formats: none, 2 horizontal, 2 vertical, 3 vertical" />

| Format | Ears | Example |
|:---:|---|---|
| 0 | none | KST X08N |
| 1 | 2 horizontal | BlueBird BMS-125WV |
| 2 | 2 vertical | KST X08H |
| 3 | 3 vertical | KST X10 |

## Which STL?

Each zip of the [releases](https://github.com/guillaumef/wing-servo-frame/releases) contains 8 STLs and their configuration files. Each STL holds all the parts to print. Choose the frame and the bearing side:

| Solid, no bearing | Solid, bearing on the right | Hollow, bearing on both sides |
|:---:|:---:|:---:|
| <img src="stls/KST-X10-HV/solid_nobearing.gif" width="250" alt="KST X10: Solid, no bearing" /> | <img src="stls/KST-X10-HV/solid_bearingRight_2.5x6x2.6.gif" width="250" alt="KST X10: Solid, bearing on the right" /> | <img src="stls/KST-X10-HV/hollow_bearingLR_2.5x6x2.6.gif" width="250" alt="KST X10: Hollow, bearing on both sides" /> |

How to read a file name: `solid_bearingRight_2.5x6x2.6.stl`

| Part | Meaning |
|---|---|
| `solid` | `solid` frame, or `hollow`: lighter, and the holes probably help the glue |
| `bearingRight` | bearing side: `Right`, `Left`, `LR` for both, or `nobearing` |
| `2.5x6x2.6` | bearing size in mm: inside diameter x outside diameter x thickness |

> [!TIP]
> Right and left are given with the frame lying flat, the servo on top of it and the output gear pointing away from you. If you hesitate, `LR` works on both sides.

[All animated previews](GIFSHOW.md)

## Bearing and screw

The arm screw is replaced with a longer one, which also carries the bearing. These parts are easy to find, reusable and
far more cost-effective than commercial products and their proprietary arm screws.

| Arm screw | Bearing | Size (mm) | Bearing shaft |
|---|---|---|---|
| M2 | MR52ZZ | 2 x 5 x 2.5 | the screw itself |
| M2.5 | 682XZZ | 2.5 x 6 x 2.6 | the screw itself |
| M3 | MR63ZZ | 3 x 6 x 2.5 | the screw itself |
| M2, M2.5 or M3 | MR85ZZ | 5 x 8 x 2.5 | printed |

For the provided STLs, the threaded length is usually 12 to 13.5 mm; a longer screw can be cut. Also take small wood
screws (classic micro servo screws): 2 for the bearing lock, and 2 for the ear supports with horizontal ears.

The bearings cost about $2 for 10 pcs, $8 for 50 pcs (aliexpress).

> [!IMPORTANT]
> **Servos sold with an M2.3 screw (KST X10, KingMax CLS0911W, ...)**<br>M2.3 screws are hard to find. Rethread the output gear to M2.5 with a tap set (about $5): you get a strong M2.5 with 3.5 mm depth. The tables show these servos as M2.5.

<details>
<summary><b>More about the bearing shaft and the screw length</b></summary>

The scad file computes the space between the arm and the frame, and generates the bearing shaft, except in two cases:

- the screw diameter equals the bearing internal diameter: the screw is the bearing shaft
- the screw head diameter equals the bearing internal diameter: the screw head is the bearing shaft

The OpenSCAD console gives the screw length for your settings (tune it with `frame_arm_clearance`):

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

## Printing

| Setting | Value |
|---|---|
| Material | ABS or Nylon |
| Infill | 100% |
| Layer height | small is better, 0.1 mm for a good quality |
| Time | about one hour per frame on an Ultimaker 2 |

## Assembly

<table>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p01-assembly.jpg" width="100%" alt="The parts" /><br><b>1. The parts</b><br>Servo, arm, frame, ear supports, bearing lock, printed shaft, bearing, longer screw and 4 small screws.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p02-assembly.jpg" width="100%" alt="The axle" /><br><b>2. The axle</b><br>Slide the bearing, then the printed shaft on the longer screw.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p03-assembly.jpg" width="100%" alt="The arm" /><br><b>3. The arm</b><br>Screw the arm on the servo with this axle.</td>
</tr>
<tr>
<td width="33%" align="center" valign="top"><img src="assembly/p04-assembly.jpg" width="100%" alt="The ear supports" /><br><b>4. The ear supports</b><br>Horizontal ears only: put the two printed supports in the ears.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p05-assembly.jpg" width="100%" alt="The frame" /><br><b>5. The frame</b><br>Drop the servo in the frame, the bearing in its seat.</td>
<td width="33%" align="center" valign="top"><img src="assembly/p06-assembly.jpg" width="100%" alt="The lock" /><br><b>6. The lock</b><br>Put the lock over the bearing and tighten the small screws.</td>
</tr>
</table>

The pictures show a BlueBird BMS-125WV (horizontal ears). Videos: [BlueBird BMS-125WV](assembly/video.mp4), [KST X08N](assembly/video_x08n.mp4)

## Customize

The STLs do not fit your arm, your bearing or your wing? Change the parameters and generate your own frame.

**With OpenSCAD**

1. `git clone https://github.com/guillaumef/wing-servo-frame.git`
2. Open `servo-frame.scad` in [OpenSCAD](https://openscad.org/)
3. Edit `configuration.scad`: each parameter is documented in the file
4. Press F6 to render, then export the STL

| Parameter | Effect |
|---|---|
| `servo_id` | servo, from the database |
| `bearing_id` | bearing, from the list in the file |
| `with_bearing` | 0: none, 1: right, 2: left, 3: both |
| `frame_mode_light` | 0: solid frame, 1: hollow frame |
| `frame_thickness` | thickness of the frame |
| `frame_extra_width` | extra width around the servo, for the glue |
| `frame_arm_clearance` | space for the arm, sets the screw length |
| `ear_support_screw` | horizontal ears: notch, screws, both or none |
| `with_boxed` | 1: add a box around the frame |

**With FreeCAD**: use the [macro](FreeCad/README.md) by [ZINKTiti](https://github.com/ZINKTiti). All the settings are in a
spreadsheet, and it supports the Ruthex threaded inserts.

<details>
<summary><b>Files of the repository and generation of all the STLs</b></summary>

- `servo-frame.scad`: OpenSCAD code, servo and bearing databases
- `configuration.scad`: all the parameters
- `stls/`: configurations and previews of each servo (the STLs are in the [releases](https://github.com/guillaumef/wing-servo-frame/releases))
- `FreeCad/`: FreeCAD macro and its documentation
- `assembly/`, `real/`: pictures, videos and real builds
- `make release`: generates all the STLs in `dist/` (needs OpenSCAD and zip, CPU intensive)
- `make syncdoc stlconfs`: updates the documentation and the configurations after adding a servo
- pushing a `vX.Y.Z` tag generates the STLs with GitHub Actions in a draft release

</details>

## Add a servo

Take a caliper, or the manufacturer drawing, and note these 13 dimensions (mm). The two drawings on the right show the
top view and a servo with horizontal ears.

<img src="docs/servo-dimensions.svg" width="100%" alt="How to measure a servo for the wing servo frame: dimensions A to M" />

|  | Dimension |
|:---:|---|
| **A** | body height, from the bottom to the base of the gear (motor included if it sticks out) |
| **B** | body width, without the ears |
| **C** | body thickness |
| **D** | bottom of the servo to the bottom of the ears |
| **E** | center of the gear to the nearest side |
| **F** | gear height |
| **G** | ear thickness |
| **H** | ear width |
| **I** | ear height (vertical ears) |
| **J** | width of the bottom ear (3 vertical ears); otherwise height of the back notch for a motor sticking out, or 0 |
| **K** | ear hole diameter, negative if it is a notch |
| **L** | bottom of the servo to the bottom of the cable |
| **M** | diameter of the arm screw |

Then add a line to `servo-frame.scad`, at the end of the brand block, starting with the ear format (0 to 3). The comment
above it matters: `Servo #brand,index`, with the next free index.

```
/* Servo #2,1   - KST X10 HV                                                      */
/*  ears   A     B     C     D     E     F     G     H     I     J     K     L     M */
 ,[ 3, 35.5,   30,   10, 27.5,  6.6,  3.3,  1.8,    6,    8, 10.1,    3, 14.5,  2.5 ]
```

Run `make syncdoc stlconfs` (needs OpenSCAD) and open a pull request, or simply post the dimensions in a [GitHub issue](https://github.com/guillaumef/wing-servo-frame/issues):
I will be pleased to add your servo.

## Install in the wing

1. On carbon or fiberglass, roughen the surfaces with coarse sandpaper and clean them with acetone.
2. Glue the frame on the wing skin.
3. Use a thread-locking fluid on the arm screw.
4. Add a strap (fiberglass or carbon, 1 to 2 mm) between the wing top skin and the servo or its frame.

> [!WARNING]
> Never use acetone on ABS.

<details>
<summary><b>Why a strap? The advice of the Aeroic Schwing instructions</b></summary>

> This all ensures a rigidly held servo. Servos that pop off do so because of flex in the skins. Doing it this way there's
> a lot of gluing area and no flex so the servo cannot pop off. A weak glue joint with an unprepared servo is perfectly
> adequate. The servo is held on the top skin, bottom skin and the head is held by the bearing housing which itself is
> bonded to both skins!
>
> To remove just cut the strap, unbolt the shaft and twist the servo. It pops out clean! But most of the time it may be you
> just need to replace the arm. Then it's even easier as you just unbolt the shaft and leave the servo in situ.

</details>

## FAQ

### Which servos are supported?

Wing servos from 7 mm to 15 mm thick: KST, MKS, BlueBird, KingMax and GDW, plus some Emax and TowerPro. See the [servo database](#servo-database).

### Does the frame make the servo installation thicker?

No, it adds no height to the servo thickness.

### Do I need OpenSCAD or FreeCAD?

No, the STLs of the [releases](https://github.com/guillaumef/wing-servo-frame/releases) are ready to print. You need one of them only to change the dimensions or the options.

### Why add a bearing to a wing servo?

It holds the other end of the arm shaft: less play and flex, and the loads go to the frame. See [Why a bearing?](#why-a-bearing).

### Which material should I use?

ABS or Nylon with 100% infill. See [Printing](#printing).

### Can I use the frame without a bearing?

Yes, take the `nobearing` STLs.

### My servo is not in the list, what can I do?

Compare its dimensions with the tables: many servos share the same case. Otherwise, [add it](#add-a-servo).

## Servo database

> [!NOTE]
> Some entries come from the manufacturer drawings and have not been tested on a real servo: check the dimensions with a caliper before printing. Feedback is welcome.

- Dimensions in mm, one row per model. Models with the same case share the same STLs.
- **Height**: from the bottom of the servo (motor included) to the base of the gear. **Gear**: gear height.
- **Screw** and **bearing**: the ones used for the STLs, see [Bearing and screw](#bearing-and-screw).
- If the cable goes out below the servo, you may have to cut a notch in the frame.

<!-- tables:start (make syncdoc) -->
### MKS servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **HV70** | 7 | 20.95 | 16.7 | 2.95 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV70.zip) |
| **HS75** | 7.5 | 23.75 | 16.1 | 3.4 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75.zip) |
| **HS75H** | 7.5 | 23.75 | 16.1 | 3.1 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HS75H.zip) |
| **DS65K** | 8.5 | 22 | 20.05 | 3.8 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS65K.zip) |
| **DS75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **HV75K** | 9 | 23 | 16.7 | 3.35 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K.zip) |
| **DS75K-N** | 9 | 23 | 16.7 | 3.35 | none | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **HV75K-N** | 9 | 23 | 16.7 | 3.35 | none | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-N.zip) |
| **DS75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **HV75K-R** | 9 | 24.25 | 16.7 | 3.35 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS75K-R.zip) |
| **DS6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6100** | 10 | 22.5 | 20 | 4.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-DS6100.zip) |
| **HV6130** | 10 | 30 | 29.5 | 2.8 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HV6130.zip) |
| **HBL6625** | 10 | 30 | 35.5 | 3.5 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625.zip) |
| **HBL6625mini** | 10 | 30 | 30.5 | 3.5 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/MKS-HBL6625mini.zip) |

### BlueBird servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **BMS-A10S** | 8 | 22 | 21 | 3.45 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10S.zip) |
| **BMS-A10V** | 8 | 22 | 21 | 3.45 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10V.zip) |
| **BMS-A10H** | 8 | 22 | 21 | 3.45 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A10H.zip) |
| **BMS-A12H** | 8 | 22 | 22.3 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12H.zip) |
| **BMS-A12V** | 8 | 22 | 22.3 | 2.9 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12V.zip) |
| **BMS-A12S** | 8 | 22 | 22.3 | 2.9 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A12S.zip) |
| **BMS-A14H** | 8 | 22 | 28.15 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14H.zip) |
| **BMS-A14V** | 8 | 22 | 28.15 | 2.9 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14V.zip) |
| **BMS-A14S** | 8 | 22 | 28.15 | 2.9 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A14S.zip) |
| **BMS-125WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-126WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-127WV** | 10 | 23.2 | 20 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-125WV.zip) |
| **BMS-115HV** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-115WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-116WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-117WV+** | 10 | 23.2 | 20 | 3.8 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-115HV.zip) |
| **BMS-A56V** | 10 | 30 | 34.5 | 4 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-M56V** | 10 | 30 | 34.5 | 4 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A56V.zip) |
| **BMS-A54H** | 10 | 30 | 29.6 | 4.1 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A54H.zip) |
| **BMS-M15V** | 10 | 23.2 | 21.1 | 4 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-M15V.zip) |
| **BMS-207WV** | 12 | 23 | 27.5 | 3.8 | 2 horizontal | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-207WV.zip) |
| **BMS-A206V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BMS-A207V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A208V+** | 12 | 23 | 27.25 | 4 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BMS-A206V.zip) |
| **BLS-A932+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-A933+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A922+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-A923+** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93TV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BLS-M93SV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92TV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |
| **BMS-M92SV** | 15 | 35.5 | 30 | 4.1 | 2 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/BlueBird-BLS-A932.zip) |

### KST servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **X06 HV** | 7 | 20 | 16.6 | 2.7 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06-HV.zip) |
| **X06H HV** | 7 | 20 | 16.6 | 2.7 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06H-HV.zip) |
| **X06N HV** | 7 | 20 | 16.6 | 2.7 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X06N-HV.zip) |
| **X08 HV** | 8 | 23.5 | 21 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-HV.zip) |
| **X08H HV** | 8 | 23.5 | 21 | 2.9 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-HV.zip) |
| **X08N HV** | 8 | 23.5 | 21 | 2.9 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08N-HV.zip) |
| **X08 Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Plus-HV.zip) |
| **X08H Plus HV** | 8 | 23.5 | 27.3 | 2.9 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08H-Plus-HV.zip) |
| **HS08B HV** | 8 | 23.5 | 25.3 | 3.2 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08B-HV.zip) |
| **HS08A HV** | 8 | 23.5 | 25.3 | 3.2 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-HS08A-HV.zip) |
| **A08N** | 8 | 23.5 | 19 | 2.7 | none | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08N.zip) |
| **A08** | 8 | 23.5 | 19 | 2.7 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08.zip) |
| **A08H** | 8 | 23.5 | 19 | 2.7 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A08H.zip) |
| **X08 Pro** | 8 | 24 | 34 | 3.5 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X08-Pro.zip) |
| **X10 HV** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS125MG** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **DS225MG** | 10 | 30 | 35.5 | 3.3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-HV.zip) |
| **X10 MINI HV** | 10 | 30 | 29.6 | 3.3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **DS135MG** | 10 | 30 | 29.6 | 3.3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-MINI-HV.zip) |
| **X10-710 HV** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **DS145MG** | 10 | 30 | 29.6 | 3.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-710-HV.zip) |
| **X10 Pro-A** | 10 | 30 | 33.5 | 3.5 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-A.zip) |
| **X10 Pro-B** | 10 | 30 | 33.5 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Pro-B.zip) |
| **X10 Mini Pro-A** | 10 | 30 | 28.5 | 3.5 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-A.zip) |
| **X10 Mini Pro-B** | 10 | 30 | 28 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X10-Mini-Pro-B.zip) |
| **X12-508 HV** | 12 | 23 | 26.6 | 3.5 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X12-508-HV.zip) |
| **A12-S** | 12 | 30 | 35.5 | 4 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-T** | 12 | 30 | 35.5 | 4 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-S.zip) |
| **A12-610** | 12 | 23 | 27 | 4 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-A12-610.zip) |
| **X15-1809A** | 15 | 35.5 | 36.5 | 4 | 3 vertical | M3 | MR63ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KST-X15-1809A.zip) |

### Emax servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **ES3352** | 9.3 | 23.17 | 25.88 | 3.4 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES3352.zip) |
| **ES08MDII** | 11.8 | 23.85 | 24 | 3.4 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/Emax-ES08MDII.zip) |

### TowerPro servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **MG90D 15g** | 12 | 22.6 | 28.5 | 4 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/TowerPro-MG90D-15g.zip) |

### KingMax servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **C507** | 8 | 23.5 | 23.4 | 2.7 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-C507.zip) |
| **CLS0512W** | 8 | 25 | 34.25 | 3.6 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0912W** | 8 | 25 | 34.25 | 3.6 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0512W.zip) |
| **CLS0408W** | 8 | 25 | 24.8 | 3.2 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0408W.zip) |
| **CLS0506W** | 8 | 23.5 | 24 | 3.2 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0506W.zip) |
| **CLS0309WH** | 8 | 23.5 | 22.2 | 3.1 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WH.zip) |
| **CLS0309WV** | 8 | 23.5 | 22.3 | 3.1 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0309WV.zip) |
| **CLS0810WH** | 8.5 | 24 | 27 | 4.3 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0606WH** | 8.5 | 24 | 27 | 4.3 | 2 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WH.zip) |
| **CLS0810WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0606WV** | 8.5 | 24 | 27 | 4.3 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0810WV.zip) |
| **CLS0911W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS2013W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS1011W** | 10 | 30 | 35.5 | 3.2 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0911W.zip) |
| **CLS0612W** | 10 | 30 | 30 | 3.2 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS0612W.zip) |
| **CLS2713WH** | 12 | 30 | 35.2 | 3.7 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WH.zip) |
| **CLS2713WV** | 12 | 30 | 35.2 | 3.7 | 2 horizontal | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/KingMax-CLS2713WV.zip) |

### GDW servo frames

| Model | Thickness | Width | Height | Gear | Ears | Screw | Bearing | STL |
|---|---:|---:|---:|---:|---|---|---|---|
| **DS1906-A** | 8 | 23.5 | 23.5 | 3.2 | 2 vertical | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-A.zip) |
| **DS1906-B** | 8 | 23.5 | 23.5 | 3.2 | 2 horizontal | M2 | MR52ZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1906-B.zip) |
| **DS190X** | 10 | 30 | 35.7 | 3.5 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS190C** | 10 | 30 | 35.7 | 3.5 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS190X.zip) |
| **DS1901C** | 10 | 30 | 29.5 | 3 | 3 vertical | M2.5 | 682XZZ | [zip](https://github.com/guillaumef/wing-servo-frame/releases/latest/download/GDW-DS1901C.zip) |
<!-- tables:end -->

[Back to the brands](#supported-servos)
