// ---------------------------------------------------------------------------
// Lozysko 2240031 (bearing plate) with welded inserts 2240041 and 2240051
// Source: drawing 224021, Warszawskie Biuro Studiow i Projektow Budownictwa
//         Kolejowego, 1960.  Pins 2240061 / 2240071 intentionally omitted.
//
// Units: mm
// Coordinates: X = across the plate (left -> right as in the front view)
//              Y = up the plate (0 = bottom edge, 260 = top edge)
//              Z = thickness. Plate occupies Z = 0..10.
//                  Z = 10 is the face seen in the drawing's front view.
//                  Inserts are welded to the rear face (Z = 0) and extend to -Z.
// ---------------------------------------------------------------------------

/* [Display] */
show_plate      = true;
show_insert_41  = true;
show_insert_51  = true;
// true  = weld-prep chamfers filled by the weld and machined flush ("Spoine obrobic")
// false = bare inserts with their 2x45 deg weld-prep chamfers visible
weld_filled     = true;

/* [Plate 2240031] */
plate_w   = 90;
plate_h   = 260;
plate_t   = 10;

bore_d        = 20;    // 20H9, two bores
bore_top_x    = 36;    // section line C-C steps 4 mm left of the 40 mm centreline here
bore_top_y    = 38;    // all *_y values below are measured from the TOP edge, as dimensioned
bore_low_x    = 40;
bore_low_y    = 38 + 170;

pin6_d        = 6.2;   // dia 6.2 / 12 - 90 deg, countersunk on the rear face (for pin 2240061)
pin6_cs_d     = 12;
pin6_x        = 40;
pin6_y        = 38 + 39;

pin8_d        = 8.2;   // dia 8.2 / 16 - 90 deg, countersunk on the rear face (for pin 2240071)
pin8_cs_d     = 16;
pin8_x        = 40;
pin8_y        = 38 + 103;

ins_hole_d    = 14;    // dia 14 / 25 - 90 deg, drilled together with the inserts,
ins_hole_cs_d = 25;    // countersunk on the front face

h41_x = 40 - 17;       // hole through insert 2240041
h41_y = 38 + 62;
h51_x = 40 - 8;        // hole through insert 2240051
h51_y = 38 + 170 + 34;

groove_w      = 3;     // slot across the full width on the front face
groove_depth  = 6;
groove_bottom = 2.5;   // material left below the slot

/* [Insert 2240041] */
i41_w = 40;  i41_h = 30;  i41_t = 25;
i41_hole_from_left = 15;  i41_hole_from_bottom = 15;

/* [Insert 2240051] */
i51_w = 40;  i51_h = 25;  i51_t = 13;
i51_hole_from_left = 24;  i51_hole_from_bottom = 15;

insert_chamfer = 2;    // 2 x 45 deg on the four edges of the welded face

/* [Quality] */
$fn = 96;
eps = 0.01;

// ---------------------------------------------------------------------------
function Y(y_from_top) = plate_h - y_from_top;

// Through hole along Z from z0 to z1 with a 90 deg countersink of diameter cs_d.
// cs_at_top = true  -> countersink opens at z1,  false -> opens at z0
module csk_hole(d, cs_d, z0, z1, cs_at_top) {
    cs_depth = (cs_d - d) / 2;                 // 90 deg included angle
    translate([0, 0, z0 - eps]) cylinder(d = d, h = z1 - z0 + 2 * eps);
    if (cs_at_top)
        translate([0, 0, z1 - cs_depth])
            cylinder(d1 = d, d2 = cs_d + 2 * eps, h = cs_depth + eps);
    else
        translate([0, 0, z0 - eps])
            cylinder(d1 = cs_d + 2 * eps, d2 = d, h = cs_depth + eps);
}

// Rectangular insert, welded face at Z = 0, body towards -Z.
// Origin at the insert's lower-left corner (as seen in the front view).
module insert_block(w, h, t) {
    if (weld_filled) {
        translate([0, 0, -t]) cube([w, h, t]);
    } else {
        c = insert_chamfer;
        hull() {
            translate([0, 0, -t]) cube([w, h, t - c]);
            translate([c, c, -eps]) cube([w - 2 * c, h - 2 * c, eps]);
        }
    }
}

// Lower-left corner positions of the inserts on the plate
i41_x0 = h41_x - i41_hole_from_left;           // = 8
i41_y0 = Y(h41_y) - i41_hole_from_bottom;      // top edge ends up 47 below the upper bore axis
i51_x0 = h51_x - i51_hole_from_left;           // = 8
i51_y0 = Y(h51_y) - i51_hole_from_bottom;      // top edge ends up 24 below the lower bore axis

module plate_body() {
    difference() {
        cube([plate_w, plate_h, plate_t]);
        // slot near the bottom edge, open to the front face
        translate([-eps, groove_bottom, plate_t - groove_depth])
            cube([plate_w + 2 * eps, groove_w, groove_depth + eps]);
    }
}

module all_holes() {
    // 20H9 bores
    translate([bore_top_x, Y(bore_top_y), -eps]) cylinder(d = bore_d, h = plate_t + 2 * eps);
    translate([bore_low_x, Y(bore_low_y), -eps]) cylinder(d = bore_d, h = plate_t + 2 * eps);
    // pin holes, countersunk from the rear face
    translate([pin6_x, Y(pin6_y), 0]) csk_hole(pin6_d, pin6_cs_d, 0, plate_t, false);
    translate([pin8_x, Y(pin8_y), 0]) csk_hole(pin8_d, pin8_cs_d, 0, plate_t, false);
    // holes drilled through plate + insert together, countersunk from the front face
    translate([h41_x, Y(h41_y), 0]) csk_hole(ins_hole_d, ins_hole_cs_d, -i41_t, plate_t, true);
    translate([h51_x, Y(h51_y), 0]) csk_hole(ins_hole_d, ins_hole_cs_d, -i51_t, plate_t, true);
}

module assembly() {
    difference() {
        union() {
            if (show_plate)     color("lightsteelblue") plate_body();
            if (show_insert_41) color("goldenrod")
                translate([i41_x0, i41_y0, 0]) insert_block(i41_w, i41_h, i41_t);
            if (show_insert_51) color("darkorange")
                translate([i51_x0, i51_y0, 0]) insert_block(i51_w, i51_h, i51_t);
        }
        all_holes();
    }
}

assembly();
