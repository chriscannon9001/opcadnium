<p align="center">
<img src="pics/opcadnium_Logo.png" alt="opcadnium logo">
</p>

<h1 align="center"> opcadnium </h1>

<p align="center">
<img src="pics/real_cagemount_example.jpg" alt="Real example of 3d printed cage mounts" width="450">
</p>
<p align="center">
<img src="pics/real_breadboard_example.jpg" alt="Real example of 3d printed cage mounts" width="450">
</p>
<p align="center">
<img src="pics/real_integratingsphere_example.jpg" alt="Real example of 3d printed integrating sphere" width="450">
</p>


Library of 3d-printable opto-mechanics, with quick parametric customizers.

(Formerly known as OptoSCAD.)

Plastic is always going to be second-rate for opto-mech, but it actually can do many jobs so long it's not expected to carry too heavy a load or meet interferometer precision.

This project is about opto-mech as fast, cheap, and customizable as it can reasonably be.

<!--TOC-->

- [Getting Started](#getting-started)
  - [Installation](#installation)
  - [Shop Requirements](#shop-requirements)
  - [Customizer Screenshots](#customizer-screenshots)
  - [Customizer Animation](#customizer-animation)
  - [Usage: main catalog](#usage-main-catalog)
  - [Calibration](#calibration)
  - [Filaments](#filaments)
- [Project Status](#project-status)
- [Usage: Hardware Library](#usage-hardware-library)
  - [More hardware lib demo](#more-hardware-lib-demo)
  - [Low Level Function and Module Reference](#low-level-function-and-module-reference)
    - [Hardware sizing](#hardware-sizing)
      - [Functions](#functions)
  - [Hardware pockets and vitamins](#hardware-pockets-and-vitamins)
    - [General geometry utilities (mainly internal use)](#general-geometry-utilities-mainly-internal-use)
    - [Socket-head-cap screws (SHC)](#socket-head-cap-screws-shc)
    - [Button-head-cap screws (BHC)](#button-head-cap-screws-bhc)
    - [Flat-head screws](#flat-head-screws)
    - [Tapped screws](#tapped-screws)
    - [Hex nuts and hex-head screws](#hex-nuts-and-hex-head-screws)
    - [Square nuts](#square-nuts)
    - [Custom pockets](#custom-pockets)
    - [Type-selected Screw Modules](#type-selected-screw-modules)
  - [High-level Module Reference](#high-level-module-reference)
    - [Collar clamps](#collar-clamps)
    - [Thumb knobs](#thumb-knobs)
    - [Adjusters](#adjusters)
    - [Precision bores and optical mounts](#precision-bores-and-optical-mounts)
    - [Cage systems](#cage-systems)
    - [Other Misc](#other-misc)
- [Flexure Module Reference](#flexure-module-reference)
  - [Rotation flexures](#rotation-flexures)
  - [Translation flexures](#translation-flexures)
  - [Integrated spring adjusters](#integrated-spring-adjusters)
  - [Notes on clearances](#notes-on-clearances)

<!--TOC-->

# Getting Started

## Installation

Install OpenSCAD, find your libraries folder.

Clone opcadnium from git into OpenSCAD's libraries folder. Same goes for dependencies:

* NopSCADlib [https://github.com/nophead/NopSCADlib](https://github.com/nophead/NopSCADlib) (esp. used to render springs).
* BOSL2 [https://github.com/BelfrySCAD/BOSL2](https://github.com/BelfrySCAD/BOSL2) (esp. used to parse custom size strings)
* MCAD is builtin for OpenSCAD 2021 but not the latest versions [https://github.com/openscad/MCAD](https://github.com/openscad/MCAD/)

**Compatibility note**

Since opcadnium depends on BOSL2, currently opcadnium also needs to favor ```include <...>``` over ```use <...>``` (and anything inheriting from opcadnium/hw.scad). Refer to [BOSL2 Issue 1203](https://github.com/BelfrySCAD/BOSL2/issues/1203). I find the underlying issues not so clearly documented so I won't try to paraphrase here... but I hope someday to find a better resolution.

## Shop Requirements

* 3d Printer
* harware
    * general: stock of screws and nuts (e.g. M3, M4, M6)
    * for cages: quantity of M3x6 setscrews and M3 square-nuts (best cage setscrew)
    * for post holders: thumb-screws M5x12 to M5x20
    * for actuators: springs (e.g. 6x20x.4mm and 8x20x.8mm)
    * for actuators: SHC M3x16, M3x20, M3x25
* (optional) heat gun (helps clean up stringing if optical surfaces are sensitive)
* (optional) chop saw for posts and cage rods
* (optional) metal stock, e.g. 6mm dia rod (for cages) and 12.7mm dia rod or tubes (for posts)
* (optional) drill press and taps, i.e. for threading solid rod posts (not required)

## Customizer Screenshots

![Cage Plate customizer screenshot](pics/opcadnium_cage_plate.png)

![Mirror Mount customizer screenshot](pics/opcadnium_mirror_mount.png)

## Customizer Animation

![Cage Plate customizer animation](pics/cage_animated1.gif)

## Usage: main catalog

The folder opcadnium/render has .stl files ready to open in a slicer or CAD, populated with some common variants.

See below under Project status to find links to Thingiverse, which offers 3d views of the same rendered .stl files.

Load a customizer from opcadnium/cust/*.scad in OpenSCAD to start customizing a design.

***Catalog Table***

| Customizer                    |Post|Cage| Notes | Offsite Link |
|-------------------------------|----|----|-------|--------------|
| cust/Adapter Plates.scad        |   |   |       | |
| cust/Adapter Right Angle.scad   |   |   |       | |
| cust/Adapter Plate to Tube, Clamp.scad| | | untested | |
| cust/Adapter Plate to Tube, Setscrew.scad| | |  | |
| cust/Post Holders.scad          | X |   |       | [thingiverse](https://www.thingiverse.com/thing:7243131) |
| cust/Post Right Angle Clamp.scad| X |   | untested | |
| cust/Post Right Angle Strenght.scad| X | | | |
| cust/Cage Plate.scad            | X | X |  | [thingiverse](https://www.thingiverse.com/thing:7243140) |
| cust/Cage Dropin.scad           |   | X |  |  |
| cust/Cage Baffle.scad           |   | X |  |  |
| cust/Cage to Internal Thread.scad|  | X |  |  |
| cust/Fixed Mount Prism Cage.scad|   | X |  | [thingiverse](https://www.thingiverse.com/thing:7243140) |
| cust/Mirror Mount.scad          | X | X | also on HeNe | [thingiverse](https://www.thingiverse.com/thing:7243140) |
| cust/Lens Mount, Focal.scad     | X | X |  | |
| cust/Lens Mount, XY.scad        |   |   | in planning | |
| cust/Integrating Sphere.scad    | X | X |  | |

## Calibration

Many printers can probably start printing and the default margins will work.

But it's a good idea to print a copy of our calibration check and make sure the screws/nuts you intend to use fit properly in the pockets.

![Screenshot of calibration check](pics/calibration_check.png "calibration")

## Filaments

***Ranked by creep:***

* PLA (highest creep)
* PETG
* ASA, ABS
* PC (lowest creep)

Coincidentally or not, that's the same as sorting by increasing glass transition temperature Tg.

(Where does PA belong, perhaps between PETG and ASA?)

Some say composite filaments are more stable but my impression is the effect of filament filler is rather weak; PA-CF has higher creep and is also softer than PC, though it may be tougher in other ways.

---

# Project Status

Bringing every form of opto-mech into the project would be ambitious.

The primary next step is benchmark testing. Plastic is imperfect for opto-mech, sure, but ideally prospective users would have some benchmark data to look at.

***Planned Features:***

| Phase | Progress | Missing Features |
|---|---|--|
|1.a. Manual Stages | 75% | mirror retainer clips, XY lens mount |
|1.b. Manual Stage Benchmarks| 0% | test beds, testing, reports |
|2.a. Motorized Stages | 0% | ... |
|2.b. Motorized Stage Benchmarks | 0% | ... |

---

# Usage: Hardware Library

All the features used in the customizers are in opcadnium's library.

* [low level] Form negatives (pockets) for trapping nuts, counterboring screws, and allow the end user to swap imperial and metric. There are other hardware libraries out there already, but opcadnium mainly relies on its own internal hardware library.
* [higher level] Form screw/spring adjuster sets, collar clamps, and more
* With 3d printing in mind.

Here is a brief demo snippet.

```
include <opcadnium/hw.scad>

$fa=2;
$fs=.2;

// SHC and hex nut with pockets
translate([0, -7, 0]) {
    %neg_hex("M3", 1.0, sink=5, capture=true, minor_access=5);
    vit_hex("M3", 1, TLshaft=8);
}
translate([0, -7, -6]) rotate([180, 0, 0]) {
    %neg_SHC("M3", 1.0, sink=3);
    vit_SHC("M3", 1);
}

// spring/screw adjuster with SHC and hex nut
// springspec - ["name", OD, wire, free-length, N-coils, isclosed, isflat, 2nd-OD, color]
spring = ["6x20", 6, .4, 20, 12, 1, 0, 0, "red"];
translate([0, 7, 0]) {
    %neg_adjuster_screwnutspring("M3", spring, l_compressed=6, washer=true, typehead=0, typenut=2, overhead=4);
    vit_adjuster_screwnutspring("M3", spring, l_compressed=6, washer=true, typehead=0, typenut=2);
}
```

![opcadnium demo_brief preview](pics/opcadnium_demo_brief_preview.png)

## More hardware lib demo

Goto the folder opscadnium/demo and open the demo files in OpenSCAD to see demonstrations in more detail.

## Low Level Function and Module Reference

Load the library using:

```openscad
include <opcadnium/hw.scad>
```

### Hardware sizing

The library maintains dimensional specifications for common metric and imperial fasteners. A size string identifies the hardware, for example `"M3"`, `"M4"`, `"I6"`, or `"I1/4"`.

Standard sizes currently include M2, M2.5, M3, M4, M5, M6, M8, I2, I4, I6, I8, I10, and I1/4.

Size strings can be overridden using a custom format: `"cust[shaft]x[diameter]x[thickness]"`, for example `"cust3x7x2"`. The resulting specification applies the supplied diameter and thickness to all head and nut geometries.

The way this is implemented allows the final end-user to override with custom sizes even if the designer didn't foresee such a need. The option is there whether the customizer says so or not.

#### Functions

**`hw_getspec(size)`**

Returns the dimensional specification array for a hardware size.

- `size` — Hardware size string or custom specification string.

The returned array has the following structure:

`[key, shaft, washer, hex, SHC, BHC, square, flathead]`

The washer, hex, SHC, BHC, and square entries are arrays of `[diameter, thickness]`. Hex and square diameters are their minor dimensions.

**`cust_spec(size)`**

Parses a custom hardware specification string.

- `size` — Custom specification in the format `"cust[shaft]x[diameter]x[thickness]"`.

Returns a specification array compatible with the hw_getspec, and is also autmatically called internal to hw_getspec when needed.

**Specification accessors**

The following functions extract individual dimensions from a specification array returned by `hw_getspec()` or `cust_spec()`.

- `hw_shaft(spec)` — Returns the nominal shaft diameter.
- `hw_washer(spec)` — Returns `[outside diameter, thickness]` of the washer.
- `hw_hex(spec)` — Returns `[minor diameter, thickness]` of the hex nut.
- `hw_shc(spec)` — Returns `[outside diameter, thickness]` of the socket-head-cap screw.
- `hw_bhc(spec)` — Returns `[outside diameter, thickness]` of the button-head-cap screw.
- `hw_squ(spec)` — Returns `[minor diameter, thickness]` of the square nut.
- `hw_flathead(spec)` — Returns the flat-head screw diameter.
- `hw_envelope(spec)` — Returns `[maximum diameter, maximum thickness]` across the available washer, head, and nut dimensions.

All accessor functions accept:

- `spec` — Hardware specification array.

## Hardware pockets and vitamins

neg_ modules indicated negative geometry is intended for use in Boolean subtraction. vit_ modules inticate positive geometry for vitamins.

The origin convention for most pocket modules is at the bottom of the shaft, with the shaft extending in the positive Z direction and the head or nut above it. Not really the bottom of the shaft but where the shaft intersects the bottom of the body it is cut from.

### General geometry utilities (mainly internal use)

**`xslotify(width)`**

Applies an X-axis slot to child geometry using a hull operation. Because it's a hull operation it often needs to be applied to sub-components.

- `width` — Distance between the two hull positions. A value of zero or less passes the child geometry through unchanged.
- `children()` — Geometry to slot.

**`yslotify(width)`**

Applies a Y-axis slot to child geometry using a hull operation. Because it's a hull operation it often needs to be applied to sub-components.

- `width` — Distance between the two hull positions. A value of zero or less passes the child geometry through unchanged.
- `children()` — Geometry to slot.

**`stance_cone(chamfer, bore, Lshaft)`**

Creates a conical relief around a screw bore to increase the diameter of the load footprint of a fastener.

- `chamfer` — Radial chamfer size.
- `bore` — Nominal bore diameter.
- `Lshaft` — Shaft bore depth, which limits the chamfer height.

A value of zero or less for `chamfer` produces no geometry.

**`access_slot(length, w1, angle, height)`**

Creates a tapered rectangular access slot.

- `length` — Slot length.
- `w1` — Width at the narrow end.
- `angle` — Full included expansion angle in degrees.
- `height` — Extrusion height.

The slot expands linearly from `w1` to `w1 + 2*length*tan(angle/2)`.

### Socket-head-cap screws (SHC)

![Example 3d view of SHC module](pics/module_SHC.png "SHC")

**`neg_SHC(size, Lshaft, sink=0, plate=0, washer=false, slot=0, stancecone=0, margins=def_margins)`**

Generates a counterbore and shaft clearance for a socket-head-cap screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head, measured from the pocket origin.
- `sink` — Additional counterbore depth beyond the head and applicable washer thickness. A negative value specifies the total counterbore depth instead.
- `plate` — Optional total material thickness occupied by the shaft and counterbore. When greater than `Lshaft`, this determines the counterbore depth.
- `washer` — If true, increases the counterbore diameter and depth to accommodate a washer.
- `slot` — X-axis slot width. Zero disables slotting.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft, head, and washer dimensions.

**`vit_SHC(size, Lshaft, washer=false, TLshaft=0)`**

Generates positive geometry representing a socket-head-cap screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head.
- `washer` — If true, includes a washer beneath the screw head.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.

### Button-head-cap screws (BHC)

![Example 3d view of BHC modules](pics/module_BHC.png "BHC")

**`neg_BHC(size, Lshaft, sink=0, plate=0, washer=false, slot=0, stancecone=0, margins=def_margins)`**

Generates a counterbore and shaft clearance for a button-head-cap screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head.
- `sink` — Additional counterbore depth beyond the head and applicable washer thickness. A negative value specifies the total counterbore depth instead.
- `plate` — Optional total material thickness occupied by the shaft and counterbore. When greater than `Lshaft`, this determines the counterbore depth.
- `washer` — If true, increases the counterbore diameter and depth to accommodate a washer.
- `slot` — X-axis slot width. Zero disables slotting.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft, head, and washer dimensions.

**`vit_BHC(size, Lshaft, washer=false, TLshaft=0)`**

Generates positive geometry representing a button-head-cap screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head.
- `washer` — If true, includes a washer beneath the screw head.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.

### Flat-head screws

![Example 3d view of flathead modules](pics/module_flathead.png "flathead")

**`neg_flathead(size, Lshaft, sink=0, plate=0, slot=0, stancecone=0, margins=def_margins)`**

Generates a countersunk pocket for a flat-head screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head.
- `sink` — Additional cylindrical clearance depth above the countersunk head. The absolute value is used.
- `plate` — Optional total material thickness occupied by the shaft and pocket. When greater than zero, determines the additional depth as `plate-Lshaft`.
- `slot` — X-axis slot width. Zero disables slotting.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft and head dimensions.

**`vit_flathead(size, Lshaft, TLshaft=0)`**

Generates positive geometry representing a flat-head screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the head.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.

### Tapped screws

![Example 3d View of tapped modules](pics/module_tapped.png "tapped")

**`neg_tapped(size, Lshaft, stancecone=0, rel_thread=0.15)`**

Generates a reduced-diameter bore for a tapped or self-tapping screw.

- `size` — Hardware size string.
- `Lshaft` — Bore depth.
- `stancecone` — Radial size of the conical relief around the bore.
- `rel_thread` — Relative reduction in shaft diameter. The resulting bore diameter is `shaft * (1-rel_thread)`.

**`vit_tapped(size, Lshaft, TLshaft=0)`**

Generates positive geometry representing a tapped screw shaft.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the origin.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.

### Hex nuts and hex-head screws

![Example 3d View of hex nut modules](pics/module_hex.png "hex_nut")

**`neg_hex(size, Lshaft, sink=0, plate=0, capture=false, slot=0, minor_access=0, major_access=0, access_draft=12, stancecone=0, margins=def_margins)`**

Generates a hexagonal pocket for a nut or hex-head fastener.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the hex pocket.
- `sink` — Additional pocket depth beyond the nut thickness. A negative value overrides the pocket thickness instead of adding to it.
- `plate` — Optional total material thickness occupied by the shaft and pocket. When greater than `Lshaft`, determines the pocket depth.
- `capture` — If true, extends the shaft clearance above the nut pocket to facilitate captured-nut printing.
- `slot` — X-axis slot width. Zero disables slotting.
- `minor_access` — Length of an access slot aligned with the minor dimension of the hex. Useful for inserting a nut after printing.
- `major_access` — Length of an access slot aligned with the major dimension of the hex.
- `access_draft` — Full included expansion angle of the access slot, in degrees.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft and nut dimensions.

When both access dimensions are supplied, `minor_access` takes precedence.

**`vit_hex(size, Lshaft, TLshaft=0)`**

Generates positive geometry representing a hex nut or hex-head screw.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the hex.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.

### Square nuts

![Example 3d view of square nut modules](pics/module_square.png "square_nut")

Some notes about square nuts in comparison to hex nuts:

* Only metric sizes from M3 to M8 currently have defined hex nuts
* There are mainly 2 sizes of square nuts: opcadnium uses the thicker type being somewhat more common. For comparison, Prusa uses the thinner type. (Of course if you print assuming the thicker type, thinner ones will generally still fit.)

**`neg_square(size, Lshaft, sink=0, plate=0, capture=false, slot=0, minor_access=0, major_access=0, access_draft=12, stancecone=0, margins=def_margins)`**

Generates a square pocket for a square nut.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the square pocket.
- `sink` — Additional pocket depth beyond the nut thickness. A negative value overrides the pocket thickness instead of adding to it.
- `plate` — Optional total material thickness occupied by the shaft and pocket. When greater than `Lshaft`, determines the pocket depth.
- `capture` — If true, extends the shaft clearance above the nut pocket to facilitate captured-nut printing.
- `slot` — X-axis slot width. Zero disables slotting.
- `minor_access` — Length of an access slot aligned with the square pocket's width.
- `major_access` — Accepted for API consistency, but currently not implemented.
- `access_draft` — Full included expansion angle of the access slot, in degrees.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft and nut dimensions.

**`vit_square(size, Lshaft, capture=false, TLshaft=0)`**

Generates positive geometry representing a square nut and screw shaft.

- `size` — Hardware size string.
- `Lshaft` — Shaft length below the square nut.
- `TLshaft` — Total shaft length. If greater than `Lshaft`, extends the shaft below the specified length.


### Custom pockets

**_Discouraged; likely to be superceeded by custom strings._**

**`neg_custom(size, Lshaft, bore, sink=0, slot=0, stancecone=0, margins=def_margins)`**

Generates a cylindrical shaft pocket with an optional larger counterbore.

- `size` — Hardware size string, used to determine shaft diameter.
- `Lshaft` — Shaft clearance depth.
- `bore` — Counterbore diameter.
- `sink` — Counterbore depth. A value greater than zero enables the counterbore.
- `slot` — X-axis slot width. Zero disables slotting.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins used for shaft dimensions.

### Type-selected Screw Modules

**`neg_hardware(size, type, Lshaft, sink=0, plate=0, slot=0, minor_access=0, major_access=0, capture=false, access_draft=12, washer=false, rel_thread=0.15, stancecone=0, margins=def_margins)`**

Sometimes you want a type selector in your customizer. This module is the back-end. Generates negative geometry for a selected fastener type.

- `size` — Hardware size string.
- `type` — Fastener type selector:
    - `0` — Socket-head-cap screw (SHC).
    - `1` — Button-head-cap screw (BHC).
    - `2` — Hex nut.
    - `3` — Square nut.
    - `4` — Tapped screw.
    - `5` — Flat-head screw.
    - `6` — Custom cylindrical pocket. (DISCOURAGED.)
- `Lshaft` — Shaft length below the head or nut.
- `sink` — Additional pocket depth or depth override, depending on fastener type.
- `plate` — Total material thickness used to calculate pocket depth where supported.
- `slot` — X-axis slot width.
- `minor_access` — Access-slot length along the minor dimension of a nut; for type 6, this argument supplies the custom counterbore diameter.
- `major_access` — Access-slot length along the major dimension of a hex nut.
- `capture` — Enables captured-nut geometry where supported.
- `access_draft` — Full included expansion angle of access slots.
- `washer` — Includes washer clearance for SHC and BHC pockets.
- `rel_thread` — Relative shaft diameter reduction for tapped screws.
- `stancecone` — Radial size of the conical relief around the shaft.
- `margins` — Clearance margins.

Not all parameters apply to every fastener type. The selected type determines which specialized pocket module is called.

**`vit_hardware(size, type, Lshaft, washer=false, TLshaft=0)`**

Generates positive geometry representing a selected fastener type.

- `size` — Hardware size string.
- `type` — Fastener type selector, using the same enumeration as `neg_hardware()`.
- `Lshaft` — Shaft length below the head or nut.
- `washer` — Includes a washer for SHC and BHC screws.
- `TLshaft` — Total shaft length, including `Lshaft`.

Type 6 (custom) is not implemented.

## High-level Module Reference

These modules combine the lower-level hardware pockets and sizing functions to create common mechanical features.

### Collar clamps

**`neg_collar_screwnut(height, OD, gap, screwsize, radius_atscrew, Lshaft=2, typehead=0, typenut=2, nscrew=1, margins=def_margins, marginal_height=0, access=true, topaccess=false, washer=false)`**

Generates negative geometry for the fasteners and opening of a split collar clamp.

- `height` — Collar height along Z.
- `OD` — Outside diameter of the collar.
- `gap` — Width of the collar opening.
- `screwsize` — Hardware size string.
- `radius_atscrew` — Radial distance from the collar center to the screw axis.
- `Lshaft` — Screw shaft length within the collar.
- `typehead` — Screw-head type: `-1` none, `0` SHC, `1` BHC, `5` flat-head.
- `typenut` — Nut type: `2` hex, `3` square, `4` tapped, `6` custom.
- `nscrew` — Number of fasteners distributed along the collar height.
- `margins` — Hardware clearance margins.
- `marginal_height` — Additional vertical extension of the opening without changing fastener positions.
- `access` — Enables access geometry for nut installation and capture.
- `topaccess` — If true, rotates nut access toward the top instead of the side.
- `washer` — Includes washer clearance beneath the screw head.

**`vit_collar_screwnut(height, OD, gap, screwsize, radius_atscrew, Lshaft=2, typehead=0, typenut=2, nscrew=1, washer=false, topaccess=false)`**

Generates positive hardware geometry corresponding to `neg_collar_screwnut()`.

- `height` — Collar height along Z.
- `OD` — Collar outside diameter.
- `gap` — Collar opening width.
- `screwsize` — Hardware size string.
- `radius_atscrew` — Radial distance from the collar center to the screw axis.
- `Lshaft` — Shaft length within the collar.
- `typehead` — Screw-head type, using the same enumeration as `neg_collar_screwnut()`.
- `typenut` — Nut type, using the same enumeration as `neg_collar_screwnut()`.
- `nscrew` — Number of fasteners distributed along the collar height.
- `washer` — Includes a washer beneath the screw head.
- `topaccess` — Rotates the nut orientation for top access.

**Example**

```
#neg_collar_screwnut(10, 30, 2, "M3", 12);
color("silver") vit_collar_screwnut(10, 30, 2, "M3", 12);
```

![Example 3d view of collar_screwnut modules](pics/module_collar_screwnut.png)

**`collar_clamp(ID, height, wallthick, L_jaw, W_jaw, gap, nscrew, screwsize, nuttype, meld=50, margins=def_margins)`**

Generates a complete split collar clamp with an integral mounting jaw.

- `ID` — Collar inside diameter.
- `height` — Collar height.
- `wallthick` — Collar wall thickness.
- `L_jaw` — Length of the protruding mounting jaw.
- `W_jaw` — Width of the mounting jaw.
- `gap` — Collar opening width.
- `nscrew` — Number of clamping screws.
- `screwsize` — Hardware size string.
- `nuttype` — Nut type selector.
- `meld` — Angle in degrees defining the geometry that melds the jaw against a back wall.
- `margins` — Hardware clearance margins.

The outside diameter is calculated from `ID + 2*wallthick`.

**Example**

```collar_clamp(20, 16, 6, 7, 9, 1, 2, "M2.5", 2);```

![Example 3d view of collar_clamp module](pics/module_collar_clamp.png "collar_clamp")

### Thumb knobs

**`neg_thumb_circumscribe(N, OD, dent_diameter, dent_proportion, thick, angle_reduction=0)`**

Generates a circular pattern of cylindrical cutouts used to form a textured knob perimeter.

- `N` — Number of perimeter cutouts.
- `OD` — Nominal outside diameter of the knob.
- `dent_diameter` — Diameter of each cutout.
- `dent_proportion` — Controls radial overlap of the cutouts with the nominal perimeter.
- `thick` — Extrusion thickness.
- `angle_reduction` — Reduces the total angular span of the pattern, in degrees.

**`thumb_knob(N, OD, dent_diameter, dent_proportion, thick, chamfer, angle_reduction=0)`**

Generates a chamfered thumb knob with a patterned perimeter.

- `N` — Number of perimeter cutouts.
- `OD` — Nominal outside diameter.
- `dent_diameter` — Diameter of each perimeter cutout.
- `dent_proportion` — Controls radial overlap of the cutouts with the nominal perimeter.
- `thick` — Overall knob thickness.
- `chamfer` — Radial chamfer size at the top and bottom.
- `angle_reduction` — Reduces the total angular span of the perimeter pattern.

**Example**

```thumb_knob(6, 20, 5, .5, 9, 2);```

![Example 3d view of thumb_knob module](pics/module_thumb_knob.png "thumb_knob")

### Adjusters
 
**`neg_adjuster_screwnutspring(screwsize, springspec, typehead=0, typenut=2, washer=false, l_compressed=0, support_thick=2, support_thick_nut=0, access_length=0, overhead=5, margins=def_margins)`**

Generates negative geometry for an adjustable screw, compression spring, and retaining nut assembly.

- `screwsize` — Hardware size string.
- `springspec` — Spring specification array: `[OD, wire, free-length, N-coils]`.
- `typehead` — Screw-head type selector.
- `typenut` — Nut type selector.
- `washer` — Includes washer clearance beneath the screw head.
- `l_compressed` — Spring compressed length. Zero uses the spring's nominal length.
- `support_thick` — Material thickness supporting the screw head.
- `support_thick_nut` — Material thickness supporting the nut. Zero uses `support_thick`.
- `access_length` — Nut access-slot length. A positive value enables captured-nut access geometry.
- `overhead` — Additional bore depth above the screw head and nut.
- `margins` — Hardware and spring clearance margins.

**`vit_adjuster_screwnutspring(screwsize, springspec, typehead=0, typenut=2, washer=false, l_compressed=0, support_thick=2, support_thick_nut=0)`**

Generates positive hardware and spring geometry corresponding to `neg_adjuster_screwnutspring()`.

- `screwsize` — Hardware size string.
- `springspec` — Spring specification array: `[OD, wire, free-length, N-coils]`.
- `typehead` — Screw-head type selector.
- `typenut` — Nut type selector.
- `washer` — Includes a washer beneath the screw head and nut.
- `l_compressed` — Spring compressed length. Zero uses the spring's nominal length.
- `support_thick` — Material thickness supporting the screw head.
- `support_thick_nut` — Material thickness supporting the nut. Zero uses `support_thick`.

**Example**

```
// springspec - ["name", OD, wire, free-length, N-coils, isclosed, isflat, 2nd-OD, color]
spring = ["6x20", 6, .4, 20, 12, 1, 0, 0, "red"];
#neg_adjuster_screwnutspring("M3", spring, l_compressed=8);
vit_adjuster_screwnutspring("M3", spring, l_compressed=8);
```

![Example 3d View of adjuster_screwnutspring modules](pics/module_adjuster.png)

### Precision bores and optical mounts

**`sketch_precision_bore(dia, tol, rotation=0)`**

Generates a 2D bore profile intended to constrain a cylindrical component at two contact regions.

- `dia` — Nominal diameter of the rod or optical component.
- `tol` — Radial tolerance applied to the nominal diameter.
- `rotation` — Rotation of the 2D profile, in degrees.

The profile combines an oversized bore with a smaller offset relief, concentrating contact at two regions.

**`neg_prismmount(dim, thick, xpad, ypad, ss_rad, ss_size, ss_nuttype=2, ss_lshaft=2, flange=0, margins=def_margins)`**

Generates negative geometry for a prism mount, including the prism pocket, optional clear-aperture openings, and setscrew retention.

Coordinates are referenced to the center of the prism mount.

- `dim` — Prism dimensions `[x, y, z]`.
- `thick` — Total mounting plate thickness. If greater than the prism thickness, additional clear-aperture bores are generated above and below the prism.
- `xpad` — Additional pocket clearance on the positive X side.
- `ypad` — Additional pocket clearance on the positive Y side.
- `ss_rad` — Radial length of the setscrew cutout measured from the mount center.
- `ss_size` — Setscrew hardware size string.
- `ss_nuttype` — Setscrew nut type: `2` hex, `3` square, `4` tapped.
- `ss_lshaft` — Minimum shaft length between the prism pocket and the nut.
- `flange` — Optional flange thickness behind the prism, on the negative Z side. Zero disables the flange.
- `margins` — Hardware and prism clearance margins.

**Example**

```#neg_prismmount([12, 12, 12], 16, 2, 2, 12, "M3");```

![Example 3d View of neg_prismmount module](pics/module_prismmount.png "neg_prismmount")

**`cylinder_wAOI(h, d, AOI, center=false, fast=false, precision=false, rotation=0, margins=def_margins)`**

Generates a cylindrical bore at an angle of incidence, clipped to a plate of specified thickness. The bore cross-section normal to the cylinder axis remains circular.

- `h` — Plate thickness along Z.
- `d` — Bore diameter.
- `AOI` — Angle of incidence in degrees, expressed as rotation about Y.
- `center` — If true, centers the plate and bore about the origin. Otherwise, positions the plate from Z=0 to Z=`h`.
- `fast` — If true, omits the plate intersection operation. This is faster but does not clip the bore to the plate boundaries.
- `precision` — If true, uses `sketch_precision_bore()` to generate the bore profile.
- `rotation` — Rotation of the precision bore profile, in degrees.
- `margins` — Clearance margins; `margins[1]` controls the precision bore tolerance.

**`neg_shaftsetscrew(base_OD, T, dia, tol, flange, screwsize, nuttype, ss_offset, ss_position, margins=def_margins)`**

Generates a shaft or mirror bore with setscrew retention and an opposing relief. The relief creates two contact regions rather than a single opposing contact.

- `base_OD` — Outside diameter or diagonal of the mounting base, used to determine setscrew pocket depth.
- `T` — Mounting base thickness.
- `dia` — Nominal shaft or mirror diameter.
- `tol` — Radial tolerance applied to the nominal diameter.
- `flange` — Flange specification `[inside diameter, thickness]`. A zero thickness disables the flange.
- `screwsize` — Setscrew hardware size string.
- `nuttype` — Setscrew nut type selector.
- `ss_offset` — Offset from the shaft bore to the nut.
- `ss_position` — Setscrew rotation about Z, in degrees.
- `margins` — Hardware clearance margins.

**Example**

```#neg_shaftsetscrew(30, 8, 12, .5, [11,2], "M4", 2, 2, 0);```

![Example 3d view of neg_shaftsetscrew module](pics/module_shaftsetscrew.png "neg_shaftsetscrew")

### Cage systems

**`neg_cage1(rod, oncenter, depth, setscrew, rad_setscrew, overhead=0, overbore=2, ss_angle=0, ss_nut_type=2, N=4, AOI=0, topaccess=false, fast=false, margins=def_margins)`**

Generates pockets for cage rods entering a mounting plate and retained by setscrews.

- `rod` — Outside diameter of the cage rods.
- `oncenter` — Distance between rod centers.
- `depth` — Rod pocket depth and nominal plate thickness.
- `setscrew` — Setscrew hardware size string.
- `rad_setscrew` — Radial length of the setscrew bore, measured from the center of the rod.
- `overhead` — Optional depth of the enlarged clearance zone above the rod pockets. Zero disables it.
- `overbore` — Additional diameter of the overhead clearance bore relative to the rod diameter.
- `ss_angle` — Setscrew angular offset from the radial direction. Negative values orient the setscrews toward the top or bottom instead.
- `ss_nut_type` — Nut type selector: `2` hex, `3` square, `4` tapped.
- `N` — Number of cage rods. Default is four.
- `AOI` — Angle of incidence between the cage and plate, expressed as rotation about Y.
- `topaccess` — Rotates the nut access orientation toward the top.
- `fast` — Enables the faster, unclipped bore construction.
- `margins` — Rod and hardware clearance margins.

**Example**

```#neg_cage1(6, 30, 10, "M3", 10, ss_angle=-1);```

![Example 3d view of neg_cage1 module](pics/module_cage1.png "neg_cage1")

### Other Misc

**`fastener_array(even, pitch, N, L, W)`**

Copies child geometry in a rectangular array.

- `even` — Controls the half-pitch offset used when calculating the array dimensions automatically.
- `pitch` — Center-to-center spacing between array positions.
- `N` — Array dimensions `[Nx, Ny]`. A value below one for either dimension calculates the count from the available space.
- `L` — Available length along Y, used when calculating the array count.
- `W` — Available width along X, used when calculating the array count.
- `children()` — Geometry to distribute.

When an array count is calculated automatically, the available dimension and pitch determine the number of positions. Explicit positive counts override this calculation.

**`neg_cyl_baffled(h, d_minor, d_major, pitch, slope=1.2, edge=0.4)`**

Generates periodic internal cylindrical baffles, useful for reducing reflections along the inside of a cylindrical passage.

- `h` — Overall passage height.
- `d_minor` — Minimum internal diameter.
- `d_major` — Maximum internal diameter.
- `pitch` — Nominal spacing between baffles. The actual count is rounded to fit the passage height.
- `slope` — Controls the slope of the tapered baffle transitions.
- `edge` — Flat edge width at the ends of the baffles.

**`sketch_dropin_arm(r1, oncenter, rod, r_ss)`**

Generates the 2D profile of an arm used by `cage_dropin()`.

- `r1` — Radial extent of the main body.
- `oncenter` — Cage rod spacing on center.
- `rod` — Cage rod diameter.
- `r_ss` — Radial extent of the setscrew hook geometry.

**`cage_dropin(rod, oncenter, setscrew, thick, dia=0, width_hook=7, hooks=[0, 2], ss_nut_type=4, topaccess=false, fast=false, margins=def_margins)`**

Generates a drop-in cage accessory with hooks and internal setscrew pockets.

- `rod` — Outside diameter of cage rods.
- `oncenter` — Distance between cage rod centers.
- `setscrew` — Setscrew hardware size string.
- `thick` — Thickness of the accessory body.
- `dia` — Outside diameter of the main body. Zero calculates the diameter automatically.
- `width_hook` — Width of the hooks and nominal length of the setscrew pocket.
- `hooks` — Array of enabled hook positions. Each entry selects a hook orientation in 90-degree increments; default is `[0, 2]`.
- `ss_nut_type` — Setscrew nut type: `2` hex, `3` square, `4` tapped.
- `topaccess` — Rotates the nut access orientation toward the top.
- `fast` — Enables the faster bore construction used by `neg_cage1()`.
- `margins` — Rod and hardware clearance margins.

The hook geometry is generated from `sketch_dropin_arm()`, and the cage rod clearances are generated using `neg_cage1()`.

---

# Flexure Module Reference

The flexure library provides parametric compliant mechanisms intended for 3D printing. It includes rotation and translation flexures.

Load the library using:

```openscad
include <opcadnium/flexure.scad>
```

## Rotation flexures

**`flexure_rotation1(length, width, height, n_spans, uncut_length=2, thick=0.8, vgap=0.2, fillet=0.4)`**

Generates a rotation flexure consisting of two crossed webs connecting front and rear mounting plates. Viewed from above, the webs form an X, but their individual spans do not intersect.

This is a classic rotation flexure, designed to permit rotation while maintaining high stiffness along the other five axes.

- `length` — Gap in Y between the front and rear mounting plates.
- `width` — Width in X of the mounting plates.
- `height` — Overall height of the flexure along Z.
- `n_spans` — Number of spans per web between the mounting plates. Increasing this value increases the number of compliant sections.
- `uncut_length` — Length of each diagonal web left uncut at either end. Prevents the slots from extending into the mounting plates.
- `thick` — Web thickness. Default is 0.8 mm, typically approximately twice the nozzle diameter.
- `vgap` — Additional vertical clearance between adjacent spans, preventing them from fusing during printing.
- `fillet` — Radius of the fillets at the inside corners of the spans.

Coordinates are referenced to the center of the bottom face.

**Example**

```flexure_rotation1(10, 16, 20, 4, uncut_length=3, fillet=0.6);```

![Example 3d view of flexure_rotation1](pics/module_flexrotation1.png "flexure_rotation1")

## Translation flexures

**`flexure_translation1(length, width, height, thick1=0.8, thick2=2, thick3=5, bias=0)`**

Generates a two-leaf translation flexure. The compliant leaves connect two rigid mounting bases and permit translation along Y while maintaining high stiffness along the other five axes. Unlike flexure_translation2, this flexure actually traces an arc rather than a pure translation.

The leaves have a variable cross-section, with rounded reliefs defining their thinnest sections.

- `length` — Gap in Y between the front and rear mounting bases.
- `width` — Width in X of the mounting bases.
- `height` — Overall height along Z.
- `thick1` — Minimum leaf thickness. Default is 0.8 mm, typically approximately twice the nozzle diameter.
- `thick2` — Maximum leaf thickness, defining the thicker portions of the flexure.
- `thick3` — Thickness of the rigid mounting bases.
- `bias` — Lateral offset between the top and bottom bases. Produces a slanted flexure arrangement; zero produces a symmetric arrangement.

Coordinates are referenced to the center of the bottom face.

**Example**

```flexure_translation1(10, 20, 10, bias=1);```

![Example 3d view of flexure_translation1](pics/module_flextranslation1.png "flexure_translation1")

**`flexure_translation2(length, width, height, gap1=2, gap2=1, thick1=0.8, thick2=2., thick3=5)`**

Generates a four-leaf translation flexure. Four compliant leaves connect a central floating platform to the surrounding structure, providing translation while maintaining high stiffness along the other five axes.

- `length` — Overall length of the flexure along Y.
- `width` — Overall width of the flexure along X.
- `height` — Overall height along Z.
- `gap1` — Clearance gap controlling the spacing between the leaves and adjacent structures.
- `gap2` — Air gap between the floating and ground platforms.
- `thick1` — Minimum leaf thickness. Default is 0.8 mm.
- `thick2` — Maximum leaf thickness, defining the thicker portions of the flexure.
- `thick3` — Thickness of the ground and floating platforms.

Coordinates are referenced to the floating platform.

**Example**

```flexure_translation2(16, 24, 10, thick1=0.4);```

![Example 3d view of flexure_translation2](pics/module_flextranslation2.png "flexure_translation2")

## Integrated spring adjusters

These modules integrate the screw-and-spring adjuster hardware from `hw_features.scad` into a supporting structure. The adjuster is oriented horizontally, alongside the flexure.

The `springspec` argument uses the spring specification format expected by `neg_adjuster_screwnutspring()` and `vit_adjuster_screwnutspring()`.

**`adjuster_alongside_neg(screwsize, springspec, H, W, l_compressed, support_thick=2, decenter=0)`**

Generates negative geometry for a spring adjuster positioned alongside a flexure or other supporting structure.

- `screwsize` — Hardware size string for the adjuster screw.
- `springspec` — Spring specification array.
- `H` — Overall height of the supporting structure.
- `W` — Width of the supporting structure.
- `l_compressed` — Compressed spring length.
- `support_thick` — Supporting material thickness beneath the screw head.
- `decenter` — Offset of the adjuster from the nominal centerline.

The module positions and rotates `neg_adjuster_screwnutspring()` to orient the adjuster alongside the supporting structure.

**`adjuster_alongside(screwsize, springspec, H, W, l_compressed, support_thick=2, decenter=0)`**

Generates a supporting body with an integrated spring adjuster pocket. The body tapers around the adjuster to connect the two mounting regions.

- `screwsize` — Hardware size string for the adjuster screw.
- `springspec` — Spring specification array.
- `H` — Overall height of the supporting structure.
- `W` — Width of the supporting structure.
- `l_compressed` — Compressed spring length.
- `support_thick` — Supporting material thickness beneath the screw head.
- `decenter` — Offset of the adjuster from the nominal centerline.

The supporting body is generated as a union of two extruded profiles, with the adjuster pocket subtracted.

**`adjuster_alongside_vit(screwsize, springspec, H, W, l_compressed, support_thick=2, decenter=0)`**

Generates positive geometry representing the screw, spring, and nut assembly positioned alongside a supporting structure.

- `screwsize` — Hardware size string for the adjuster screw.
- `springspec` — Spring specification array.
- `H` — Overall height of the supporting structure.
- `W` — Width of the supporting structure.
- `l_compressed` — Compressed spring length.
- `support_thick` — Supporting material thickness beneath the screw head.
- `decenter` — Offset of the adjuster from the nominal centerline.

Use this module together with `adjuster_alongside()` to preview the completed assembly.

---

## Notes on clearances

Most pocket-generating modules accept `margins=def_margins`. This array controls the fit between the printed geometry and the hardware.

The pocket implementations use the following indices:

| Index | Application |
|---:|---|
| 0 | Nut/head radial clearance |
| 1 | Shaft radial clearance |
| 2 | Head or washer radial clearance |
| 3 | Axial clearance |

The default values are defined by margins.scad, although they often get repeated in customizers.
