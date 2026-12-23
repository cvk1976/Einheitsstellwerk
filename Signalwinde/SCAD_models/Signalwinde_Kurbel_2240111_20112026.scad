// =====================================================================
//  Lever 2240111 (Dzwignia, forging, St2)  --  drawing 224031
//  (Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego, 1960)
//
//  Modelled without the riveted-in pin 2240121: the eye is left as an
//  open 6.2 mm hole with its 75 deg countersink.
//
//  Units: mm, scale 1:1.
//
//  Coordinate system (same as crank_2240091_2240101.scad; X/Y as in the
//  drawing's front view, which looks onto the boss)
//    Z  = shaft axis (boss bore axis). z = 0 is the flat face of the
//         lever, the boss points in +Z.
//    Y  = along the arm, from boss centre (0,0) to the eye (0,40)
//    X  = to the right in the front view
// =====================================================================

/* [General] */
// overall scale factor, e.g. 1/87 for H0
scale_factor = 1;

/* [Arm and eye] */
arm_len      = 40;    // centre distance boss bore - eye
arm_thk      = 8;     // arm thickness
eye_r        = 10;    // R10 at the eye
eye_d        = 6.2;   // hole for the spigot of pin 2240121
// countersink on the boss-side face of the arm. The callout reads
// 6.2/10.5 - 75 deg, but the section view draws it about 2.2 deep,
// i.e. about 9.6 wide; this follows the section view (as for 2240101).
// Set to 10.5 to follow the callout instead.
eye_csk_d    = 9.6;
csk_angle    = 75;    // included angle of the countersink
// > 0: replace the 6.2 hole and its countersink by a plain through
// bore of this diameter (not on the drawing). 0 = eye as drawn.
eye_plain_d  = 0;

/* [Boss] */
boss_d_base  = 36;    // boss diameter at the flat face
boss_d_end   = 33;    // boss diameter at the free end
boss_len     = 24;    // boss length
boss_chamfer = 1;     // 1 x 45 deg
bore_d       = 20;    // 20 H9, fits shaft 2240081

/* [Radial holes in the boss] */
hole_z       = 15;    // distance of both holes from the flat face
// M6 set-screw hole, modelled as a plain tap-drill hole, no thread
m6_d         = 5;
m6_angle     = 120;   // from +X, i.e. 30 deg left of the arm axis
// taper-pin hole 5 mm, taper 1:50, right through boss (and shaft)
pin_d        = 5;     // diameter at the small end
pin_taper    = 1/50;
pin_angle    = 150;   // direction of the large end; the small end
                      // comes out 30 deg below +X

/* [Resolution] */
$fn = 120;

eps = 0.01;

function csk_depth(d_small, d_large) =
    (d_large - d_small) / 2 / tan(csk_angle / 2);

// radius of the tapered boss at height z
function boss_r(z) =
    boss_d_base / 2 + (boss_d_end - boss_d_base) / 2 * z / boss_len;

module blank() {
    // arm: R10 eye joined by tangents to the boss; the boss end of the
    // arm follows the boss taper, so both share one surface
    hull() {
        cylinder(r1 = boss_r(0), r2 = boss_r(arm_thk), h = arm_thk);
        translate([0, arm_len, 0]) cylinder(r = eye_r, h = arm_thk);
    }
    // tapered boss with 1 x 45 chamfer at the free end
    zc = boss_len - boss_chamfer;
    rotate_extrude()
        polygon([[0, 0], [boss_r(0), 0], [boss_r(zc), zc],
                 [boss_r(zc) - boss_chamfer, boss_len], [0, boss_len]]);
}

module eye_hole() {
    d = csk_depth(eye_d, eye_csk_d);
    if (eye_plain_d > 0)
        translate([0, arm_len, -eps])
            cylinder(d = eye_plain_d, h = arm_thk + 2 * eps);
    else translate([0, arm_len, 0]) {
        translate([0, 0, -eps]) cylinder(d = eye_d, h = arm_thk + 2 * eps);
        // countersink opens on the boss-side face (z = arm_thk)
        translate([0, 0, arm_thk - d])
            cylinder(d1 = eye_d,
                     d2 = eye_csk_d + 2 * eps * tan(csk_angle / 2),
                     h = d + eps);
    }
}

// M6 hole: from the bore outwards, one side only
module m6_hole() {
    translate([0, 0, hole_z]) rotate([0, 0, m6_angle]) rotate([0, 90, 0])
        cylinder(d = m6_d, h = boss_d_base / 2 + 2);
}

// taper-pin hole across the full diameter
module pin_hole() {
    r = boss_r(hole_z);      // boss radius where the hole breaks out
    l = r + 3;               // half length of the cutter
    translate([0, 0, hole_z]) rotate([0, 0, pin_angle]) rotate([0, 90, 0])
        cylinder(d1 = pin_d - (l - r) * pin_taper,
                 d2 = pin_d + (l + r) * pin_taper,
                 h = 2 * l, center = true);
}

module lever_2240111() {
    difference() {
        blank();
        translate([0, 0, -eps]) cylinder(d = bore_d, h = boss_len + 2 * eps);
        eye_hole();
        m6_hole();
        pin_hole();
    }
}

scale(scale_factor) lever_2240111();
