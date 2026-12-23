// =====================================================================
//  Krzywka (cam track plate)  –  part no. 224069₁ ("2240691"), sheet 224101
//  Warszawskie Biuro Studiów i Projektów Budownictwa Kolejowego, 1960
//  Material on drawing: Żl 16 (grey cast iron)
//
//  Reconstructed from the scanned drawing "Page21.pdf" (plan view +
//  sections A-A, B-B, C-C).  All dimensions in mm.
//
//  Coordinate system
//    X / Y : plan view exactly as drawn (Y up the sheet).
//            Origin = axis of the main bore Ø36H9.
//    Z     : thickness.  Z = 0 is the flat back face, Z = 20 is the
//            open (front) face into which the cam track is open.
//
//  Construction idea
//    The part is a 4 mm web with a 20 mm tall closed cam track.
//    The track is bounded on the outside by the rim wall and on the
//    inside by the "island" wall.  Both walls are built from one
//    family of curves:
//      * side circles about the main axis (R104 track / R74 island),
//      * a two-centred arch at the top: arcs R50.5 (track) / R20.5
//        (island) about two centres 12 mm apart on the horizontal line
//        y = 95.5 (dims. "50,5", "20,5", "12"), with tangent flanks at
//        24.5° from vertical (included angle 49° on the drawing),
//      * a V at the bottom: central arcs R83 / R53 about the main axis
//        meeting straight flanks at 15.5° from horizontal (149°).
//    The track is 30 mm wide everywhere (roller Ø30, part 224072).
//    Walls are 6 mm thick on the arcs and 8 mm on the straight flanks,
//    as dimensioned on the drawing.
// =====================================================================

// ---------- resolution ----------
$fa = 1.5;
$fs = 0.35;

// ---------- global thicknesses (section A-A) ----------
H          = 20;    // overall height rim / island / hubs
T_WEB      = 4;     // back web (20 - 16)
H_RIB      = 18;    // ribs stop 2 mm below the front face (dim. "2")

// ---------- walls ----------
W_RIM_ARC    = 6;   // rim wall on arcs (220 - 208 = 2x6, 152 - 146)
W_RIM_FLANK  = 8;   // rim wall on straight flanks (dim. "8")
W_ISL_ARC    = 6;   // island wall on side circles and bottom arc
W_ISL_FLANK  = 8;   // island wall on flanks and on the top arch (dim. "8")
TRACK_W      = 30;  // roller Ø30

// ---------- track outer boundary (= rim inner face) ----------
R_TRACK_SIDE   = 104;        // 208 / 2
R_TRACK_BOTTOM = 83;         // "83" from axis to track bottom at centre
R_TRACK_ARCH   = 50.5;       // "50,5": radius of the two top arcs of the track
ARCH_DX        = 6;          // "12" / 2: the two arc centres are 12 mm apart
ARCH_Y         = 146 - R_TRACK_ARCH;   // 95.5: arc tops at 146 (= 152 - 6)
A_ARCH         = 24.5;       // flank angle from vertical (49° / 2)
KINK_X         = 28;         // half of "56": where bottom arc meets the V flank
A_V            = 15.5;       // V flank angle from horizontal ((180-149)/2)

// centre of the top arc on the given side (+1 = right, -1 = left)
function arch_c(side) = [side * ARCH_DX, ARCH_Y];

// island (= track inner boundary) is the track inset by TRACK_W
R_ISL_SIDE   = R_TRACK_SIDE   - TRACK_W;  // 74  (148/2)
R_ISL_BOTTOM = R_TRACK_BOTTOM - TRACK_W;  // 53  ("53")
R_ISL_ARCH   = R_TRACK_ARCH   - TRACK_W;  // 20.5 ("20,5"; top at 116)

// rim outer face
R_RIM_SIDE   = R_TRACK_SIDE   + W_RIM_ARC;    // 110 (220/2)
R_RIM_BOTTOM = R_TRACK_BOTTOM + W_RIM_ARC;    // 89
// On the drawing the outer top arc is R58.5 (= 50.5 + 8, the flank wall)
// but its centres sit 2 mm lower than the track's, so the wall is 6 at the
// apex (top at 152 = 146 + 6) and grows to 8 towards the flanks.
R_RIM_ARCH   = R_TRACK_ARCH   + W_RIM_FLANK;  // 58.5
RIM_ARCH_DY  = -(W_RIM_FLANK - W_RIM_ARC);    // -2  (top: 95.5 - 2 + 58.5 = 152)

