// Signalwinde - Zapadka (pawl) 2240351
// Drawing 224051 (Page16), forging, St4
// All dimensions in mm, scale 1:1
//
// Coordinates: bore axis = Z, origin on the bore axis at the face where the
// boss stands 2 mm proud of the arm. +Y points to the lug with the 5H9 hole,
// -Y to the pawl tip. The drawing's front view looks at the z = boss_len face.

boss_d     = 27;    // dia 27 boss
boss_len   = 22;    // overall width of boss
bore_d     = 16;    // 16H9
lug_dist   = 22;    // bore axis -> 5H9 hole axis
lug_r      = 5;     // R5 lug end
lug_hole_d = 5;     // 5H9
lug_thick  = 8;     // lug thickness
lug_mid    = 11;    // lug centre plane, measured from the z = 0 face
slot_w     = 2.5;   // slot in the lug
tip_dist   = 36.5;  // bore axis -> pawl tip
tip_w      = 11;    // width of arm where the point starts
tip_h      = 7;     // height of the point
arm_step   = 2;     // arm set back from the z = 0 face
// The slot only splits the lug; the boss stays a full cylinder, so the slot
// floor is the boss surface (side view shows the boss outline inside the slot).

$fn = 180;
eps = 0.01;

module boss_2d() { circle(d = boss_d); }

module lug_2d() {                 // upper lobe: tangent lines boss -> R5 end
    hull() {
        boss_2d();
        translate([0, lug_dist]) circle(r = lug_r);
    }
}

module arm_2d() {                 // lower lobe: tangent lines boss -> pointed tip
    hull() {
        boss_2d();
        polygon([
            [-tip_w/2, -(tip_dist - tip_h)],
            [ tip_w/2, -(tip_dist - tip_h)],
            [ 0,       -tip_dist]
        ]);
    }
}

module zapadka_2240351() {
    difference() {
        union() {
            // pawl arm, 20 thick, flush with the z = boss_len face
            translate([0, 0, arm_step])
                linear_extrude(boss_len - arm_step) arm_2d();
            // lug, 8 thick, centred 11 from the z = 0 face, with slot 2.5
            difference() {
                translate([0, 0, lug_mid - lug_thick/2])
                    linear_extrude(lug_thick) lug_2d();
                translate([-boss_d, 0, lug_mid - slot_w/2])
                    cube([2*boss_d, lug_dist + lug_r + 1, slot_w]);
            }
            cylinder(d = boss_d, h = boss_len);
        }
        // bore 16H9
        translate([0, 0, -eps]) cylinder(d = bore_d, h = boss_len + 2*eps);
        // hole 5H9 in the lug
        translate([0, lug_dist, -eps]) cylinder(d = lug_hole_d, h = boss_len + 2*eps);
    }
}

zapadka_2240351();
