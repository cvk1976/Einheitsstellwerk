// Pierscien (ring / cup) 2240501  (drawing 224061)
// From dia 85 bar, St4. Units: mm, scale 1:1.
//
// Coordinate system: axis = Z, the closed back face lies on Z = 0, the open
// side of the cup faces +Z. X/Y as in the front view of the drawing, which
// looks into the open side (Y up, the 18 mm notch at -Y, rim slot at +X).
// Pin 2240521 sits in the countersunk hole and points to -Z.
//
// (drawing) = dimensioned on the sheet, (derived) = taken from the views.

/* [Resolution] */
$fn = 200;

/* [Output] */
model_scale = 1;     // 1 = full size; e.g. 1/5 for a 1:5 model

/* [Dimensions] */
outer_d     = 84;    // (drawing) 84
thickness   = 25;    // (drawing) 25
bore_d      = 74;    // (drawing) 74H9
bore_depth  = 18.5;  // (drawing) 18.5
hole_d      = 45;    // (drawing) 45
notch_w     = 18;    // (drawing) 18
notch_y     = -35;   // (drawing) 35 below the axis
rim_slot_w  = 18;    // (drawing) 18
rim_slot_depth = 10; // (drawing) 10 from the open face

/* [Pin hole] */
pin_r       = 30;    // (drawing) 30
pin_angle   = 45;    // (drawing) 45 deg
pin_d       = 5.2;   // (drawing) dia 5.2
pin_csk_d   = 8.8;   // (drawing) 8.8; no countersink is cut if this is not larger than pin_d
pin_csk_ang = 75;    // (drawing) 75 deg, on the inside of the cup

/* [Radial hole] */
rad_d       = 4;     // (drawing) dia 4
rad_csk_d   = 6;     // (drawing) 6
rad_csk_ang = 120;   // (drawing) 120 deg, on the outside
rad_from_open = 9.5; // (drawing) 9.5 from the open face

floor_t = thickness - bore_depth;   // 6.5 back plate

module pierscien_501() {
    difference() {
        cylinder(d = outer_d, h = thickness);
        translate([0, 0, floor_t]) cylinder(d = bore_d, h = bore_depth + 1);
        translate([0, 0, -1]) cylinder(d = hole_d, h = thickness + 2);

        // notch at the bottom, through the whole thickness
        translate([-notch_w / 2, notch_y - outer_d, -1])
            cube([notch_w, outer_d, thickness + 2]);

        // slot through the rim at +X
        translate([hole_d / 2, -rim_slot_w / 2, thickness - rim_slot_depth])
            cube([outer_d, rim_slot_w, rim_slot_depth + 1]);

        // pin hole, countersunk from the inside of the cup
        rotate(pin_angle) translate([pin_r, 0, 0]) {
            translate([0, 0, -1]) cylinder(d = pin_d, h = floor_t + 2);
            if (pin_csk_d > pin_d) {
                csk_h = (pin_csk_d - pin_d) / 2 / tan(pin_csk_ang / 2);
                translate([0, 0, floor_t - csk_h])
                    cylinder(d1 = pin_d, d2 = pin_csk_d, h = csk_h + 0.001);
            }
        }

        // radial hole at the top, countersunk from the outside
        translate([0, 0, thickness - rad_from_open]) rotate([-90, 0, 0]) {
            cylinder(d = rad_d, h = outer_d);
            csk_h = (rad_csk_d - rad_d) / 2 / tan(rad_csk_ang / 2);
            // the rim is curved, so start the cone slightly outside
            translate([0, 0, outer_d / 2 - csk_h - 0.15])
                cylinder(d1 = rad_d, d2 = rad_csk_d + 2 * 1.0 * tan(rad_csk_ang / 2),
                         h = csk_h + 1.0);
        }
    }
}

scale(model_scale) pierscien_501();