// island inner face
R_ISLI_SIDE   = R_ISL_SIDE   - W_ISL_ARC;    // 68
R_ISLI_BOTTOM = R_ISL_BOTTOM - W_ISL_ARC;    // 47
R_ISLI_ARCH   = R_ISL_ARCH   - W_ISL_FLANK;  // 12.5 (top at 108)

// ---------- fillets ----------
F_TRACK_LOBE = 15;  // rounding of the track at the two bottom lobes (= roller radius)
F_RIM        = 20;  // outside rounding of the rim at lobes / flank junctions
F_CAST       = 2;   // small casting fillets

// ---------- hubs ----------
MAIN_HUB   = [0, 0];
MAIN_BORE  = 36;    // Ø36 H9
MAIN_BOSS  = 58;    // Ø58 (front)
MAIN_BACK  = 43;    // Ø43 boss on the back face
MAIN_BACK_H  = 1.5; // protrusion behind the back face  ("1,5")
MAIN_FRONT_H = 1;   // Ø58 boss stands 1 mm proud of the 20 mm front face
                    // -> hub length 1.5 + 20 + 1 = 22.5 ("22,5")

UPPER_HUB  = [0, 61.1];   // "61,1" above the main axis
UPPER_BORE = 22;    // Ø22 H9
UPPER_BOSS = 40;    // Ø40 (front)
UPPER_BACK = 36;    // Ø36 boss on the back face
UPPER_BACK_H = 1;   // protrusion behind the back face; front flush -> hub length 21 ("21")

// ---------- ribs ----------
RIB_W = 6;

// ---------- grease nipple pads / holes M6x1 (sections B-B / C-C) ----------
// Each hub carries a small pad, flush with the top of its boss, whose face
// is tilted 15° from the hub axis (it looks outward and towards the open
// face).  The upper edge of the tilted face lies on the boss periphery
// (20 / 29 from the bore axis = the dims. "20" / "29"), so the pad grows
// outward towards the web.  The M6x1 hole is drilled perpendicular to the
// face ("90°"), i.e. 15° off radial, running inward and towards the back
// face into the bore.  Modelled with the M6x1 tap drill Ø5.
GREASE_D       = 5;
GREASE_TILT    = 15;    // tilt of pad face / hole axis ("15°")
UPPER_GREASE_A = -42;   // azimuth of hole / pad, upper hub  (section B-B)
MAIN_GREASE_A  = -36;   // azimuth of hole / pad, main hub   (section C-C)
PAD_W          = 10;    // pad width (tangential)
UPPER_PAD_TOP  = H;                 // pad flush with the Ø40 boss (front face)
MAIN_PAD_TOP   = H + MAIN_FRONT_H;  // pad flush with the Ø58 boss (1 mm proud)
// Both hole axes meet the tilted face 8 mm below the pad top, measured
// along the hub axis (B-B / C-C: extension lines ⟂ hub axis, dimension
// line ∥ hub axis), i.e. NOT 8 mm along the face from the ring edge.
UPPER_HOLE_D   = 8;     // "8" (upper hub, section B-B)
MAIN_HOLE_D    = 8;     // "8" (main hub, section C-C; scan measures 8.0)

// =====================================================================
//  helper functions
// =====================================================================
function unit(v) = v / norm(v);

// A flank is the straight line tangent to the circle (centre arch_c(side),
// radius d) at polar angle A_ARCH measured from vertical, i.e. the line
// n·(p - arch_c(side)) = d with unit normal n = (±cos A, sin A).
// flank_hit(d, R, side) returns the point where that line meets the
// circle of radius R about the origin (upper intersection).
function flank_n(side) = [side * cos(A_ARCH), sin(A_ARCH)];
function flank_t(side) = [-sin(A_ARCH) * side, cos(A_ARCH)];
function flank_hit(d, R, side = 1) =
    let (n = flank_n(side), t = flank_t(side),
         B = arch_c(side) + d * n,
         bt = B * t,
         disc = bt * bt - (B * B) + R * R,
         s = -bt + sqrt(disc))
    B + s * t;

