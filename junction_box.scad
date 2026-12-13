// =====================================================================
//  Junction box - parametric enclosure with cable glands
//  Settings are in config.scad. Run export.py to build all STL files.
// =====================================================================

include <config.scad>

// Set by export.py: turns the lid upside down, so that it prints
// without supports.
print_orientation = false;

// --- Lookup ----------------------------------------------------------

// Diameter for a name from a size table, a number, or "none"
function size_of(item, table) =
    is_num(item) ? item :
    item == "none" ? 0 :
    let (row = search([item], table)[0])
    assert(is_num(row), str("Unknown size name in config.scad: ", item))
    table[row][1];

insert_D = size_of(insert, insert_sizes);

assert(part == "assembly" || part == "box" || part == "lid",
       str("Unknown part: ", part));
assert(lid_style == "countersunk" || lid_style == "flat",
       str("Unknown lid_style: ", lid_style));

// Read by export.py
echo(gland_sizes = gland_sizes);
echo(insert_sizes = insert_sizes);
echo(export_versions = export_versions);
echo(outer_size = [L, W, H_box, H_lid]);
echo(lid_screw = [screw_D, head_D, head_depth]);

// --- Modules ---------------------------------------------------------

module outer_profile() {
    offset(r=R) square([L - 2*R, W - 2*R], center=true);
}

module raw_cavity() {
    difference() {
        offset(r=R - wall) square([L - 2*R, W - 2*R], center=true);
        // Corner pillars
        for(i = [-1, 1], j = [-1, 1]) {
            translate([i*(L/2 - R), j*(W/2 - R)])
                circle(d=post_D);
        }
        
        // Mid pillars on long sides
        if (show_mid_pillars) {
            for(j = [-1, 1]) {
                translate([0, j*(W/2 - R)])
                    circle(d=post_D);
            }
        }

        // Mid pillars on short sides
        if (show_end_pillars) {
            for(i = [-1, 1]) {
                translate([i*(L/2 - R), 0])
                    circle(d=post_D);
            }
        }
    }
}

module cavity_profile() {
    offset(r=fillet_D/2) 
        offset(r=-fillet_D/2) 
            raw_cavity();
}

module lip_profile() {
    difference() {
        offset(r=lip_offset) cavity_profile();
        cavity_profile();
    }
}

module mounting_foot() {
    difference() {
        union() {
            // Flat Base Plate
            translate([0, -foot_width/2, 0])
                cube([foot_length, foot_width, bottom_thickness]);
            
            // Front gusset (ends flush with the base plate)
            translate([0, -foot_width/2 + wall/2, 0])
                rotate([90, 0, 0])
                linear_extrude(wall, center=true)
                polygon(points=[
                    [-0.1, 0], 
                    [foot_length, 0], 
                    [foot_length, bottom_thickness], 
                    [-0.1, gusset_height + bottom_thickness]
                ]);
                
            // Back gusset (ends flush with the base plate)
            translate([0, foot_width/2 - wall/2, 0])
                rotate([90, 0, 0])
                linear_extrude(wall, center=true)
                polygon(points=[
                    [-0.1, 0], 
                    [foot_length, 0], 
                    [foot_length, bottom_thickness], 
                    [-0.1, gusset_height + bottom_thickness]
                ]);
        }
        
        // Centered Screw Hole
        translate([foot_length/2, 0, -1])
            cylinder(d=screw_hole_diameter, h=bottom_thickness + 2);
    }
}

module gland_hole(position, rotation, gland) {
    d = size_of(gland, gland_sizes);
    if (d > 0)
        translate(position) rotate(rotation)
            cylinder(d=d, h=wall * 4, center=true);
}

module enclosure_box() {
    gland_z = bottom_thickness + (H_box - bottom_thickness) / 2;
    difference() {
        union() {
            // Bottom Floor
            linear_extrude(bottom_thickness)
                outer_profile();
            
            // Walls
            translate([0, 0, bottom_thickness])
                linear_extrude(H_box - lip_h - bottom_thickness)
                    difference() {
                        outer_profile();
                        cavity_profile();
                    }

            // Lip for the lid
            translate([0, 0, H_box - lip_h])
                linear_extrude(lip_h)
                    lip_profile();
                    
            // --- External Mounting Feet Integration ---
            if (enable_front_foot) {
                translate([0, -W/2, 0])
                    rotate([0, 0, -90])
                    mounting_foot();
            }
            if (enable_back_foot) {
                translate([0, W/2, 0])
                    rotate([0, 0, 90])
                    mounting_foot();
            }
        }

        // Corner screw holes
        for(i = [-1, 1], j = [-1, 1]) {
            translate([i*(L/2 - R), j*(W/2 - R), bottom_thickness])
                cylinder(d=insert_D, h=H_box + 1);
        }
        
        // Long side pillar screw holes
        if (show_mid_pillars) {
            for(j = [-1, 1]) {
                translate([0, j*(W/2 - R), bottom_thickness])
                    cylinder(d=insert_D, h=H_box + 1);
            }
        }

        // Short side pillar screw holes
        if (show_end_pillars) {
            for(i = [-1, 1]) {
                translate([i*(L/2 - R), 0, bottom_thickness])
                    cylinder(d=insert_D, h=H_box + 1);
            }
        }
        
        // Gland holes
        gland_hole([-L/2, 0, gland_z], [0, 90, 0], gland_left);
        gland_hole([ L/2, 0, gland_z], [0, 90, 0], gland_right);
        gland_hole([-gland_y_spacing/2, -W/2, gland_z], [90, 0, 0], gland_front_left);
        gland_hole([ gland_y_spacing/2, -W/2, gland_z], [90, 0, 0], gland_front_right);
        gland_hole([-gland_y_spacing/2,  W/2, gland_z], [90, 0, 0], gland_back_left);
        gland_hole([ gland_y_spacing/2,  W/2, gland_z], [90, 0, 0], gland_back_right);
    }
}

// Screw hole through the lid, with a recess for the head if selected
module lid_screw_hole() {
    translate([0, 0, -1])
        cylinder(d=screw_D, h=H_lid + 2);
    if (lid_style == "countersunk")
        translate([0, 0, H_lid - head_depth])
            cylinder(d1=screw_D, d2=head_D, h=head_depth + 0.01);
}

module enclosure_lid() {
    difference() {
        linear_extrude(H_lid)
            outer_profile();

        // Groove for the lip
        translate([0, 0, -0.1])
            linear_extrude(lip_h + 0.2)
                offset(r=lip_offset + fit_tolerance) cavity_profile();

        // Corner screw holes
        for(i = [-1, 1], j = [-1, 1])
            translate([i*(L/2 - R), j*(W/2 - R), 0]) lid_screw_hole();

        // Long side pillar screw holes
        if (show_mid_pillars)
            for(j = [-1, 1])
                translate([0, j*(W/2 - R), 0]) lid_screw_hole();

        // Short side pillar screw holes
        if (show_end_pillars)
            for(i = [-1, 1])
                translate([i*(L/2 - R), 0, 0]) lid_screw_hole();
    }
}

// --- Output ----------------------------------------------------------

if (part == "box" || part == "assembly")
    color("ForestGreen") enclosure_box();

if (part == "lid")
    color("Orange")
        translate([0, 0, print_orientation ? H_lid : 0])
            rotate([print_orientation ? 180 : 0, 0, 0]) enclosure_lid();

if (part == "assembly")
    translate([0, 0, H_box + 25])
        color("Orange") enclosure_lid();
