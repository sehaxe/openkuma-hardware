// OpenKuma O1 — parametric circumaural cup, second pass.
//
// Changes from the first pass, both from the owner's read of the B2:
//   1. the ballast weights are gone; stiffness comes from ribs in the shell
//   2. the empty volume goes into the battery, not into a gap
//
// Render:
//   openscad -D 'part="assembly"' -o out/cup.stl hardware/enclosure/cup.scad

part = "assembly";      // assembly | shell | baffle | pad_ring | rib_ring

// ---- acoustics -------------------------------------------------------------
driver_diameter   = 40;
driver_hole       = 36;
cavity_depth      = 27;     // mm behind the baffle
cavity_diameter   = 78;

// ---- structure -------------------------------------------------------------
wall              = 2.4;
baffle_thickness  = 3.0;
flange            = 7.0;
shell_fillet      = 8.0;
rib_count         = 6;
rib_thickness     = 2.0;
rib_depth         = 10.0;   // how far a rib reaches into the cavity

// ---- electronics -----------------------------------------------------------
pcb_width         = 42;
pcb_height        = 28;
pcb_standoff      = 4.0;

// Battery: a 1S pouch. Sizes at ~0.35 Wh/cm3, rounded:
//   1000 mAh  ~ 40 x 30 x 8 mm   ~18 g
//   1500 mAh  ~ 52 x 36 x 8 mm   ~26 g
//   2500 mAh  ~ 68 x 44 x 9 mm   ~42 g
// The B2 carries 500 mAh at 184 g total, so a 1500 mAh cell plus a lighter
// board stays inside that weight budget.
battery_w         = 52;
battery_h         = 36;
battery_t         = 8;

// ---- derived ---------------------------------------------------------------
eps = 0.01;
outer_diameter = cavity_diameter + 2 * wall;

cavity_ml  = 3.14159 * pow(cavity_diameter / 2, 2) * cavity_depth / 1000;
battery_ml = battery_w * battery_h * battery_t / 1000;
pcb_ml     = pcb_width * pcb_height * 1.6 / 1000;
rib_ml     = rib_count * rib_thickness * rib_depth * (cavity_diameter / 2) / 1000;
free_ml    = cavity_ml - battery_ml - pcb_ml - rib_ml;

echo(str("cavity:      ", cavity_ml, " ml"));
echo(str("battery:     ", battery_ml, " ml"));
echo(str("pcb:         ", pcb_ml, " ml"));
echo(str("ribs:        ", rib_ml, " ml"));
echo(str("free air:    ", free_ml, " ml  <- acoustic volume"));
echo(str("battery mAh: ~", battery_ml * 94.6, " (at ~0.35 Wh/cm3, 3.7 V)"));
echo(str("outer dia:   ", outer_diameter, " mm"));

module rounded_cylinder(d, h, r) {
    hull() {
        cylinder(d = d, h = h - r);
        translate([0, 0, h - r])
            minkowski() {
                cylinder(d = d - 2 * r, h = eps);
                sphere(r = r, $fn = 32);
            }
    }
}

module ribs() {
    // radial ribs from the back plate into the cavity, replacing dead ballast
    for (i = [0 : rib_count - 1])
        rotate([0, 0, i * 360 / rib_count])
            translate([cavity_diameter / 2 - rib_depth, -rib_thickness / 2,
                       baffle_thickness])
                cube([rib_depth, rib_thickness, 1.2]);
}

module shell() {
    difference() {
        union() {
            rounded_cylinder(outer_diameter, cavity_depth + baffle_thickness, shell_fillet);
            ribs();
        }
        // cavity
        translate([0, 0, baffle_thickness])
            cylinder(d = cavity_diameter, h = cavity_depth);
        // pad flange seat
        translate([0, 0, -eps])
            cylinder(d = cavity_diameter + 2 * flange - 2 * wall, h = 1.2);
        // battery pocket: sunk into the back wall, kept inside the cavity so it
        // cannot break through the shell
        translate([0, 0, baffle_thickness - eps])
            intersection() {
                cube([battery_w, battery_h, battery_t], center = false);
                translate([0, 0, -1])
                    cylinder(d = cavity_diameter - 2 * wall, h = battery_t + 2, $fn = 96);
            }
    }
    // PCB standoffs on the battery face
    for (x = [-pcb_width / 2 + 4, pcb_width / 2 - 4])
        for (y = [-pcb_height / 2 + 4, pcb_height / 2 - 4])
            translate([x, y, baffle_thickness + battery_t])
                cylinder(d = 3.2, h = pcb_standoff + eps, $fn = 16);
}

module baffle() {
    difference() {
        cylinder(d = outer_diameter, h = baffle_thickness, $fn = 96);
        cylinder(d = driver_hole, h = baffle_thickness + 2 * eps, $fn = 96);
        translate([0, 0, -eps])
            cylinder(d = driver_diameter + 0.4, h = baffle_thickness / 2 + eps, $fn = 96);
        for (a = [0, 90, 180, 270])
            rotate([0, 0, a + 45])
                translate([driver_diameter / 2 + 2, 0, -eps])
                    cylinder(d = 2.6, h = baffle_thickness + 2 * eps, $fn = 24);
        translate([0, cavity_diameter / 2 - 6, -eps])
            cylinder(d = 4, h = baffle_thickness + 2 * eps, $fn = 24);
    }
}

module pad_ring() {
    difference() {
        cylinder(d = outer_diameter + 2 * flange, h = 2.0, $fn = 96);
        translate([0, 0, -eps])
            cylinder(d = driver_hole - 4, h = 2.0 + 2 * eps, $fn = 96);
    }
}

if (part == "shell") shell();
else if (part == "baffle") baffle();
else if (part == "pad_ring") pad_ring();
else {
    shell();
    translate([outer_diameter + 8, 0, 0]) baffle();
    translate([-(outer_diameter + 8), 0, 0]) pad_ring();
}