// Two-centred arch: an arc of radius r_arch about each of the two arc
// centres (±ARCH_DX, ARCH_Y), joined across the top, plus the two flanks
// (lines at distance d_flank from the arc centres, 24.5° from vertical)
// running down to the side circle of radius r_side.
// For d_flank == r_arch the flanks are exactly tangent to the arcs
// (hull of the circles and the junction points reproduces the tangents).
// 'dy' shifts the arc centres vertically (used for the rim outer face,
// whose R58.5 arcs sit 2 mm lower so that the wall is 6 at the apex and
// 8 at the flanks); the hull then also contains the flank's own tangent
// point so the outline follows the flank exactly and blends into the arc.
module arch(r_arch, r_side, d_flank, dy = 0) {
    hull() {
        for (side = [-1, 1]) {
            translate(arch_c(side) + [0, dy]) circle(r = r_arch);
            translate(flank_hit(d_flank, r_side, side)) circle(r = 0.01);
            translate(arch_c(side) + d_flank * flank_n(side)) circle(r = 0.01);
        }
    }
}

// Half-plane-like region ABOVE the bottom V.
// The V flanks pass through (±KINK_X, -sqrt(R83² - KINK_X²)) for the
// track; for other curves the same lines are shifted along their normal
// by 'shift' (positive = away from the main axis = downwards).
module above_V(shift = 0) {
    ky   = -sqrt(R_TRACK_BOTTOM * R_TRACK_BOTTOM - KINK_X * KINK_X);
    apex = ky + KINK_X * tan(A_V) - shift / cos(A_V);
    L    = 300;
    polygon([[-L, apex - L * tan(A_V)], [0, apex], [L, apex - L * tan(A_V)],
             [L, 400], [-L, 400]]);
}

// generic closed-cam outline:  (side circle ∪ arch) ∩ above_V  ∪ bottom arc
module cam_outline(r_side, r_arch, d_flank, r_bottom, v_shift, arch_dy = 0) {
    union() {
        intersection() {
            union() {
                circle(r = r_side);
                arch(r_arch, r_side, d_flank, arch_dy);
            }
            above_V(v_shift);
        }
        circle(r = r_bottom);
    }
}

// morphological opening  -> rounds convex corners with radius r
module round_convex(r)  { offset(r =  r) offset(r = -r) children(); }
// morphological closing  -> rounds concave corners with radius r
module round_concave(r) { offset(r = -r) offset(r =  r) children(); }

// =====================================================================
//  2-D outlines (plan view)
// =====================================================================

// rim inner face = outer boundary of the cam track
module track_outline() {
    round_convex(F_TRACK_LOBE)
        cam_outline(R_TRACK_SIDE, R_TRACK_ARCH, R_TRACK_ARCH, R_TRACK_BOTTOM, 0);
}

// island outer face = inner boundary of the cam track (track inset 30)
module island_outline() {
    round_convex(F_CAST)
        cam_outline(R_ISL_SIDE, R_ISL_ARCH, R_ISL_ARCH, R_ISL_BOTTOM, -TRACK_W);
}

// island inner face (wall 6 on arcs, 8 on flanks / top arch)
module island_inner_outline() {
    round_concave(F_CAST) round_convex(F_CAST)
        cam_outline(R_ISLI_SIDE, R_ISLI_ARCH, R_ISLI_ARCH, R_ISLI_BOTTOM,
                    -(TRACK_W + W_ISL_FLANK));
}

// rim outer face = part outline (wall 6 on arcs, 8 on flanks;
// top arcs R58.5 with centres 2 mm low: 6 at the apex, 8 at the flanks)
module outline() {
    round_convex(F_RIM)
        cam_outline(R_RIM_SIDE, R_RIM_ARCH, R_TRACK_ARCH + W_RIM_FLANK,
                    R_RIM_BOTTOM, W_RIM_FLANK, RIM_ARCH_DY);
}

// ribs inside the island (2-D), 6 wide, centred on the hub axes
module ribs_2d() {
    intersection() {
        island_inner_outline();
        union() {
            // main hub <-> upper hub, and down to the bottom wall
            translate([-RIB_W/2, -60]) square([RIB_W, 60 + UPPER_HUB[1]]);
            // upper hub -> top of the island
            translate([-RIB_W/2, UPPER_HUB[1]]) square([RIB_W, 60]);
            // main hub -> island side walls
            translate([-80, -RIB_W/2]) square([160, RIB_W]);
            // upper hub -> island flanks
            translate([-50, UPPER_HUB[1] - RIB_W/2]) square([100, RIB_W]);
        }
    }
}

