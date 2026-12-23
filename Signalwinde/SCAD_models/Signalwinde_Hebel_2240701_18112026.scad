// =====================================================================
//  Dzwignia (lever) 2240701  -  cast steel
//  Modelled from drawing sheet 224101, "Czesci od Nr 2240691 do Nr 2240731"
//  (front view, side view and stepped section A-A).
//
//  Only part 2240701 itself is modelled. The welded-in bolt 2240711,
//  the sliding ring 2240721 and the 1 mm cover plate 2240731 are left out.
//
//  Units: mm.
//  Coordinates:  X/Y as in the front view of the drawing, origin on the
//                axis of the 24H9 hub bore.
//                Z = 0 is the back face of the 8 mm plate (the face that
//                carries the 1.5 mm raised boss face); the hub boss and the
//                two lugs point towards +Z (towards the viewer of the
//                front view).
// =====================================================================

// ---------- resolution ------------------------------------------------
$fn      = 96;     // large radii
fn_mid   = 48;     // 24 / 18 mm bores
fn_small = 24;     // 8 mm and 3 mm holes

// ---------- long arm --------------------------------------------------
arm_len   = 182;   // hub axis -> axis of the 18H7 eye
arm_ang   = 23;    // arm axis, degrees from vertical (towards +X)
r_hub     = 24;    // arm outline radius around the hub   (R24)
r_eye     = 15;    // arm outline radius around the eye    (R15)
d_eye     = 18;    // 18H7 eye bore
eye_chamf = 4;     // 4 x 45 deg weld countersink, back face
t_plate   = 8;     // plate thickness

// ---------- hub -------------------------------------------------------
d_bore   = 24;     // 24H9 bore
d_boss   = 42;     // boss diameter
d_face   = 43;     // raised face on the back
h_face   = 1.5;    // height of the raised face
t_hub    = 13.5;   // raised face -> top of the R36 pad
h_total  = 32;     // raised face -> end of the boss
r_pad    = 36;     // pad radius (R36)
d_pin    = 8;      // 8 mm hole
pin_y    = 28;     // its distance above the hub axis

z_pad  = t_hub   - h_face;   // 12
z_boss = h_total - h_face;   // 30.5

// ---------- short arm with rim and two lugs ---------------------------
r_rim     = 65;    // outer radius of the rim (R65, seat of the cover plate)
y_top     = 33;    // upper edge of the short arm  (58 high in total,
y_bot     = -25;   // lower edge                    25 below the hub axis)
lug_tip_t = 11;    // radial thickness of the lugs at their tips
taper     = 1/7;   // 1:7 taper of the inner face of rim and lugs
z_rim     = 18;    // top of the rim  = floor of the notch (36 - 18)
z_lug     = 36;    // tips of the lugs
notch_top = 23;    // notch between the lugs, 38 wide, measured on R65:
notch_bot = -15;   //   from y = -15 to y = +23 (edges are radial)
fillet_r  = 10;    // R10 between short arm and long arm

// inner radius of the rim at the plate surface (50 with the values above)
r_in0 = r_rim - lug_tip_t - (z_lug - t_plate) * taper;

// ---------- rivet holes for the cover plate 2240731 -------------------
// "3 mm, drill together with part 224073" - set to false to leave them out
rivet_holes = true;
d_rivet = 3;
rivet_y = [29, -21];   // 50 apart, 4 from each edge, measured on R65
rivet_z = 18;          // middle of the 36 mm wide cover plate

// =====================================================================
function eye_pos() = [arm_len * sin(arm_ang), arm_len * cos(arm_ang)];
function on_rim(y) = [-sqrt(r_rim * r_rim - y * y), y];

// long arm: tangent outline around R24 (hub) and R15 (eye)
module arm_2d() {
    hull() {
        circle(r = r_hub);
        translate(eye_pos()) circle(r = r_eye);
    }
}

// short arm: horizontal band, closed by the R65 arc on the left
module sector_2d() {
    intersection() {
        circle(r = r_rim);
        translate([-r_rim - 1, y_bot]) square([r_rim + 1, y_top - y_bot]);
    }
}

// lower edge of the short arm runs out tangentially into the hub radius
module blend_2d() {
    hull() {
        circle(r = r_hub);
        translate([-14, y_bot]) square([14, 1]);
    }
}

// complete outline of the 8 mm plate, R10 in the inside corner
module plate_2d() {
    offset(r = -fillet_r) offset(r = fillet_r)
        union() {
            arm_2d();
            sector_2d();
            blend_2d();
        }
}

// rim on R65 with the two lugs and the 1:7 tapered inner face
module rim_and_lugs() {
    h_cone = z_lug - t_plate + 1;
    difference() {
        linear_extrude(height = z_lug) sector_2d();

        // tapered inner face, starts on the plate surface
        translate([0, 0, t_plate])
            cylinder(h = h_cone, r1 = r_in0, r2 = r_in0 + h_cone * taper);

        // notch between the lugs, radial flanks
        translate([0, 0, z_rim])
            linear_extrude(height = z_lug - z_rim + 1)
                polygon([[0, 0],
                         1.5 * on_rim(notch_top),
                         1.5 * on_rim(notch_bot)]);
    }
}

module lever_2240701() {
    difference() {
        union() {
            // 8 mm plate: long arm + short arm
            linear_extrude(height = t_plate) plate_2d();

            // rim and lugs at the end of the short arm
            rim_and_lugs();

            // 4 mm pad around the hub (arm outline cut off by R36)
            linear_extrude(height = z_pad)
                intersection() {
                    arm_2d();
                    circle(r = r_pad);
                }

            // hub boss
            cylinder(h = z_boss, d = d_boss);

            // raised face on the back
            translate([0, 0, -h_face]) cylinder(h = h_face + 1, d = d_face);
        }

        // 24H9 hub bore
        translate([0, 0, -h_face - 1])
            cylinder(h = h_total + 2, d = d_bore, $fn = fn_mid);

        // 8 mm hole above the hub
        translate([0, pin_y, -1])
            cylinder(h = z_pad + 2, d = d_pin, $fn = fn_small);

        // 18H7 eye with weld countersink on the back face
        translate(eye_pos()) {
            translate([0, 0, -1])
                cylinder(h = t_plate + 2, d = d_eye, $fn = fn_mid);
            translate([0, 0, -0.01])
                cylinder(h = eye_chamf + 0.01,
                         r1 = d_eye / 2 + eye_chamf + 0.01,
                         r2 = d_eye / 2, $fn = fn_mid);
        }

        // radial rivet holes through the lugs
        if (rivet_holes)
            for (y = rivet_y)
                rotate([0, 0, 180 - asin(y / r_rim)])
                    translate([r_in0 - 8, 0, rivet_z])
                        rotate([0, 90, 0])
                            cylinder(h = r_rim - r_in0 + 11, d = d_rivet,
                                     $fn = fn_small);
    }
}

lever_2240701();
