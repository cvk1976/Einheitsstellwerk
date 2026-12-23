// Pierscien (ring) 2240491  (drawing 224061)
// From dia 75 bar, St4. Units: mm, scale 1:1.
//
// Coordinate system: axis = Z, the chamfered face lies on Z = 0.
// X/Y as in the front view of the drawing (Y up, the 16 mm notch at -Y).
// The 74f8 outside fits the 74H9 bore of ring 2240501.
//
// (drawing) = dimensioned on the sheet, (derived) = taken from the views.

/* [Resolution] */
$fn = 200;

/* [Dimensions] */
outer_d    = 74;     // (drawing) 74f8
groove_d   = 72;     // (drawing) dia 72
thickness  = 19;     // (drawing) 19
flange_t   = 6;      // (drawing) 6
groove_w   = 7;      // (drawing) 7
chamfer    = 1;      // (drawing) 1 x 45 deg
bore_d     = 40;     // (drawing) 40H9
key_w      = 12;     // (drawing) 12F9
key_span   = 47.4;   // (drawing) 47.4H9 across both keyways
notch_w    = 16;     // (drawing) 16H9
notch_span = 46.5;   // (drawing) 46.5N10 from the top of the bore to the notch floor

notch_y = -(notch_span - bore_d / 2);   // -26.5

module pierscien_491() {
    difference() {
        // turned outside: chamfer, flange, groove, flange
        rotate_extrude()
            polygon([
                [0, 0], [outer_d / 2 - chamfer, 0], [outer_d / 2, chamfer],
                [outer_d / 2, flange_t], [groove_d / 2, flange_t],
                [groove_d / 2, flange_t + groove_w], [outer_d / 2, flange_t + groove_w],
                [outer_d / 2, thickness], [0, thickness]
            ]);
        // bore with two keyways
        translate([0, 0, -1]) linear_extrude(height = thickness + 2) {
            circle(d = bore_d);
            square([key_span, key_w], center = true);
        }
        // notch open to the outside
        translate([-notch_w / 2, notch_y - outer_d, -1])
            cube([notch_w, outer_d, thickness + 2]);
    }
}

pierscien_491();