// Grease nipple pad on a hub (3-D).  Local frame: x = radial (along the
// hole azimuth), y = tangential, z = part thickness.  The pad is a block
// from the hub axis outward, flush with the boss top (z_top), cut by the
// 15° tilted face plane whose upper edge is at (r_boss, z_top).
module grease_pad(centre, azimuth, r_boss, z_top) {
    translate([centre[0], centre[1], 0]) rotate([0, 0, azimuth])
        intersection() {
            translate([0, -PAD_W/2, T_WEB]) cube([r_boss + 10, PAD_W, z_top - T_WEB]);
            // half-space behind the tilted face (normal = (cos15°, 0, sin15°))
            translate([r_boss, 0, z_top]) rotate([0, -GREASE_TILT, 0])
                translate([-200, -100, -100]) cube([200, 200, 200]);
        }
}

// M6x1 hole perpendicular to the tilted pad face; its axis meets the face
// d_hole below the pad top and runs through the pad and hub wall into the bore
module grease_hole(centre, azimuth, r_boss, z_top, d_hole) {
    translate([centre[0], centre[1], 0]) rotate([0, 0, azimuth])
        translate([r_boss + d_hole * tan(GREASE_TILT), 0, z_top - d_hole])
            rotate([0, -GREASE_TILT, 0]) rotate([0, 90, 0])
                cylinder(d = GREASE_D, h = 2 * (r_boss + 10), center = true);
}

// =====================================================================
//  3-D model
// =====================================================================
module krzywka() {
    difference() {
        union() {
            // back web
            linear_extrude(T_WEB) outline();

            // rim wall
            linear_extrude(H) difference() { outline(); track_outline(); }

            // island wall
            linear_extrude(H) difference() { island_outline(); island_inner_outline(); }

            // ribs (2 mm below the front face)
            linear_extrude(H_RIB) ribs_2d();

            // hub bosses (front) + grease pads
            // (main hub Ø58 stands 1 mm proud of the front face, see section A-A)
            linear_extrude(H + MAIN_FRONT_H)
                translate(MAIN_HUB)  circle(d = MAIN_BOSS);
            linear_extrude(H)
                translate(UPPER_HUB) circle(d = UPPER_BOSS);
            intersection() {
                linear_extrude(H + MAIN_FRONT_H + 1) island_inner_outline();
                union() {
                    grease_pad(MAIN_HUB,  MAIN_GREASE_A,  MAIN_BOSS/2,  MAIN_PAD_TOP);
                    grease_pad(UPPER_HUB, UPPER_GREASE_A, UPPER_BOSS/2, UPPER_PAD_TOP);
                }
            }

            // hub bosses protruding behind the back face
            translate([0, 0, -MAIN_BACK_H])  linear_extrude(MAIN_BACK_H + 0.01)
                translate(MAIN_HUB)  circle(d = MAIN_BACK);
            translate([0, 0, -UPPER_BACK_H]) linear_extrude(UPPER_BACK_H + 0.01)
                translate(UPPER_HUB) circle(d = UPPER_BACK);
        }

        // bores Ø36 H9 and Ø22 H9 (through)
        translate([MAIN_HUB[0],  MAIN_HUB[1],  -5]) cylinder(d = MAIN_BORE,  h = H + 10);
        translate([UPPER_HUB[0], UPPER_HUB[1], -5]) cylinder(d = UPPER_BORE, h = H + 10);

        // grease holes M6x1 (tap drill), perpendicular to the tilted pad faces
        grease_hole(MAIN_HUB,  MAIN_GREASE_A,  MAIN_BOSS/2,  MAIN_PAD_TOP,  MAIN_HOLE_D);
        grease_hole(UPPER_HUB, UPPER_GREASE_A, UPPER_BOSS/2, UPPER_PAD_TOP, UPPER_HOLE_D);
    }
}

krzywka();

// ---------------------------------------------------------------------
// Reference only (not part of the casting): the Ø30 roller (224072)
// shown on the drawing in the upper-left part of the track, and the
// roller centre path.  Uncomment to check the track.
// ---------------------------------------------------------------------
// %translate([-45.6, 92.5, T_WEB]) cylinder(d = 30, h = 14);
// %linear_extrude(0.2) difference() {
//     offset(r = -TRACK_W/2 + 0.2) track_outline();
//     offset(r = -TRACK_W/2 - 0.2) track_outline();
// }
