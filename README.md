# Parametric junction box

A 3D-printable junction box with a screw-on lid and room for two cable glands.
Download the STL files and print, or change the sizes in OpenSCAD.

![Junction box with lid](junction_box_gland_m20_pg21/images/assembly.png)

## Choose a version

Pick the folder that matches your cable glands. Each folder has four boxes, two
lids, images and its own README.

| Folder | Left gland | Right gland |
| :--- | :--- | :--- |
| [`junction_box_gland_m20_pg21`](junction_box_gland_m20_pg21/) | M20 | PG21 |
| [`junction_box_gland_m20_m20`](junction_box_gland_m20_m20/) | M20 | M20 |
| [`junction_box_gland_pg21_pg21`](junction_box_gland_pg21_pg21/) | PG21 | PG21 |

Then print **one box and one lid**:

1. **Box:** the end of the file name is the fastener, for example
   `box_m20_pg21_ruthex_m4.stl`. See the hole sizes below.
2. **Lid:** both lids fit every box.
   - `lid_countersunk.stl` has a recess for a countersunk screw head.
   - `lid_flat.stl` has a flat top, for screws with a flat underside such as pan head screws.

## Sizes

### Cable glands

| Gland | Hole diameter |
| :--- | :--- |
| M20 | 20.4 mm |
| PG21 | 28.5 mm |

### Screw posts

| File name ends with | Fastener | Hole diameter |
| :--- | :--- | :--- |
| `ruthex_m3` | Ruthex M3 heat-set insert | 4.2 mm |
| `ruthex_m4` | Ruthex M4 heat-set insert | 5.8 mm |
| `chinese_m4` | Generic (Chinese) M4 heat-set insert | 4.8 mm |
| `woodscrew` | Wood screw, directly into the plastic | 3.9 mm |

Generic inserts differ per seller. Measure yours before printing.

### Box and lid

| Part | Size |
| :--- | :--- |
| Outer size (length x width) | 100 x 85 mm |
| Height of the box / lid | 45 mm / 5 mm |
| Height when closed | 47 mm |
| Wall / floor thickness | 4 mm / 2 mm |
| Screw hole in the lid | 4.5 mm |
| Countersink in the lid | 7.6 mm wide, 2.5 mm deep |
| Clearance between lip and lid | 0.2 mm |

## Printing

- **Material:** PETG, ASA or ABS for outdoor use.
- **Position:** print the files as they are. The lid lies with its outside on the bed.
- **Heat-set inserts:** press them into the posts with a soldering iron before closing the box.
- **Water resistance:** the lid closes around a raised lip and the screw holes do not
  go through the floor. The box has no tested IP rating, so test your own print
  before using it in wet conditions.

## Change the design

You need [OpenSCAD](https://openscad.org/). For the export script you also need
Python 3.9 or newer, without extra packages.

| File | Purpose |
| :--- | :--- |
| [`config.scad`](config.scad) | All sizes and the list of versions |
| [`junction_box.scad`](junction_box.scad) | The model; open this file to see the result |
| [`export.py`](export.py) | Builds all STL files, images and folder READMEs |

### Build all files

```
python export.py
```

| Option | Result |
| :--- | :--- |
| `--only m20_pg21` | Build one version |
| `--no-images` | Skip the images |
| `--list` | Show the available versions and inserts |
| `--openscad PATH` | Use this OpenSCAD program if it is not found automatically |

A recent OpenSCAD development snapshot is much faster than version 2021.01. Both work.

### Add a gland, insert or version

Add a line to the tables in `config.scad` and run `export.py` again:

```openscad
gland_sizes = [
    ["m20",  20.4, "M20"],
    ["pg21", 28.5, "PG21"],
    ["m25",  25.4, "M25"]       // new gland, example size
];

export_versions = [
    ["m20",  "pg21"],
    ["m20",  "m20"],
    ["pg21", "pg21"],
    ["m20",  "m25"]             // new folder: junction_box_gland_m20_m25
];
```

A new line in `insert_sizes` adds an extra box to every version. Glands on the
front and back, mounting feet and extra screw posts can also be turned on in `config.scad`.

After changing sizes, update the tables in this README by hand. The READMEs in the
version folders are updated by the script.

## More designs

[JacobsFarm on Thingiverse](https://www.thingiverse.com/JacobsFarm/designs)
