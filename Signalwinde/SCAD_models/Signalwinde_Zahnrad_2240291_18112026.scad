// Part 2240291 "Ogranicznik" (limiter / stop) - forging, St2
// Modelled from drawing sheet 224051 (Warszawskie Biuro Studiow i Projektow
// Budownictwa Kolejowego). All dimensions in mm, nominal sizes (fits ignored).
//
// Axis of the part = Z. Keyway points to +Y, as in the front view.

/* [Hub] */
bore_d        = 20;    // 20H9 bore
hub_d         = 37;    // 37f8 hub
total_len     = 23;    // overall length along the axis
hub_chamfer   = 0.5;   // 0,5 x 45deg on hub outer edges
bore_chamfer  = 1;     // 1 x 45deg on bore edges

/* [Keyway] */
key_w         = 6;     // 6N9 keyway width
key_h         = 22.5;  // 22,5H10: far side of bore to keyway bottom

/* [Toothed flange] */
flange_t      = 12;    // flange / tooth thickness
flange_offset = 3;     // 23 - 12 - 8: hub projection on the short side
root_d        = 55;    // diameter at the bottom of the gaps
tip_d         = 78;    // diameter over the teeth
teeth         = 4;     // teeth on the 45deg diagonals, 90deg apart
gap_angle     = 65;    // included angle of each gap (radial flanks)

/* [Quality] */
$fn = 180;

tooth_angle = 360 / teeth - gap_angle;   // 25deg -> 17 wide at tip, 12 at root
eps = 0.01;

// Circular sector, centred on the +X axis
module sector(r, angle, steps = 24) {
    polygon(concat(
        [[0, 0]],
        [for (i = [0 : steps])
            let (a = -angle / 2 + angle * i / steps)
            [r * cos(a), r * sin(a)]]
    ));
}

// 2D outline of the flange: root disc plus radial-flank teeth
module flange_profile() {
    circle(d = root_d);
    for (i = [0 : teeth - 1])
        rotate(45 + i * 360 / teeth)
            sector(tip_d / 2, tooth_angle);
}

// Hub with bore, turned profile including all four chamfers
module hub() {
    ri = bore_d / 2;
    ro = hub_d / 2;
    rotate_extrude()
        polygon([
            [ri + bore_chamfer, 0],
            [ro - hub_chamfer,  0],
            [ro,                hub_chamfer],
            [ro,                total_len - hub_chamfer],
            [ro - hub_chamfer,  total_len],
            [ri + bore_chamfer, total_len],
            [ri,                total_len - bore_chamfer],
            [ri,                bore_chamfer]
        ]);
}

module ogranicznik_2240291() {
    difference() {
        union() {
            hub();
            translate([0, 0, flange_offset])
                linear_extrude(flange_t)
                    difference() {
                        flange_profile();
                        circle(d = bore_d + 2);   // keep flange clear of the bore
                    }
        }
        // Keyway, full length
        translate([-key_w / 2, 0, -eps])
            cube([key_w, key_h - bore_d / 2, total_len + 2 * eps]);
    }
}

ogranicznik_2240291();
