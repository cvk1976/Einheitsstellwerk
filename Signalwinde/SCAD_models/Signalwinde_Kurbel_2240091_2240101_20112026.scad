// =====================================================================
//  Hand crank assembly  --  drawing 224031 (Warszawskie Biuro Studiow
//  i Projektow Budownictwa Kolejowego, 1960)
//
//    2240091  Raczka   (handle, turned, St37)
//    2240101  Dzwignia (lever, forging, St2)
//
//  assembled as shown in the overlay at the left end of shaft 2240081:
//  the handle spigot passes through the small eye of the lever; the
//  75 deg countersink on the lever's flat face is left open around it.
//  On the drawing the spigot is 12 mm long (4 mm proud of the 8 mm arm,
//  to be riveted over); here it defaults to 8 mm so it ends flush with
//  the flat face and the part can be printed lying on that face.
//
//  Units: mm, scale 1:1.
//
//  Coordinate system
//    Z  = shaft axis (boss bore axis). z = 0 is the flat (back) face of
//         the lever; boss and handle both point in +Z, i.e. towards the
//         end of the shaft, as in the overlay.
//    Y  = along the lever arm, from boss centre (0,0) to handle eye (0,100)
//    X  = axis of the 5 mm cross-pin hole
// =====================================================================

/* [What to build] */
part    = "assembly";   // ["assembly", "handle", "lever"]
// true : handle and lever fused into one solid (the 0.1 mm clearance
//        between spigot and eye is filled)
// false: two separate bodies with the clearance as drawn
fused = true;
// overall scale factor, e.g. 1/87 for H0
scale_factor = 1;

/* [Lever 2240101] */
arm_len      = 100;   // centre distance boss bore - handle eye
arm_thk      = 8;     // arm thickness
eye_r        = 10;    // R10 at the handle end
eye_d        = 8.2;   // hole for handle spigot
// countersink at the eye. The callout reads 8.2/14 - 75 deg, but the
// section view draws it about 11.7 wide and 2.3 deep; this follows the
// section view. Set to 14 to follow the callout instead.
eye_csk_d    = 11.7;
boss_d_base  = 36;    // boss diameter at the flat face
boss_d_end   = 33;    // boss diameter at the free end
boss_len     = 24;    // boss length
boss_chamfer = 1;     // 1 x 45 deg
bore_d       = 20;    // 20 H9, fits shaft 2240081
pin_d        = 5;     // cross-pin hole
pin_csk_d    = 8.8;   // countersink 5/8.8 - 75 deg
pin_z        = 12;    // pin hole distance from the flat face
csk_angle    = 75;    // included angle of both countersinks

/* [Handle 2240091] */
h_grip_len   = 70;    // grip, collar face to tip (86 - 12 - 4)
h_spigot_d   = 8;
// drawing: 12 (protrudes 4 mm through the arm). 8 = flush with the
// flat face, for printing
h_spigot_len = 8;
h_collar_d   = 20;
h_collar_thk = 4;
h_grip_d     = 20;    // largest grip diameter
h_tip_r      = 10;    // R10 spherical end
h_neck_r     = 3;     // R3 fillet between grip and collar (gives d14 neck)

/* [Resolution] */
$fn = 120;

eps = 0.01;

// ---------------------------------------------------------------------
// helpers
// ---------------------------------------------------------------------
function csk_depth(d_small, d_large) =
    (d_large - d_small) / 2 / tan(csk_angle / 2);

function arc_pts(c, r, a0, a1, n = 24) =
    [for (i = [0:n]) let (a = a0 + (a1 - a0) * i / n)
        [c[0] + r * cos(a), c[1] + r * sin(a)]];

