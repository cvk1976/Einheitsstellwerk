// Pret (rod) 2240631 - drawing 224081, signal winch (Signalwinde)
// Round bar dia 16, ~590 long, St2. All dimensions in mm.
// X = along the rod, Z = up in the upper drawing view, Y = depth (away from viewer).
// Origin = centre of the dia 13 eye.
$fn = 96;

rod_d      = 16;    // bar diameter
L          = 560;   // hole centre to hole centre (measured along X)
bend_len   = 165;   // length of the cranked section
bend_off   = 23;    // offset of the crank
tail_len   = 155;   // end of crank to centre of dia 16 hole

// eye A (left): hole axis along Y
a_hole     = 13;    // 13H9
a_r        = 13;    // outer radius
a_len      = 37;    // hole centre to end of flat
a_thk      = 9;     // flat thickness

// eye B (right): hole axis along Z (turned 90 deg against eye A)
b_hole     = 16;    // 16H9
b_r        = 16;    // outer radius
b_len      = 42;    // hole centre to end of flat
b_thk      = 10;    // flat thickness
b_off      = 6;     // hole centre offset from rod axis

trans      = 9;     // length of forged flat-to-round transition (scaled from drawing)
eps        = 0.01;

x_bend0 = L - tail_len - bend_len;   // 240
x_bend1 = L - tail_len;              // 405

module seg(p, q, d) {                // round bar between two points in the XZ plane
    v = q - p; len = norm(v);
    translate([p[0], 0, p[1]]) rotate([0, 90 - atan2(v[1], v[0]), 0]) cylinder(d = d, h = len);
}
module knee(p, d) { translate([p[0], 0, p[1]]) sphere(d = d); }

module rod() {
    pts = [[a_len + trans, 0], [x_bend0, 0], [x_bend1, -bend_off], [L - b_len - trans, -bend_off]];
    for (i = [0:2]) seg(pts[i], pts[i+1], rod_d);
    knee(pts[1], rod_d); knee(pts[2], rod_d);
}

module eye_a() {
    difference() {
        union() {
            // flat, outline in XZ
            rotate([90, 0, 0]) linear_extrude(a_thk, center = true) hull() {
                circle(r = a_r);
                translate([a_len - eps, -rod_d/2]) square([eps, rod_d]);
            }
            // transition flat -> round
            hull() {
                translate([a_len - eps, -a_thk/2, -rod_d/2]) cube([eps, a_thk, rod_d]);
                translate([a_len + trans, 0, 0]) rotate([0, 90, 0]) cylinder(d = rod_d, h = eps);
            }
        }
        rotate([90, 0, 0]) cylinder(d = a_hole, h = a_thk + 2, center = true);
    }
}

module eye_b() {
    translate([0, 0, -bend_off]) difference() {
        union() {
            // flat, outline in XY
            linear_extrude(b_thk, center = true) hull() {
                translate([L, b_off]) circle(r = b_r);
                translate([L - b_len, -rod_d/2]) square([eps, rod_d]);
            }
            hull() {
                translate([L - b_len, -rod_d/2, -b_thk/2]) cube([eps, rod_d, b_thk]);
                translate([L - b_len - trans, 0, 0]) rotate([0, 90, 0]) cylinder(d = rod_d, h = eps);
            }
        }
        translate([L, b_off, 0]) cylinder(d = b_hole, h = b_thk + 2, center = true);
    }
}

union() { rod(); eye_a(); eye_b(); }
