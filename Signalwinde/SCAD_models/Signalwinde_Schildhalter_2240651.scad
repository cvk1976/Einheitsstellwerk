// Wysiegnik (bracket) 2240651 - drawing 224081, signal winch (Signalwinde)
// Flat bar 20 x 6, developed length 143, St37. Dimensions in mm.
// X = along the horizontal leg, Y = width, Z = up. Origin = lower left front corner.
$fn = 96;

w        = 20;     // bar width
t        = 6;      // bar thickness
leg1     = 60;     // horizontal leg, end to inside corner of the bend
leg2     = 81;     // inclined leg, inside corner to tip (along inner face)
ang      = 45;     // bend angle

cs_d     = 6.5;    // countersunk holes dia 6.5 / 12 - 90 deg, countersink on top face
cs_D     = 12;
cs_x     = [15, 45];   // 15 from the end, 30 apart

m3_d     = 3;      // M3 threaded holes, modelled at nominal diameter (use 2.5 for tap drill)
m3_s     = [10, 50];   // distance from the tip: 10, then 40 further

module profile() {     // side profile in XZ
    square([leg1, t]);
    translate([leg1, t]) {
        rotate(ang) translate([0, -t]) square([leg2, t]);
        // outside of the bend: radius = thickness about the inside corner
        intersection() { circle(r = t); rotate(-90) polygon([[0, 0], [2*t, 0], [2*t*cos(ang), 2*t*sin(ang)]]); }
    }
}

difference() {
    translate([0, w, 0]) rotate([90, 0, 0]) linear_extrude(w) profile();
    // countersunk holes in the horizontal leg
    for (x = cs_x) translate([x, w/2, 0]) {
        translate([0, 0, -1]) cylinder(d = cs_d, h = t + 2);
        translate([0, 0, t - (cs_D - cs_d)/2]) cylinder(d1 = cs_d, d2 = cs_D + 0.02, h = (cs_D - cs_d)/2 + 0.01);
    }
    // M3 holes in the inclined leg
    translate([leg1, w/2, t]) rotate([0, -ang, 0])
        for (s = m3_s) translate([leg2 - s, 0, -t - 1]) cylinder(d = m3_d, h = t + 2);
}