// ---------------------------------------------------------------------
// 2240101  lever
// ---------------------------------------------------------------------
module lever_blank() {
    r0 = boss_d_base / 2;
    r1 = boss_d_end / 2;
    // arm: R10 eye joined by tangents to the boss. The boss end of the
    // arm follows the boss taper, so arm and boss share one surface
    // around the outer rounding (no step at the arm's top face).
    hull() {
        cylinder(r1 = r0, r2 = r0 + (r1 - r0) * arm_thk / boss_len,
                 h = arm_thk);
        translate([0, arm_len, 0]) cylinder(r = eye_r, h = arm_thk);
    }
    // tapered boss with 1 x 45 chamfer at the free end
    zc = boss_len - boss_chamfer;
    rc = r0 + (r1 - r0) * zc / boss_len;
    rotate_extrude()
        polygon([[0, 0], [r0, 0], [rc, zc],
                 [rc - boss_chamfer, boss_len], [0, boss_len]]);
}

module eye_hole() {
    d = csk_depth(eye_d, eye_csk_d);
    translate([0, arm_len, 0]) {
        translate([0, 0, -eps]) cylinder(d = eye_d, h = arm_thk + 2 * eps);
        // countersink opens on the flat face (z = 0)
        translate([0, 0, -eps])
            cylinder(d1 = eye_csk_d + 2 * eps * tan(csk_angle / 2),
                     d2 = eye_d, h = d + eps);
    }
}

module pin_hole() {
    r_surf = boss_d_base / 2
           + (boss_d_end - boss_d_base) / 2 * pin_z / boss_len;
    d      = csk_depth(pin_d, pin_csk_d);
    extra  = 3;                       // run the cone out past the surface
    translate([0, 0, pin_z]) rotate([0, 90, 0]) {
        cylinder(d = pin_d, h = boss_d_base + 2, center = true);
        for (s = [-1, 1]) scale([1, 1, s])
            translate([0, 0, r_surf - d])
                cylinder(d1 = pin_d,
                         d2 = pin_csk_d + 2 * extra * tan(csk_angle / 2),
                         h = d + extra);
    }
}

module lever(with_eye_hole = true) {
    difference() {
        lever_blank();
        translate([0, 0, -eps]) cylinder(d = bore_d, h = boss_len + 2 * eps);
        pin_hole();
        if (with_eye_hole) eye_hole();
    }
}

// ---------------------------------------------------------------------
// 2240091  handle
// local frame: axis = Z, z = 0 is the collar face that seats on the
// lever, grip towards +Z, spigot towards -Z
// ---------------------------------------------------------------------
module handle_grip() {
    grip_len = h_grip_len;
    rg  = h_grip_d / 2;
    rcl = h_collar_d / 2;
    // fillet circle: tangent to the collar face, ends on the collar rim
    cf  = [rcl, h_collar_thk + h_neck_r];             // [r, z]
    // tip sphere centre
    cs  = [0, h_collar_thk + grip_len - h_tip_r];
    // straight taper = common tangent of fillet circle and tip sphere
    dz  = cs[1] - cf[1];
    dr  = cf[0] - cs[0];
    a   = asin((h_tip_r + h_neck_r) / sqrt(dz * dz + dr * dr)) - atan(dr / dz);
    profile = concat(
        [[0, 0], [rcl, 0]],
        // R3 fillet, from the collar rim down to the neck
        arc_pts(cf, h_neck_r, 270, 180 - a),
        // R10 tip
        arc_pts(cs, h_tip_r, -a, 88, 47),
        [[0, cs[1] + h_tip_r]]
    );
    rotate_extrude() polygon(profile);
    
}

module handle() {
    handle_grip();
    translate([0, 0, -h_spigot_len])
        cylinder(d = h_spigot_d, h = h_spigot_len + eps);
}

// ---------------------------------------------------------------------
// output
// ---------------------------------------------------------------------
module in_eye() { translate([0, arm_len, arm_thk]) children(); }

scale(scale_factor) {
    if (part == "handle") {
        handle();
    } else if (part == "lever") {
        lever();
    } else if (fused) {
        union() {
            // solid eye with only the countersink cut, then the spigot
            // standing in the middle of it
            difference() {
                lever(with_eye_hole = false);
                translate([0, arm_len, -eps])
                    cylinder(d1 = eye_csk_d + 2 * eps * tan(csk_angle / 2),
                             d2 = eye_d,
                             h = csk_depth(eye_d, eye_csk_d) + eps);
            }
            in_eye() handle();
        }
    } else {
        lever();
        in_eye() handle();
    }
}
