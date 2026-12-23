// Podkladka (washer) 2240461  (drawing 224061)
// From dia 40 bar, St4. Units: mm, scale 1:1.
//
// Coordinate system: axis = Z, the flat face lies on Z = 0, the raised rib is
// on top. X/Y as in the front view of the drawing (Y up, tongue at +Y).
// The rib (10 wide, 1.5 high) drops into the 10.5 x 2.5 slot of nut 2240451;
// the tongue reaches into the bore to engage a keyway in the shaft.
//
// (drawing) = dimensioned on the sheet, (derived) = taken from the views.

/* [Resolution] */
$fn = 160;

/* [Options] */
with_small_holes = true;

/* [Dimensions] */
outer_d     = 38.5;  // (drawing) 38.5
bore_d      = 23;    // (drawing) 23
plate_t     = 2.5;   // (drawing) 2.5
total_t     = 4;     // (drawing) 4   plate plus rib
rib_w       = 10;    // (drawing) 10
tongue_span = 19;    // (drawing) 19  from the far side of the bore to the tongue tip
tongue_r    = 4;     // (drawing) R4 nose of the tongue
hole_span   = 30;    // (drawing) 30
hole_d      = 3.4;   // (derived) clearance for the M3 screws of the nut

tongue_tip_y = tongue_span - bore_d / 2;   // 7.5 above the axis

module rounded_tongue() {
    // circular R4 nose; with the drawing's numbers its centre lies exactly on
    // the edge of the bore (19 - 11.5 + 4 = 11.5), so it blends into the rib
    translate([0, tongue_tip_y + tongue_r]) circle(r = tongue_r);
}

module podkladka() {
    difference() {
        union() {
            // plate
            linear_extrude(height = plate_t)
                difference() { circle(d = outer_d); circle(d = bore_d); }
            // rib across the face, full thickness, interrupted by the bore
            linear_extrude(height = total_t)
                intersection() {
                    circle(d = outer_d);
                    difference() {
                        translate([-rib_w / 2, -outer_d]) square([rib_w, 2 * outer_d]);
                        circle(d = bore_d);
                    }
                }
            // tongue reaching into the bore
            linear_extrude(height = total_t)
                intersection() { circle(d = outer_d); rounded_tongue(); }
        }
        if (with_small_holes)
            for (y = [-hole_span / 2, hole_span / 2])
                translate([0, y, -1]) cylinder(d = hole_d, h = total_t + 2);
    }
}

podkladka();
