// Signalwinde - Dzwignia (Hebel / lever) 2240191
// Drawing 224041 (Page15), forging St2, scale 1:1, units mm
//
// Orientation: flat back face (common to arm and boss) lies on z = 0.
// Big bore 20H9 at the origin, small eye 10H9 at +Y (centre distance 38).

/* [Main dimensions] */
centre_dist   = 38;    // 20H9 bore to 10H9 bore
boss_d        = 36;    // boss outer diameter
boss_h        = 18;    // boss length (total thickness at the big end)
boss_bore_d   = 20;    // 20H9
boss_chamfer  = 1;     // 1 x 45 deg on the free boss face
arm_t         = 8;     // arm / small eye thickness
eye_r         = 10;    // small eye outer radius
eye_bore_d    = 10;    // 10H9, takes pin 2240181

/* [Cross hole for securing pin 2240181 (drilled at assembly)] */
cross_hole    = true;
cross_d       = 4.2;   // dia 4.2
csk_d         = 7;     // countersink dia 7
csk_angle     = 75;    // included angle
cross_z       = 4;     // from the back face (mid thickness of the arm)

/* [Resolution] */
$fa = 2;
$fs = 0.25;

eps = 0.01;

// Arm outline: two circles joined by their outer tangents
module arm_2d() {
    hull() {
        circle(d = boss_d);
        translate([0, centre_dist]) circle(r = eye_r);
    }
}

// Boss with 1x45 chamfer on its free (top) face
module boss() {
    cylinder(d = boss_d, h = boss_h - boss_chamfer);
    translate([0, 0, boss_h - boss_chamfer])
        cylinder(d1 = boss_d, d2 = boss_d - 2 * boss_chamfer, h = boss_chamfer);
}

// Half width of the arm outline at the height of the small eye centre
function flank_x() =
    let (a = asin((boss_d / 2 - eye_r) / centre_dist))
    eye_r / cos(a);

// One countersink cone, apex pointing to -X, large end at x = 0
module csk_cone() {
    depth = (csk_d - cross_d) / 2 / tan(csk_angle / 2);
    rotate([0, 90, 0]) {
        translate([0, 0, -depth])
            cylinder(d1 = cross_d, d2 = csk_d, h = depth + eps);
        cylinder(d = csk_d, h = 5);          // clear anything outside
    }
}

module cross_hole_cut() {
    fx = flank_x();
    translate([0, centre_dist, cross_z]) {
        rotate([0, 90, 0])
            cylinder(d = cross_d, h = 2 * fx + 2, center = true);
        translate([ fx - 0.3, 0, 0]) csk_cone();
        translate([-fx + 0.3, 0, 0]) mirror([1, 0, 0]) csk_cone();
    }
}

module hebel_2240191(cross_hole = cross_hole) {
    difference() {
        union() {
            linear_extrude(height = arm_t) arm_2d();
            boss();
        }
        // 20H9 bore
        translate([0, 0, -1]) cylinder(d = boss_bore_d, h = boss_h + 2);
        // 10H9 bore
        translate([0, centre_dist, -1]) cylinder(d = eye_bore_d, h = arm_t + 2);
        if (cross_hole) cross_hole_cut();
    }
}

hebel_2240191();
