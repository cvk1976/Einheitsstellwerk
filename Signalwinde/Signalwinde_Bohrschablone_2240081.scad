// Signalwinde - Bohrschablone (drilling jig) for shaft "Walek" 2240081
// Drawing 224031 (Page14.pdf), shaft modelled at 1:5 from a 4 mm aluminium rod (original dia. 20).
//
// The jig is an open sleeve exactly as long as the rod (91.6 mm).  Slide the
// rod in until it is flush with BOTH end faces.  Six 1.4 mm guide holes lead
// a 1.2 mm drill.  The rod can be pushed out from either end.
//
// All dimensions in mm.  Jig is modelled at final (1:5) size - do NOT scale.

/* [Original shaft, drawing 224031] */
scale_factor   = 1/5;
shaft_len_orig = 458;                       // overall length of 2240081
// hole positions measured from the crank end (left end in the drawing):
// drawing chain: 13 | +196 | +82 | +83 | +32 | +45   (remaining 7 to the far end)
//
// The hole for pawl 2240221 is moved 3.5 mm towards the crank end
// (192.5 instead of 196 from the crank hole, i.e. 205.5 instead of 209),
// so that the 15 mm pawl plate sits centred in the 16 mm slot of frame
// 2240011 when crank lever 2240101 lies against the frame.  On the original
// this hole is drilled at assembly.  All other holes are as drawn, so the
// spacing pawl hole - lever 2240111 hole becomes 85.5 instead of 82.
pawl_hole_shift = -3.5;                     // 0 = as drawn
hole_pos_orig  = [13, 209 + pawl_hole_shift, 291, 374, 406, 451];
// hole direction: 0 = perpendicular to the drawing plane (drawn as circles:
//                     crank hole and the two A-A holes)
//                 90 = in the drawing plane (B-B holes and C-C hole)
hole_rot       = [0, 0, 0, 90, 90, 90];

/* [Jig] */
block_w     = 10;     // square profile, width
block_h     = 10;     // square profile, height
bore_d      = 4.3;    // through bore for the 4 mm rod (20f8 on the drawing, 1:5)
guide_d     = 1.4;    // guide holes for the 1.2 mm drill
entry_chamf = 0.4;    // lead-in chamfer at both ends
// true: crank end of the shaft is flush with the face at X = 0
crank_end_at_x0 = true;

$fn = 64;
eps = 0.01;

rod_len   = shaft_len_orig * scale_factor;          // 91.6
block_len = rod_len;                                 // 91.6, same as the rod

// hole positions along the jig, measured from the face at X = 0
function hole_x(i) =
    scale_factor *
    (crank_end_at_x0 ? hole_pos_orig[i]
                     : shaft_len_orig - hole_pos_orig[i]);

module jig() {
    difference() {
        // block: X = rod axis
        translate([0, -block_w/2, -block_h/2])
            cube([block_len, block_w, block_h]);

        // through bore for the rod
        translate([-eps, 0, 0])
            rotate([0, 90, 0])
                cylinder(d = bore_d, h = block_len + 2*eps);

        // lead-in chamfers at both ends
        translate([block_len - entry_chamf, 0, 0])
            rotate([0, 90, 0])
                cylinder(d1 = bore_d, d2 = bore_d + 2*entry_chamf + 2*eps,
                         h = entry_chamf + eps);
        translate([-eps, 0, 0])
            rotate([0, 90, 0])
                cylinder(d1 = bore_d + 2*entry_chamf + 2*eps, d2 = bore_d,
                         h = entry_chamf + eps);

        // six drill guide holes, right through the block
        for (i = [0 : len(hole_pos_orig) - 1])
            translate([hole_x(i), 0, 0])
                rotate([hole_rot[i], 0, 0])
                    cylinder(d = guide_d,
                             h = max(block_w, block_h) + 2, center = true);
    }
}

jig();

// Hole positions from the face at X = 0:
for (i = [0 : len(hole_pos_orig) - 1])
    echo(str("hole ", i + 1, ": x = ", hole_x(i), " mm, ",
             hole_rot[i] == 0 ? "vertical (Z)" : "horizontal (Y)"));
