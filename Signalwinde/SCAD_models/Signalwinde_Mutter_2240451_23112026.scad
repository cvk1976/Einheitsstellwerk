// Nakretka (nut) 2240451  (drawing 224061)
// From dia 40 bar, St4. Units: mm, scale 1:1.
//
// Coordinate system: thread axis = Z, the plain face lies on Z = 0, the
// slotted face is on top. X/Y as in the front view of the drawing (Y up).
//
// (drawing) = dimensioned on the sheet, (derived) = taken from the views.

/* [Resolution] */
$fn = 160;

/* [Options] */
with_small_holes = true;   // the two M3 holes (plain tap-drill holes)

/* [Dimensions] */
outer_d    = 38.5;   // (drawing) 38.5
thickness  = 9;      // (drawing) 9
thread_d   = 22;     // (drawing) M22x1.5
thread_p   = 1.5;
// The thread itself is not modelled; the bore is the tap-drill size.
bore_d     = thread_d - thread_p;   // 20.5
slot_w     = 10.5;   // (drawing) 10.5  slot across the face
slot_depth = 2.5;    // (drawing) 2.5
hole_span  = 30;     // (drawing) 30  between the M3 holes
m3_drill   = 2.5;    // M3 tap drill

module nakretka() {
    difference() {
        cylinder(d = outer_d, h = thickness);
        translate([0, 0, -1]) cylinder(d = bore_d, h = thickness + 2);
        // slot across the top face, running along Y
        translate([-slot_w / 2, -outer_d, thickness - slot_depth])
            cube([slot_w, 2 * outer_d, slot_depth + 1]);
        if (with_small_holes)
            for (y = [-hole_span / 2, hole_span / 2])
                translate([0, y, -1]) cylinder(d = m3_drill, h = thickness + 2);
    }
}

nakretka();
