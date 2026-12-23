// Tabliczka (plate) 2240661 - drawing 224081, signal winch (Signalwinde)
// Sheet 2 x 84 x 100, St37. Dimensions in mm.
// X = width, Y = height, Z = thickness (front face at Z = t). Origin = lower left corner.
$fn = 96;

w     = 84;
h     = 100;
t     = 2;
r     = 4;          // corner radius

cs_d  = 3.2;        // countersunk holes dia 3.2 / 6 - 90 deg, countersink on the front face
cs_D  = 6;
hole_x = w/2;       // 42
hole_y = [30, 70];  // 30 from the bottom edge, 40 apart (matches the M3 holes of bracket 2240651)

difference() {
    linear_extrude(t) hull()
        for (x = [r, w - r], y = [r, h - r]) translate([x, y]) circle(r = r);
    for (y = hole_y) translate([hole_x, y, 0]) {
        translate([0, 0, -1]) cylinder(d = cs_d, h = t + 2);
        translate([0, 0, t - (cs_D - cs_d)/2]) cylinder(d1 = cs_d, d2 = cs_D + 0.02, h = (cs_D - cs_d)/2 + 0.01);
    }
}
