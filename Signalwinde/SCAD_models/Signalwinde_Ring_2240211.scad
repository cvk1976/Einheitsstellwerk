// Signalwinde - Pierscien (Ring) 2240211
// Drawing 224041 (Page15), drawn bar dia 26 x 10, St4, scale 1:1, units mm
//
// Orientation: ring axis = Z, ring lies on z = 0.
// The pin hole axis runs along X.

/* [Main dimensions] */
outer_d    = 26;    // dia 26
bore_d     = 20;    // 20H9
width      = 10;    // ring length

/* [Pin hole (drilled at assembly)] */
pin_hole    = true;
pin_d       = 4;     // dia 4
pin_offset  = 4.5;   // hole axis from the top face (z = width)
pin_through = true;  // true: through both walls, false: one wall only

/* [Resolution] */
$fa = 2;
$fs = 0.2;

module ring_2240211(pin_hole = pin_hole) {
    difference() {
        cylinder(d = outer_d, h = width);
        translate([0, 0, -1]) cylinder(d = bore_d, h = width + 2);
        if (pin_hole)
            translate([0, 0, width - pin_offset])
                rotate([0, 90, 0])
                    cylinder(d = pin_d, h = outer_d + 2, center = pin_through);
    }
}

ring_2240211();
