// =====================================================================
//  Junction box - configuration
//  All dimensions are in millimetres. This is the only file you need to
//  edit; open junction_box.scad to see the result.
// =====================================================================

// --- What to show ----------------------------------------------------
part      = "assembly";     // "assembly", "box" or "lid"
lid_style = "countersunk";  // "countersunk" (recess for the screw head) or "flat"

// --- Selection -------------------------------------------------------
// Use a name from the tables below, a diameter in mm, or "none".
insert            = "ruthex_m4";

gland_left        = "m20";
gland_right       = "pg21";
gland_front_left  = "none";
gland_front_right = "none";
gland_back_left   = "none";
gland_back_right  = "none";

// --- Cable gland holes: [name, hole diameter, label] -----------------
gland_sizes = [
    ["m20",  20.4, "M20"],
    ["pg21", 28.5, "PG21"]
];

// --- Screw post holes: [name, hole diameter, label] ------------------
insert_sizes = [
    ["ruthex_m3",  4.2, "Ruthex M3 heat-set insert"],
    ["ruthex_m4",  5.8, "Ruthex M4 heat-set insert"],
    ["chinese_m4", 4.8, "Generic (Chinese) M4 heat-set insert"],
    ["woodscrew",  3.9, "Wood screw, directly into the plastic"]
];

// --- Versions built by export.py: [left gland, right gland] ----------
// Every version is exported with all inserts listed above.
export_versions = [
    ["m20",  "pg21"],
    ["m20",  "m20"],
    ["pg21", "pg21"]
];

// --- Box dimensions --------------------------------------------------
L                = 100;     // Outer length
W                = 85;      // Outer width
H_box            = 45;      // Height of the box, including the lip
H_lid            = 5;       // Thickness of the lid
wall             = 4;       // Wall thickness
bottom_thickness = 2;       // Floor thickness
R                = 6;       // Outer corner radius
gland_y_spacing  = 40;      // Distance between the two front / back glands

// --- Lip and seal ----------------------------------------------------
lip_h         = 3;          // Height of the lip
lip_offset    = 2;          // Thickness of the lip
fit_tolerance = 0.2;        // Clearance between lip and lid

// --- Screw posts and lid screws --------------------------------------
post_D     = 12;            // Diameter of the screw posts
fillet_D   = 6;             // Fillet between posts and walls
screw_D    = 4.5;           // Screw hole in the lid (4.5 lets an M4 screw through)
head_D     = 7.6;           // Countersink diameter at the top of the lid
head_depth = 2.5;           // Countersink depth

show_mid_pillars = false;   // Extra posts halfway the long sides
show_end_pillars = false;   // Extra posts halfway the short sides (blocks left / right gland)

// --- Mounting feet ---------------------------------------------------
enable_front_foot   = false;
enable_back_foot    = false;
foot_width          = 30;
foot_length         = 20;
screw_hole_diameter = 4.5;
gusset_height       = 15;

// --- Resolution ------------------------------------------------------
$fn = 60;
