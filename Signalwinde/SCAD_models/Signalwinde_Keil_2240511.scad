// Signalwinde - Keil (Klin) 2240511
// Drawing 224061 (Page17.pdf), material: flat bar 25 x 8...12 St4, scale 1:1, units mm
// X = length, Y = width, Z = height. Origin at the square end, bottom face, centre line.

len_total = 24;   // overall length
len_full  = 19;   // length of the full-height section
w         = 12;   // width (12h9)
h         = 8;    // height
step      = 3;    // depth of the step at the rounded end
r_end     = 6;    // radius of the rounded end

$fn = 180;
eps = 0.01;

module outline_2d() {
    // rounded end: R6 centred so that the tip ends at len_total
    hull() {
        translate([0, -w/2]) square([eps, w]);
        translate([len_total - r_end, 0]) circle(r = r_end);
    }
}

module part() {
    difference() {
        linear_extrude(height = h) outline_2d();
        // step: top 3 mm removed beyond the 19 mm section
        translate([len_full, -w/2 - 1, h - step])
            cube([len_total - len_full + 1, w + 2, step + 1]);
    }
}

part();
