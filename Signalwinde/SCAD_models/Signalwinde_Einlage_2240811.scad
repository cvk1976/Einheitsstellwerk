// Signalwinde - Wkladka (Einlage / insert) 2240811
// Drawing 224111 (Page22): Rura bm 20x2 ... 2 - R010 - PN/H-74241
// Tube section: outer dia 20 mm, wall 2 mm (bore 16 mm), length 2 mm
// Scale 1:1, units mm. Axis = Z.

d_outer = 20;   // outer diameter
wall    = 2;    // tube wall thickness
d_inner = d_outer - 2*wall;  // 16 mm bore
length  = 2;    // length along axis

$fn = 180;

difference() {
    cylinder(d = d_outer, h = length);
    translate([0, 0, -1])
        cylinder(d = d_inner, h = length + 2);
}
