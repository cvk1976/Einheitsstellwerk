// Sprzeglo (coupling) 2240431  (drawing 224061)
// Forging St4 - claw coupling that engages the clutch face of Korpus 2240421.
// Units: mm, scale 1:1.
//
// Coordinate system - the same as korpus_2240421.scad, so both parts are
// already in their engaged position when loaded together:
//   X : along the bore axis. X = 0 is the face the claws stand on; it sits
//       against the claw tips of the Korpus. The disc is at X < 0, the claws
//       reach to X = +4.5 into the Korpus.
//   Y : across,  Z : up (bore axis at Z = 0, the 16 mm slot points to -Z)
//
// Values marked (drawing) are dimensioned on the sheet; (derived) ones are
// taken from the geometry of the views.

/* [Resolution] */
$fn = 120;

/* [Options] */
with_tapped_holes = true;   // two radial M4 holes (plain tap-drill holes)
m4_drill          = 3.3;
// Extra play on each claw flank, in degrees. 0 = as drawn.
// For a printed pair try 1 (about 0.3 to 0.45 mm per flank).
claw_clearance    = 0;

/* [Disc] */
disc_d     = 52;     // (drawing) 52
disc_t     = 13;     // (drawing) 13
hole_d     = 24;     // (drawing) dia 24H9
recess_d   = 32;     // (drawing) 32
recess_t   = 1;      // (drawing) 1
cross_d    = 6;      // (drawing) dia 6 cross hole
hole_back  = 6.5;    // (drawing) 6.5 from the back face to the M4 / dia 6 holes
rad_hole_span = 24;  // (drawing) 24 between the two M4 holes

/* [Claws] */
total_t       = 17.5;  // (drawing) 17.5 -> claw height 4.5
claw_ang_tip  = 48;    // (drawing) 48 deg  claw width at its tip
claw_ang_root = 68;    // (drawing) 68 deg  claw width at its root

/* [Skirt] */
skirt_t     = 11.5;  // (drawing) 11.5 thickness of the outer lugs
skirt_w     = 60;    // (drawing) 60
lug_r       = 40;    // (drawing) R40 underside of the outer lugs
pad_r       = 32;    // (drawing) R32 underside of the centre pad
lug_inner_w = 40;    // (drawing) 40
pad_outer_w = 36;    // (drawing) 36
pad_w       = 26;    // (drawing) 26 full-thickness centre pad
slot_w      = 16;    // (drawing) 16
slot_z      = -27;   // (drawing) 27
pad_shoulder_z = -22; // (derived) where the 26 wide pad starts to flare out to the disc

claw_h = total_t - disc_t;
eps = 0.01;

// ---------- 2D profiles in (Y,Z) ----------

function arc_z(r, y) = -sqrt(r * r - y * y);

module slot_2d() {
    translate([-slot_w / 2, slot_z - 100]) square([slot_w, 100]);
}

// Full outline: disc, tangent flanks down to 60 wide, R40 lugs, R32 centre.
module skirt_profile() {
    zc = arc_z(lug_r, skirt_w / 2);          // corner height of the lugs
    difference() {
        union() {
            hull() {
                circle(d = disc_d);
                translate([-skirt_w / 2, zc]) square([skirt_w, eps]);
            }
            intersection() {
                circle(r = lug_r);
                translate([-skirt_w / 2, -lug_r - 1]) square([skirt_w, lug_r + 1 + zc + eps]);
            }
        }
        // step from the R40 lugs up to the R32 centre
        difference() {
            polygon([
                [-pad_outer_w / 2, arc_z(pad_r, pad_outer_w / 2)],
                [-lug_inner_w / 2, arc_z(lug_r, lug_inner_w / 2)],
                [-lug_inner_w / 2, -lug_r - 2],
                [ lug_inner_w / 2, -lug_r - 2],
                [ lug_inner_w / 2, arc_z(lug_r, lug_inner_w / 2)],
                [ pad_outer_w / 2, arc_z(pad_r, pad_outer_w / 2)]
            ]);
            circle(r = pad_r);
        }
        slot_2d();
    }
}

// Full-thickness part: disc plus the 26 wide centre pad.
module front_profile() {
    c = disc_d / 2 * cos(45);
    difference() {
        union() {
            circle(d = disc_d);
            intersection() {
                circle(r = pad_r);
                polygon([
                    [0, 0], [-c, -c], [-pad_w / 2, pad_shoulder_z],
                    [-pad_w / 2, -pad_r - 1], [pad_w / 2, -pad_r - 1],
                    [pad_w / 2, pad_shoulder_z], [c, -c]
                ]);
            }
        }
        slot_2d();
    }
}

module along_x(x0, len) {
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = len) children();
}

// Annular sector with finely divided radial edges, so that the twisted
// (helical) claw flanks are meshed accurately and identically in both parts.
function sector_pts(r0, r1, a0, a1, nr = 12, da = 3) = concat(
    [for (i = [0:nr]) let(r = r0 + (r1 - r0) * i / nr) [r * cos(a0), r * sin(a0)]],
    [for (a = [a0 + da:da:a1 - da]) [r1 * cos(a), r1 * sin(a)]],
    [for (i = [nr:-1:0]) let(r = r0 + (r1 - r0) * i / nr) [r * cos(a1), r * sin(a1)]],
    [for (a = [a1 - da:-da:a0 + da]) [r0 * cos(a), r0 * sin(a)]]);

// One claw, built along local Z and centred on local +Y.
// Helical flanks: wide at the root, narrow at the tip.
module claw() {
    a_root = claw_ang_root / 2 - claw_clearance;   // half width at the root
    a_tip  = claw_ang_tip / 2 - claw_clearance;    // half width at the tip
    tw     = a_root - a_tip;
    r0 = recess_d / 2 - 2;
    r1 = disc_d / 2 + 4;
    intersection() {
        linear_extrude(height = claw_h, twist = -tw, slices = 60)
            polygon(sector_pts(r0, r1, 90 - a_root, 90 - a_root + 150));
        linear_extrude(height = claw_h, twist = tw, slices = 60)
            polygon(sector_pts(r0, r1, 90 + a_root - 150, 90 + a_root));
        linear_extrude(height = claw_h)
            difference() { circle(d = disc_d); circle(d = recess_d); }
    }
}

module sprzeglo() {
    difference() {
        union() {
            along_x(-disc_t, skirt_t) skirt_profile();
            along_x(-disc_t, disc_t) front_profile();
            // claws on the left and right; local Z -> +X, local Y -> Y
            translate([-eps, 0, 0]) rotate([0, 90, 0]) {
                claw();
                rotate(180) claw();
            }
        }

        // bore and the shallow dia 32 recess in the claw-side face
        translate([-disc_t - 1, 0, 0]) rotate([0, 90, 0]) cylinder(d = hole_d, h = total_t + 2);
        translate([-recess_t, 0, 0]) rotate([0, 90, 0]) cylinder(d = recess_d, h = recess_t + 1);

        // dia 6 cross hole
        translate([-disc_t + hole_back, 0, 0]) rotate([90, 0, 0])
            cylinder(d = cross_d, h = skirt_w + 2, center = true);

        if (with_tapped_holes) {
            a = asin((rad_hole_span / 2) / (disc_d / 2));
            for (s = [-1, 1])
                rotate([s * a, 0, 0]) translate([-disc_t + hole_back, 0, hole_d / 2 - 2])
                    cylinder(d = m4_drill, h = disc_d / 2);
        }
    }
}

print_scale = 1/5;   // 1:5 print scale
scale(print_scale) sprzeglo();
