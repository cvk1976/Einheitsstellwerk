// =====================================================================
//  Koziołek (trestle / bracket)  —  part no. 224001, drawing 224011
//  Warszawskie Biuro Studiów i Projektów Budownictwa Kolejowego, 1960
//
//  Revision 8 — bent main plate, central rib ending on the plate,
//  one-piece 186 mm front plate with a 70 mm recessed strip, base with
//  four underside ribs.
//  Rev. 8: wall 10 mm thick above the foot box (was 13 throughout), front
//  face 40 from the back in the mid sections (was 43) and 58 in the top
//  section (was 56); the foot box keeps its dimensioned 13 mm.  This frees
//  pawl 2240221 and lever 2240111 on shaft 2240081 (axis 28 from the back):
//  the wall's inner face in the top section is now 48 from the back.
//    ORANGE  main plate  : one wall with the front-view silhouette, 13 mm in
//                          the foot box and 10 mm above it,
//                          BENT 8 TIMES (profile table PROFILE below)
//    RED     rims / ribs : cast on the BACK of the plate, filling from the
//                          flat back face (y = 0) to the plate's back
//    GREEN   rib         : one central web joining main plate and front plate
//    BLUE    front plate : 10 mm, trapezoidal top, mounting holes, no gap
//    YELLOW  base        : 190 x 130 x 25
//
//  The 8 bends come from the side-view dimension chain (from the top):
//    62 | 32 | 15 | ~70 | 13 | 50 | 13 | 56 | 60 | 40 | 54 | 3 | 54 | 158
//  giving bend lines at z = 619, 588, 518, 505, 455, 442, 212, 158.
//  The plate sits at y 48..58 at the top, at y 46..56 at the cross bar,
//  at y 30..40 in between and down the transition (rims 30 deep there:
//  side view "30" and "40"), and against the back face (y 0..13) in the
//  foot box (side view "13").
//
//  First-angle projection.  Units mm.  [?] = inferred, not read.
//  Coordinates:  X  left–right as DRAWN in the front view (0 = centreline); all x values in
//                   this file are read off the drawing that way.  Because +Y points to the
//                   front, a viewer standing in front of the part has +X on their LEFT, so the
//                   finished model is mirrored about x at the very end (see the last line) and
//                   the drawing's right-hand side then appears on the viewer's right.
//                Y  depth, 0 = flat BACK face, +Y towards the FRONT
//                Z  height, 0 = underside of base, 682 = top face
// =====================================================================

$fn = 72;
E   = 0.02;
XMAX = 220;

// ------------------------------------------------------------------
//  Output options.  The defaults give the complete part at 1:1.
//  Print variant 1:5, two parts (front plate cut off above the base):
//    openscad -D PRINT_SCALE=0.2 -D MIN_HOLE_D=10 -D SLOT_WIDEN=1.25 -D 'PART="frame"'       ...
//    openscad -D PRINT_SCALE=0.2 -D MIN_HOLE_D=10 -D SLOT_WIDEN=1.25 -D 'PART="front_plate"' ...
// ------------------------------------------------------------------
PRINT_SCALE = 1;      // overall scale of the output, 0.2 = 1:5
PART        = "all";  // "all" | "frame" (everything except the front plate) | "front_plate" (front plate above the base)
MIN_HOLE_D  = 0;      // drilled holes smaller than this (1:1 diameter, mm) are left out; 10 drops everything below 2 mm at 1:5
SLOT_WIDEN  = 0;      // extra width of the top centre slot on EACH side (1:1 mm); 1.25 = 0.25 mm per side at 1:5

// ------------------------------------------------------------------
//  Main plate: profile and silhouette
// ------------------------------------------------------------------
T_PLATE = 10;                     // wall above the foot box: side view "30" (inner face) and "40" (outer face),
                                  // plan view "10" at the cross bar; top section not dimensioned, scales to ~10
T_FOOT  = 13;                     // wall in the foot box, against the back face (side view "13")

//  Bend profile: [z, y of the plate's FRONT face], ascending z.
//  Edit this table to move a bend; everything else follows.
Z_BEND_8 = 158;                   // lowest bend, side view "158"
Z_BEND_7 = 212;                   // top of the diagonal, 158 + 54
Y_MID    = 40;                    // front face in the mid sections (side view "40"); rims there are 30 deep (40 - 10)
Y_FRONT  = 56;                    // front face at the cross-bar flat (plan view "56")
Y_TOP    = 58;                    // front face in the top section = overall depth (side view "58")
Z_CROSS  = 480;                   // centre bore height; windows, trunnions, boss and the cross-bar bends are tied to it
PROFILE = [
    [  0, 13],                    // foot box: plate against the back face
    [Z_BEND_8, 13],               // bend 8  (158: end of the 158 vertical)
    [Z_BEND_7, Y_MID],            // bend 7  (212: 54 high diagonal)
    [Z_CROSS - 38, Y_MID],        // bend 6  (442)
    [Z_CROSS - 25, Y_FRONT],      // bend 5  (455: 13 high step forward)
    [Z_CROSS + 25, Y_FRONT],      // bend 4  (505: 50 high cross-bar flat, centred on the bore)
    [Z_CROSS + 38, Y_MID],        // bend 3  (518: 13 high step back)
    [Z_CROSS + 108, Y_MID],       // bend 2  (588)
    [Z_CROSS + 139, Y_TOP],       // bend 1  (619: 31 high jog forward)
    [682, Y_TOP]                  // top
];
function yf(z) = lookup(z, PROFILE);          // front face of plate at height z
function yb(z) = yf(z) - (z <= Z_BEND_8 ? T_FOOT : T_PLATE);   // back face of plate at height z (flat sections)

H_TOTAL = 682;
Z_BASE  = 25;
Z_LOWER = 320;
Z_FRAME = 426;
W_FRAME = 312;  HW  = W_FRAME/2;              // 156
// transition: slanted edges run from the column (±92, z 320) straight to the frame corners (±156, z 426)
//              -- measured on the scan: run 63 mm over 106 mm, 31° from vertical, no step at the corner
W_LOWER = 184;  HWL = W_LOWER/2;              // 92

R_TRANS = 10;                                 // [?] fillets at both ends of the slant (convex at the frame corner, concave at the column)
SIL_SHARP = [[-HW, Z_FRAME], [-HW, H_TOTAL], [HW, H_TOTAL], [HW, Z_FRAME],
             [HWL, Z_LOWER], [HWL, Z_BASE - E], [-HWL, Z_BASE - E], [-HWL, Z_LOWER]];
SIL = rounded(SIL_SHARP, [R_TRANS, 0, 0, R_TRANS, R_TRANS, 0, 0, R_TRANS], 12);

// ------------------------------------------------------------------
//  Rims and ribs (red) — 2-D bands in the XZ plane
// ------------------------------------------------------------------
RIM_W_TOP = 8;                                // top (horizontal) outer rim
RIM_W_F = 13;                                 // outer rim, frame sides (back view 13|67|152|67|13)
RIM_W_C = 13;                                 // outer rim, transition and column
RIB_W = 10;  RIB_X = 49;  RIB_Z0 = 155;  RIB_Z1 = 430;   // two inner vertical ribs, 88 between them, top at 430
RIB_BEVEL = 18;                               // [?] top end bevelled (in depth) over the last 18 mm, scaled from the side view
HRIB_Z0 = 295;  HRIB_W = 10;                  // short horizontal ribs joining inner ribs to the outer rims
HRIB_R = 3;                                   // [?] fillets in the 8 inner corners where they meet (scan: ~3 mm)

// Cover-plate screw holes ("15 otw. M5" on the drawing; 13 modelled), drilled from the flat back
// face, not through: Ø4 x 10 deep.  Positions from the back view; the front view shows them as crosses.
SCREW_D = 4;  SCREW_DEPTH = 10;
POCKET_R = 9;                                 // [?] small round pocket (boss) on the rim around the pocketed holes
SCREW_Z_PLATE = 143;  SCREW_Z_COL = 300;  SCREW_Z_CORNER = 426;  SCREW_Z_SIDE = 544;
SCREW_Z_TOP = H_TOTAL - RIM_W_TOP/2;          // 678, centred in the 8 mm top rim
SCREW_EDGE = 8;                               // distance from the outer side
SCREW_X_TOP = [-HW + 10, -HW + 10 + 106, HW - 10 - 106, HW - 10];   // 10 | 106 | 80 | 106 | 10
SCREW_HOLES_PLAIN = [                         // in the main plate (z 143) and the column rims (z 300)
    [-(HWL - SCREW_EDGE), SCREW_Z_PLATE], [0, SCREW_Z_PLATE], [HWL - SCREW_EDGE, SCREW_Z_PLATE],
    [-(HWL - SCREW_EDGE), SCREW_Z_COL], [HWL - SCREW_EDGE, SCREW_Z_COL]];
SCREW_HOLES_POCKET = concat(                  // in the frame rims, each with a pocket
    [[-(HW - SCREW_EDGE), SCREW_Z_CORNER], [HW - SCREW_EDGE, SCREW_Z_CORNER],
     [-(HW - SCREW_EDGE), SCREW_Z_SIDE],   [HW - SCREW_EDGE, SCREW_Z_SIDE]],
    [for (x = SCREW_X_TOP) [x, SCREW_Z_TOP]]);
SCREW_HOLES = concat(SCREW_HOLES_PLAIN, SCREW_HOLES_POCKET);

// ------------------------------------------------------------------
//  Frame features
// ------------------------------------------------------------------
SLOT_TOP_W = 16;  SLOT_TOP_H = 85;            // centre slot, 16 wide, 85 down from the top face (back view "85")
WIN_W = 67;  WIN_H = 84;  WIN_PITCH = 152;  WIN_R = 6;   // windows 67 x 84, corners R6
BORE_C = 22;  CBORE_C = 30;  CBORE_DEPTH = 6; // Ø22H9 through, Ø30 c'bore on the back of the plate
BOSS_D = 46;  BOSS_Y1 = 60;                   // centre boss Ø46 on the cross-bar flat, face 60 from the back

Y_TRUNNION = 32;                              // axis depth from the back face (view A "32")
TR_L_D  = 46;  TR_L_LEN = 26;  TR_L_BORE = 20;      // left trunnion Ø46, to 182 from the centreline, bore Ø20H9 (plan view)
LTR_M8_X = -(HW + TR_L_LEN - 12);                   // [?] M8 from the top of the Ø46 into its bore: 12 from the outer end (not dimensioned)
// box under the left trunnion ("sky" in the side view): from the back face to the wall's outer
// face below the cross bar (y 0..Y_MID = 40, flush, no step), from 50 below the axis up to the
// cylinder (side view "50", "24"), protruding as far as the trunnion; joined to the cylinder
// with concave fillets
LBOX_Y1 = Y_MID;  LBOX_Z0 = Z_CROSS - 50;  LBOX_Z1 = Z_CROSS - TR_L_D/2;   // top tangent to the Ø46 (drawing: 24 below the axis)
LBOX_R = 6;                                   // [?] fillets where the box meets the cylinder
// upper left trunnion ("teal" in the side view): a block on the left side of the frame carrying
// the Ø14 hole, 32 tall (z 574..606: 76 and 44 below the Ø20H9 box bore), from the back face to
// the plate's FRONT face — so its top front corner follows the plate's jog from y 43 towards 56
// above z 588 — and protruding to 170 from the centreline
UTR_Z0 = 574;  UTR_Z1 = 606;  UTR_X_END = 170;
// right trunnion: two cylinders, 75 long in all, ending 214 from the centreline (back view "75", plan view "396")
TR_R_X2 = 214;                                // end of the smaller cylinder
TR_R_X0 = TR_R_X2 - 75;                       // 139: start of the larger cylinder, 4 mm inside the window edge (143)
TR_R_X1 = TR_R_X2 - 19;                       // 195: shoulder, the smaller cylinder protrudes 19
TR_R_D1 = 43;                                 // larger cylinder (view A "43")
TR_R_D2 = 40;                                 // smaller cylinder (view A "40.8" / back view)
TR_R_BORE = 24;                               // Ø24H9 through both cylinders (view A, lower circle)
// M8x1 hole from the top of the larger cylinder, inclined 75° to the trunnion axis (back view),
// leaning towards the frame as it goes down and reaching the bore.  Modelled at the tap-drill size.
OIL_D = 6.8;  OIL_ANGLE = 75;                 // M8x1 tap drill Ø6.8
OIL_X_AXIS = 166;                             // [?] where the hole's axis meets the trunnion axis (entry on top at ~172)
// wings on top and bottom of the larger cylinder (back view): 86 tall at the rim face tapering
// to 64 at x 188 (= 214 - 26), where they end with a vertical face; 13 thick (view A), centred on the axis
WING_T = 13;  WING_H_ROOT = 86;  WING_H_END = 64;
WING_X_END = TR_R_X2 - 26;                    // 188
WING_X0 = HW - 6;                             // start inside the rim (not reaching the window)
// two horizontal slits in the trunnion end, one on the back side and one on the front side of the
// bore: 12 wide (z), 26 deep from the end face with an R6 round end (back view "26", "6"),
// their inner faces 32 apart back to back (view A "32")
SLIT_W = 12;  SLIT_DEPTH = 26;  SLIT_GAP = 32;

// Top-left lug ("green"): the 14 mm lug on the frame's left side near the top (336 = 14 + 312 + 10),
// protruding to 170 from the centreline, carrying the Ø20H9 bore and a Ø10H9 hole below it.
// Side-view cross-section is a teardrop: a R20.5 lobe round the Ø20H9 (centre 28 from the back,
// 32 below the top) hulled with a R13 lobe round the Ø10H9 at (13, 626), the latter tangent to the
// back face.  It spans z 613..670.5 — the lug does NOT reach the top face (front and back views
// show it starting ~12 below the top).
Z_TOPBORE = 650;  TOPBORE_L = 20;  TOPBORE_R = 22;  TOPBORE_DEPTH = 60;   // Ø20H9 (left) / Ø22H9 (right); 60 deep, i.e. through into the open back
TOPBORE_Y = 28;                                       // bore centre from the back (side view "28 | 23")
LUG_X_END = 170;  LUG_R = 20.5;
LUG_PAD_H = 22;  LUG_PAD_Y1 = TOPBORE_Y + 23;         // square pad on the lobe's front round the front M6: 22 tall (side view "22"),
                                                      // flat front face 23 in front of the bore centre ("28 | 23"), i.e. y 51 — short of the front face
// top-right trunnion ("gray"): plain Ø41 disc round the Ø22H9 bore, 10 thick on the frame face,
// same 22-wide pad to 23 in front of the bore (view A "23 | 28", "22", "41", "22H9"); two M6x1
// 5 from the outer face (front view "5"), one from the top, one from the front (pad face)
RTR_D = 41;  RTR_T = 10;  RTR_X_END = HW + RTR_T;  RTR_M6_X = RTR_X_END - 5;
PAD_FILLET_R = 3;                                     // [?] small concave rounding where the pads meet their cylinders
XHOLE_L_D = 10;  XHOLE_L_Y = 13;  XHOLE_L_Z = Z_TOPBORE - 24;  XHOLE_L_R = 13;   // Ø10H9: 13 from the back, 24 below the bore
// holes in the lug, measured from its outer end face (front view "8", "6", "7"):
LUG_M6_TOP_X   = -(LUG_X_END - 8);                    // M6x1 from the top of the lug down into the Ø20 bore
LUG_M6_FRONT_X = -(LUG_X_END - 6);                    // M6x1 from the front of the lug into the Ø20 bore
LUG_D4_X       = -(LUG_X_END - 7);                    // Ø4 from the front, right through the lug and the Ø10 bore
HOLE14_Y = 15;   HOLE14_Z = 588;                      // Ø14 in the left side rim, 15 from the back, 588 up (side view)
M12_Y = Y_TRUNNION - 6;  M12_Z = Z_CROSS - 34;        // M12 below the left trunnion: 34 lower, 26 from the back (side view "34", "26")
M12_DEPTH = 30;                                       // [?] into the left side rim / plate
// through holes in the main plate, upper left (back view): Ø8 beside the slot, and a pair of
// small holes above the left window, the second 24 from the first at 30° up and outwards
PLATE_D8_X = -17;  PLATE_D8_Z = H_TOTAL - 32;  PLATE_D8_D = 8;
PLATE_D4_D = 4;                                       // [?] diameter not readable
PLATE_D4_A = [-92, H_TOTAL - 130];                    // lower one: 92 left of the centreline, 130 below the top
PLATE_D4_B = [PLATE_D4_A[0] - 24*cos(30), PLATE_D4_A[1] + 24*sin(30)];   // (-112.8, 564)
// holes drilled into the top face of the frame (the 8 mm top rim), all 28 from the back:
TOP_HOLE_Y = 28;
TOP_D8_X = -60;  TOP_D8_D = 8;                        // Ø8H7, 60 left of the centreline (front view "Ø8H7", "60")
TOP_M6_X = [HW - 30, HW - 60];                        // two M6x1 on the right, 30 and 60 in from the outer frame face = x 126, 96
                                                      // (= 282 and 252 measured from the left frame face)
TOP_HOLE_DEPTH = RIM_W_TOP + 2;                       // through holes: the 8 mm top rim has the open back beneath it

Z_LBORE = 260;  LBORE_D = 24;  LBOSS_D = 48;   // Ø24H9 at 260 above ground, Ø48 boss
LBOSS_Y1 = 54;                                // boss face 54 from the back (side view "54"), i.e. 14 proud of the plate at y 40

// ------------------------------------------------------------------
//  Foot box
// ------------------------------------------------------------------
D_LOWER = 130;
T_FP = 13;  Y_FP0 = D_LOWER - T_FP;           // front plate 13 thick: flats y 117..130, recessed strip 105..118 (25 from the front)
FP_GAP = 2;                                   // front plate stops 2 mm short of the base on each side
FP_HW = 95 - FP_GAP;  FP_Z_SH = 158;  FP_Z_TOP = 230;  FP_HW_TOP = 50;   // 186 wide, trapezoid 100 wide at top
FP_CH_W = 70;  FP_CH_SET = 12;                // recessed strip 70 wide (front view "70"), set back 12 (plan view "12")
FP_GROOVE_W = 16;  FP_GROOVE_D = 3;           // second recess in the middle of the strip, 16 wide x 3 deep (plan view "16")
// Mounting holes, all in the recessed strip, x = ±21 (front view "21 | 21").
// Heights from the ground, bottom to top: 49, 72, 99, 132, 159, 192, alternating right / left.
HOLES_10H7 = [[21, 99], [-21, 132]];                          // Ø10H7: the two middle holes
HOLES_14   = [[21, 49], [-21, 72], [21, 159], [-21, 192]];    // Ø14:   bottom pair and top pair

// the recess is 3 mm wider on each side between 55 and 175 above ground (front view "3")
FP_CH_WIDEN = 3;  FP_CH_Z0 = 55;  FP_CH_Z1 = 175;
// front plate cross-section (x, y) for a recess half-width hw: flats | webs | set-back strip | webs | flats
FP_R_BACK = 12;                               // fillets on the inner (back) side of the step, seen from the top
function fp_xs(hw) = FP_R_BACK > 0 ? fp_xs_round(hw) : fp_xs_sharp(hw);

function fp_xs_sharp(hw) =
        [[-FP_HW, Y_FP0], [-(hw + T_FP), Y_FP0], [-(hw + T_FP), Y_FP0 - FP_CH_SET],
         [ hw + T_FP, Y_FP0 - FP_CH_SET], [hw + T_FP, Y_FP0], [FP_HW, Y_FP0],
         [FP_HW, D_LOWER], [hw, D_LOWER], [hw, D_LOWER - FP_CH_SET],
         [-hw, D_LOWER - FP_CH_SET], [-hw, D_LOWER], [-FP_HW, D_LOWER]];

// Back side as a smooth S at each web: a concave R fillet off the flats' back face and a convex
// R fillet onto the strip's back face, tangent to each other.  With the 12 mm step equal to the
// 12 mm radius the two arcs meet at 60°, spanning 2R·sin60 = 20.8 mm in x.  Front side unchanged.
function tail(v) = [for (i = [1 : len(v) - 1]) v[i]];
function fp_xs_round(hw) =
    let(R = FP_R_BACK, d = FP_CH_SET, yF = Y_FP0, yS = Y_FP0 - FP_CH_SET,
        al = acos(1 - d / (2*R)), dx = 2 * R * sin(al),
        C1 = [hw + dx, yS], C2 = [hw, yF],               // right-hand arc centres
        aT = atan2(C2[1] - C1[1], C2[0] - C1[0]))        // direction C1 -> C2 (tangent point)
    concat(
        [[FP_HW, yF]],
        arc_pts(C1, R, 90, aT, 12),                      // concave, right
        tail(arc_pts(C2, R, aT - 180, -90, 12)),         // convex, right -> (hw, yS)
        arc_pts([-hw, yF], R, -90, -aT, 12),             // convex, left
        tail(arc_pts([-hw - dx, yS], R, 180 - aT, 90, 12)),   // concave, left -> (-hw-dx, yF)
        [[-FP_HW, yF], [-FP_HW, D_LOWER], [-hw, D_LOWER], [-hw, D_LOWER - d],
         [hw, D_LOWER - d], [hw, D_LOWER], [FP_HW, D_LOWER]]);
// outline (x, z) with tangent fillets: R20 at the shoulders, R15 at the top corners (front view "20", "15")
FP_R_SHOULDER = 20;  FP_R_TOP = 15;
FP_SIL_SHARP = [[-FP_HW, Z_BASE - E], [FP_HW, Z_BASE - E], [FP_HW, FP_Z_SH], [FP_HW_TOP, FP_Z_TOP],
                [-FP_HW_TOP, FP_Z_TOP], [-FP_HW, FP_Z_SH]];
FP_SIL_RADII = [0, 0, FP_R_SHOULDER, FP_R_TOP, FP_R_TOP, FP_R_SHOULDER];
FP_SIL = rounded(FP_SIL_SHARP, FP_SIL_RADII);

RIB_C_T = 12;  RIB_C_Z1 = 227;                // central rib (plan view "12"), top 227 above ground (3 below the tongue)
RIB_C_Y1 = Y_FP0 - FP_CH_SET;                 // 108: back of the channel strip
RIB_WIN_Y0 = 43;  RIB_WIN_W = 16;  RIB_WIN_Z0 = 40;  RIB_WIN_H = 60;   // window: y 43..59 (71 from the front), z 40..100
RIB_WIN_R = 1;                                                           // [?] corner radius

W_FOOT = 190;  H_FOOT = Z_BASE;               // base 190 x 130 x 25
// underside: 4 ribs 12 wide and 3 recesses, 5 deep, running front to back
//   12 | 44 | 12 | 55 | 12 | 43 | 12  = 190   (x ranges of the recesses)
BASE_RECESSES = [[-83, -39], [-27, 28], [40, 83]];
RECESS_DEPTH = 5;
RECESS_R = 3;                                 // [?] fillet in the recess corners (visible, not dimensioned)
VHOLE_X = 55;                                 // ±55 from the centreline
VHOLE_22_Y = D_LOWER - 58;                    // Ø22: 58 from the front face  (y 72)
VHOLE_10_Y = D_LOWER - 25;                    // Ø10H7: 25 from the front face (y 105)

// ------------------------------------------------------------------
//  Helpers
// ------------------------------------------------------------------
// --- 2-D polygon with tangent corner fillets -----------------------
function unit(v) = v / norm(v);
function arc_pts(C, r, a1, a2, n) =
    let(d0 = a2 - a1, d = d0 > 180 ? d0 - 360 : (d0 < -180 ? d0 + 360 : d0))
    [for (k = [0 : n]) C + r * [cos(a1 + d*k/n), sin(a1 + d*k/n)]];
// fillet of radius r at corner P between edges P->Pp and P->Pn; returns the arc points
function fillet_corner(Pp, P, Pn, r, n) =
    let(u1 = unit(Pp - P), u2 = unit(Pn - P),
        th = acos(max(-1, min(1, u1 * u2))),            // interior angle
        t  = r / tan(th/2),                              // tangent distance from the corner
        C  = P + unit(u1 + u2) * (r / sin(th/2)),        // arc centre
        T1 = P + u1 * t, T2 = P + u2 * t)
    arc_pts(C, r, atan2(T1[1] - C[1], T1[0] - C[0]), atan2(T2[1] - C[1], T2[0] - C[0]), n);
// pts: polygon; radii: fillet radius per vertex (0 = sharp)
function rounded(pts, radii, n = 16) =
    [for (i = [0 : len(pts) - 1])
        let(P = pts[i], Pp = pts[(i - 1 + len(pts)) % len(pts)], Pn = pts[(i + 1) % len(pts)])
        each (radii[i] > 0 ? fillet_corner(Pp, P, Pn, radii[i], n) : [P])];

module prism_xz(pts, y0, y1)
    translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(height = y1 - y0) polygon(pts);
module prism_yz(pts, x0, x1)
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = x1 - x0) polygon(pts);
module extrude_xz(y0, y1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(height = y1 - y0) children();
module cyl_x(d, x0, x1, y, z) translate([x0, y, z]) rotate([0, 90, 0])  cylinder(d = d, h = x1 - x0);
module cyl_y(d, y0, y1, x, z) translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0);
module cyl_z(d, z0, z1, x, y) translate([x, y, z0])                    cylinder(d = d, h = z1 - z0);
module rrect_y(w, h, r, cx, cz, y0, y1)
    extrude_xz(y0, y1) translate([cx, cz]) offset(r = r) square([w - 2*r, h - 2*r], center = true);
// 2-D concave fillet piece: fills the corner at `corner`, extending R into the quadrant `dir` = [±1, ±1]
// 2D "closing": fills every concave corner of the children with a radius-r fillet, leaves convex corners sharp
module fill_corners(r) offset(r = -r) offset(r = r) children();

module concave_fillet(corner, dir, r)
    difference() {
        translate([min(corner[0], corner[0] + dir[0]*r), min(corner[1], corner[1] + dir[1]*r)]) square([r, r]);
        translate([corner[0] + dir[0]*r, corner[1] + dir[1]*r]) circle(r = r, $fn = 48);
    }

// ------------------------------------------------------------------
//  ORANGE — bent main plate
// ------------------------------------------------------------------
//  The plate is a constant-thickness band behind the front-face polyline (PROFILE gives the
//  FRONT face, i.e. the bend heights as measured on the inside of the lower bends).  It is
//  built in 2-D (y, z): B = everything behind the front face, with its corners rounded
//  (inside radius RI_BEND, outside radius RI_BEND + T_PLATE), then band = B minus B shrunk
//  by T_PLATE.  The back-face kinks therefore come out a little higher than the front ones,
//  as on a real bent plate.  In the foot box the band is thickened to T_FOOT: the space
//  between the flat back face (y 0) and the band is filled up to the back of the lowest
//  diagonal, so the back face runs straight into the diagonal's back without a step.
RI_BEND = 4;                                  // [?] inside bend radius, "slightly rounded"
RO_BEND = RI_BEND + T_PLATE;                  // outside bend radius

module extrude_yz(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = x1 - x0) children();

module region_B() {                           // (y, z): region behind the front face, far-closed
    n = len(PROFILE);
    polygon(concat([[PROFILE[0][1], PROFILE[0][0] - 100]],
                   [for (p = PROFILE) [p[1], p[0]]],
                   [[PROFILE[n - 1][1], PROFILE[n - 1][0] + 100], [-200, PROFILE[n - 1][0] + 100], [-200, PROFILE[0][0] - 100]]));
}
module region_B_rounded()                     // concave corners RI, convex corners RO
    offset(r = RO_BEND) offset(r = -RO_BEND) offset(r = -RI_BEND) offset(r = RI_BEND) region_B();

// back of the lowest diagonal (bend 8 -> bend 7), a line parallel to its front, T_PLATE behind it
DIAG_D  = [Y_MID - T_FOOT, Z_BEND_7 - Z_BEND_8];                         // (dy, dz) of the diagonal
DIAG_P0 = [T_FOOT, Z_BEND_8] + T_PLATE * [-DIAG_D[1], DIAG_D[0]] / norm(DIAG_D);
function diag_back_z(y) = DIAG_P0[1] + (y - DIAG_P0[0]) * DIAG_D[1] / DIAG_D[0];
module foot_fill_2d()                         // (y, z): thickens the foot-box wall from T_PLATE to T_FOOT
    polygon([[0, PROFILE[0][0] - 100], [T_FOOT, PROFILE[0][0] - 100], [T_FOOT, Z_BEND_8 + 6],
             [5, diag_back_z(5)], [0, diag_back_z(0)]]);

module plate_band_2d() {
    difference() { region_B_rounded(); offset(r = -T_PLATE) region_B_rounded(); }
    foot_fill_2d();
}

module plate_raw() extrude_yz(-XMAX, XMAX) plate_band_2d();   // bent wall, full width

module main_plate() intersection() { plate_raw(); prism_xz(SIL, -10, 100); }

// ------------------------------------------------------------------
//  RED — rims and ribs, from the back face to the plate's back
// ------------------------------------------------------------------
// the whole space between the flat back face (y 0) and the plate's actual back face, full width
module rim_raw()
    extrude_yz(-XMAX, XMAX) intersection() {
        offset(delta = E) offset(r = -T_PLATE) region_B_rounded();
        translate([0, -200]) square([300, 1100]);
    }

// Outer rim: a continuous band RIM_W_C wide, offset inward from the plate's outer contour, so the
// corners come out as a founder would make them: at the frame corner (156, 426) the vertical
// side rim turns into the slanted rim, and at z 320 the slanted and column rims meet in a mitre.  The contour is extended above and below so no
// horizontal bands form at the top or bottom; the 8 mm top rim is added separately.
SIL_EXT = rounded([[-HW, Z_FRAME], [-HW, H_TOTAL + 100], [HW, H_TOTAL + 100], [HW, Z_FRAME],
                   [HWL, Z_LOWER], [HWL, -100], [-HWL, -100], [-HWL, Z_LOWER]],
                  [R_TRANS, 0, 0, R_TRANS, R_TRANS, 0, 0, R_TRANS], 12);
module outer_rim_2d() intersection() {
    difference() { polygon(SIL_EXT); offset(delta = -RIM_W_C) polygon(SIL_EXT); }
    translate([-HW - 1, Z_BASE - E]) square([W_FRAME + 2, H_TOTAL - RIM_W_TOP - Z_BASE + 2*E]);
}

module rim_bands_2d() {
    translate([-HW, H_TOTAL - RIM_W_TOP]) square([W_FRAME, RIM_W_TOP]);                    // top rim, 8
    outer_rim_2d();                                                                        // side, slanted and column rims, 13
    for (s = [-1, 1]) translate([s*RIB_X - RIB_W/2, RIB_Z0]) square([RIB_W, RIB_Z1 - RIB_Z0]);   // inner vertical ribs
    intersection() {                                                                       // screw pockets, kept inside the contour
        for (p = SCREW_HOLES_POCKET) translate(p) circle(r = POCKET_R, $fn = 48);
        polygon(SIL);
    }
    for (s = [-1, 1])                                                                          // horizontal connecting ribs
        translate([s > 0 ? RIB_X + RIB_W/2 - E : -(HWL - RIM_W_C) - E, HRIB_Z0])
            square([(HWL - RIM_W_C) - (RIB_X + RIB_W/2) + 2*E, HRIB_W]);
    // concave fillets where the horizontal ribs meet the inner ribs (x ±54) and the column rims (x ±79)
    for (s = [-1, 1], xf = [RIB_X + RIB_W/2, HWL - RIM_W_C], zf = [HRIB_Z0, HRIB_Z0 + HRIB_W])
        concave_fillet([s*xf, zf], [xf == RIB_X + RIB_W/2 ? s : -s, zf == HRIB_Z0 ? -1 : 1], HRIB_R);
}

// bevel on the inner ribs' top ends: the rib keeps its full depth at the flat back face and
// its top runs obliquely from the back face at z RIB_Z1 - RIB_BEVEL up to the main plate at
// z RIB_Z1 (the slope leans towards the plate, as in the side view)
module rib_top_bevel_cut()
    for (s = [-1, 1])
        translate([s*RIB_X - RIB_W/2 - 1, 0, 0])
            rotate([90, 0, 90]) linear_extrude(height = RIB_W + 2)
                polygon([[-1, RIB_Z1 - RIB_BEVEL], [yb(RIB_Z1) + 1, RIB_Z1 + 1],
                         [-1, RIB_Z1 + 1]]);

module rims() difference() {
    intersection() { rim_raw(); extrude_xz(-10, 100) rim_bands_2d(); }
    rib_top_bevel_cut();
}

// ------------------------------------------------------------------
//  Bosses, lugs, trunnions (cast on the plate)
// ------------------------------------------------------------------
module bosses() {
    cyl_y(BOSS_D,  yf(Z_CROSS) - E, BOSS_Y1,  0, Z_CROSS);                                // centre boss
    cyl_y(LBOSS_D, yb(Z_LBORE) - E, LBOSS_Y1, 0, Z_LBORE);                                // Ø48 boss
}

// trunnions (magenta) — added AFTER the windows are cut, so the right one can start inside the
// window (x 139) and show its 4 mm end face in the opening, as the back view draws it
// left trunnion with its box, as one (y, z) profile: box ∪ circle, concave corners filleted
module left_trunnion_box()
    extrude_yz(-HW - TR_L_LEN, -HW + RIM_W_F)
        offset(r = -LBOX_R) offset(r = LBOX_R) union() {
            translate([0, LBOX_Z0]) square([LBOX_Y1, LBOX_Z1 - LBOX_Z0 + 1]);
            translate([Y_TRUNNION, Z_CROSS]) circle(d = TR_L_D);
        }

module trunnions() {
    cyl_x(TR_L_D, -HW - TR_L_LEN, -HW + RIM_W_F, Y_TRUNNION, Z_CROSS);                    // left trunnion
    color("skyblue") left_trunnion_box();                                                  // box under it
    color("lime") extrude_yz(-LUG_X_END, -HW + RIM_W_F) fill_corners(PAD_FILLET_R) {         // top-left lug: teardrop ...
        hull() {
            translate([TOPBORE_Y, Z_TOPBORE]) circle(r = LUG_R);
            translate([XHOLE_L_Y, XHOLE_L_Z]) circle(r = XHOLE_L_R);
        }
        translate([TOPBORE_Y, Z_TOPBORE - LUG_PAD_H/2])                                       // ... plus the square pad round the
            square([LUG_PAD_Y1 - TOPBORE_Y, LUG_PAD_H]);                                      //     front M6, out to 23 in front of the bore
    }
    color("teal") extrude_yz(-UTR_X_END, -HW + RIM_W_F)                                     // upper left trunnion
        polygon([[0, UTR_Z0], [yf(UTR_Z0), UTR_Z0], [yf(588), 588], [yf(UTR_Z1), UTR_Z1], [0, UTR_Z1]]);
    color("gray") extrude_yz(HW - RIM_W_F, RTR_X_END) fill_corners(PAD_FILLET_R) {           // top-right trunnion: Ø41 disc ...
        translate([TOPBORE_Y, Z_TOPBORE]) circle(d = RTR_D);
        translate([TOPBORE_Y, Z_TOPBORE - LUG_PAD_H/2])                                       // ... plus the square pad round the
            square([LUG_PAD_Y1 - TOPBORE_Y, LUG_PAD_H]);                                      //     front M6, out to 23 in front of the bore
    }
    cyl_x(TR_R_D1, TR_R_X0, TR_R_X1, Y_TRUNNION, Z_CROSS);                                // right trunnion, larger cylinder
    cyl_x(TR_R_D2, TR_R_X1 - E, TR_R_X2, Y_TRUNNION, Z_CROSS);                            // smaller cylinder, protrudes 19
    prism_xz([[WING_X0, Z_CROSS - WING_H_ROOT/2], [WING_X0, Z_CROSS + WING_H_ROOT/2],          // wings, top and bottom
              [WING_X_END, Z_CROSS + WING_H_END/2], [WING_X_END, Z_CROSS - WING_H_END/2]],
             Y_TRUNNION - WING_T/2, Y_TRUNNION + WING_T/2);
}

// ------------------------------------------------------------------
//  GREEN rib, BLUE front plate, YELLOW base
// ------------------------------------------------------------------
// rib runs from the plate's FRONT face (following the diagonal between bends 8 and 7) to the channel strip
module central_rib()
    prism_yz([[yf(Z_BASE) - E, Z_BASE - E], [RIB_C_Y1 + E, Z_BASE - E], [RIB_C_Y1 + E, RIB_C_Z1],
              [yf(RIB_C_Z1) - E, RIB_C_Z1], [yf(Z_BEND_7) - E, Z_BEND_7], [yf(Z_BEND_8) - E, Z_BEND_8]], -RIB_C_T/2, RIB_C_T/2);

// bent channel cross-section extruded up, trimmed to the trapezoid outline
// one constant bent cross-section; the local widening of the recess is a cut (see cuts())
module front_plate() intersection() {
    translate([0, 0, Z_BASE - E]) linear_extrude(height = FP_Z_TOP - Z_BASE + E) polygon(fp_xs(FP_CH_W/2));
    prism_xz(FP_SIL, Y_FP0 - FP_CH_SET - 1, D_LOWER + 1);
}

// base: 190 x 25 profile with the two top corners rounded, extruded through the full depth
BASE_R_TOP = 2;                               // [?] visible in the front view, not dimensioned
module base()
    prism_xz(rounded([[-W_FOOT/2, 0], [W_FOOT/2, 0], [W_FOOT/2, H_FOOT], [-W_FOOT/2, H_FOOT]],
                     [0, 0, BASE_R_TOP, BASE_R_TOP], 8), 0, D_LOWER);

// ------------------------------------------------------------------
//  Cuts
// ------------------------------------------------------------------
module window_cuts()
    for (s = [-1, 1]) rrect_y(WIN_W, WIN_H, WIN_R, s*(WIN_PITCH/2 + WIN_W/2), Z_CROSS, -1, BOSS_Y1 + 1);

// children are only cut if the hole diameter d is at least MIN_HOLE_D
module drill(d) { if (d >= MIN_HOLE_D) children(); }

module cuts() {
    // --- frame ---
    translate([-SLOT_TOP_W/2 - SLOT_WIDEN, -1, H_TOTAL - SLOT_TOP_H]) cube([SLOT_TOP_W + 2*SLOT_WIDEN, 62, SLOT_TOP_H + 1]);
    cyl_y(BORE_C,  -1, BOSS_Y1 + 1, 0, Z_CROSS);
    cyl_y(CBORE_C, yb(Z_CROSS) - 1, yb(Z_CROSS) + CBORE_DEPTH, 0, Z_CROSS);
    cyl_x(TR_L_BORE, -HW - TR_L_LEN - 1, -HW + RIM_W_F + 5, Y_TRUNNION, Z_CROSS);
    cyl_x(TR_R_BORE,  TR_R_X0 - 5, TR_R_X2 + 1, Y_TRUNNION, Z_CROSS);                     // Ø24H9 through the right trunnion
    for (side = [-1, 1])                                                                   // the two end slits
        extrude_xz(Y_TRUNNION + side*SLIT_GAP/2 + (side > 0 ? 0 : -40), Y_TRUNNION + side*SLIT_GAP/2 + (side > 0 ? 40 : 0))
            hull() {
                translate([TR_R_X2 - SLIT_DEPTH + SLIT_W/2, Z_CROSS]) circle(d = SLIT_W, $fn = 48);
                translate([TR_R_X2, Z_CROSS - SLIT_W/2]) square([2, SLIT_W]);
            }
    drill(OIL_D) translate([OIL_X_AXIS, Y_TRUNNION, Z_CROSS]) rotate([0, 90 - OIL_ANGLE, 0])             // Ø8 hole at 75° to the axis, from above
        cylinder(d = OIL_D, h = WING_H_ROOT/2 + 5);                                        // long enough to exit through the top wing
    drill(14) cyl_x(14,   -UTR_X_END - 1, -HW + RIM_W_F + 2, HOLE14_Y, HOLE14_Z);                   // Ø14 through the upper trunnion and the rim
    cyl_x(TOPBORE_L, -LUG_X_END - 1, -LUG_X_END + TOPBORE_DEPTH, TOPBORE_Y, Z_TOPBORE);     // Ø20H9 into the top-left lug
    cyl_x(TOPBORE_R, RTR_X_END - TOPBORE_DEPTH, RTR_X_END + 1, TOPBORE_Y, Z_TOPBORE);       // Ø22H9 through the top-right trunnion and rim
    drill(5) cyl_z(5, Z_TOPBORE, Z_TOPBORE + RTR_D/2 + 1, RTR_M6_X, TOPBORE_Y);                        // M6x1 from its top into the Ø22 bore
    drill(5) cyl_y(5, TOPBORE_Y, LUG_PAD_Y1 + 1, RTR_M6_X, Z_TOPBORE);                                 // M6x1 from its pad face into the Ø22 bore
    drill(XHOLE_L_D) cyl_x(XHOLE_L_D, -LUG_X_END - 1, -HW + RIM_W_F + 2, XHOLE_L_Y, XHOLE_L_Z);               // Ø10H9 through the lug and the rim
    drill(5) cyl_z(5, Z_TOPBORE, Z_TOPBORE + LUG_R + 1, LUG_M6_TOP_X, TOPBORE_Y);                     // M6x1 (Ø5 tap drill) from the lug top into the Ø20 bore
    drill(5) cyl_y(5, TOPBORE_Y, LUG_PAD_Y1 + 1, LUG_M6_FRONT_X, Z_TOPBORE);                         // M6x1 from the pad's front face (y 51) into the Ø20 bore
    drill(4) cyl_y(4, -1, 60, LUG_D4_X, XHOLE_L_Z);                                                  // Ø4 right through the lug (back to front) and the Ø10 bore
    drill(10.2) cyl_x(10.2, -HW - TR_L_LEN - 1, -HW - TR_L_LEN + M12_DEPTH, M12_Y, M12_Z);               // M12 tap drill, from the end face of the box
    drill(OIL_D) cyl_z(OIL_D, Z_CROSS, Z_CROSS + TR_L_D/2 + 1, LTR_M8_X, Y_TRUNNION);                      // [?] M8 tap drill from the top of the Ø46 into the Ø20 bore
    drill(PLATE_D8_D) cyl_y(PLATE_D8_D, -1, 70, PLATE_D8_X, PLATE_D8_Z);                                      // Ø8 through the plate beside the slot
    drill(PLATE_D4_D) for (p = [PLATE_D4_A, PLATE_D4_B]) cyl_y(PLATE_D4_D, -1, 70, p[0], p[1]);                // [?] 2x Ø4 through the plate above the left window
    drill(TOP_D8_D) cyl_z(TOP_D8_D, H_TOTAL - TOP_HOLE_DEPTH, H_TOTAL + 1, TOP_D8_X, TOP_HOLE_Y);             // Ø8H7 from the top face, left
    drill(5) for (x = TOP_M6_X) cyl_z(5, H_TOTAL - TOP_HOLE_DEPTH, H_TOTAL + 1, x, TOP_HOLE_Y);        // 2x M6x1 (Ø5 tap drill) from the top face, right
    drill(SCREW_D) for (p = SCREW_HOLES) cyl_y(SCREW_D, -1, SCREW_DEPTH, p[0], p[1]);                      // Ø4 x 10 cover screws, from the back
    // --- lower ---
    cyl_y(LBORE_D, -1, LBOSS_Y1 + 1, 0, Z_LBORE);
    drill(10) for (p = HOLES_10H7) cyl_y(10, Y_FP0 - FP_CH_SET - 1, D_LOWER + 1, p[0], p[1]);   // through the recessed strip
    drill(14) for (p = HOLES_14)   cyl_y(14, Y_FP0 - FP_CH_SET - 1, D_LOWER + 1, p[0], p[1]);
    // recess opening 3 mm wider on each side between z 55 and 175: cut from the FRONT only,
    // the webs get thinner there while the back of the plate stays unchanged
    translate([-(FP_CH_W/2 + FP_CH_WIDEN), D_LOWER - FP_CH_SET, FP_CH_Z0])
        cube([FP_CH_W + 2*FP_CH_WIDEN, FP_CH_SET + 1, FP_CH_Z1 - FP_CH_Z0]);
    // gap in the base where the front-plate recess is (70 wide x 12 deep, full base height)
    translate([-FP_CH_W/2, D_LOWER - FP_CH_SET, -1]) cube([FP_CH_W, FP_CH_SET + 1, H_FOOT + 2]);
    // 16 x 3 groove down the middle of the recessed strip, continued through the base gap face
    translate([-FP_GROOVE_W/2, D_LOWER - FP_CH_SET - FP_GROOVE_D, -1]) cube([FP_GROOVE_W, FP_GROOVE_D + FP_CH_SET + 2, FP_Z_TOP + 2]);
    prism_yz(rounded([[RIB_WIN_Y0, RIB_WIN_Z0], [RIB_WIN_Y0 + RIB_WIN_W, RIB_WIN_Z0],               // rib window,
                      [RIB_WIN_Y0 + RIB_WIN_W, RIB_WIN_Z0 + RIB_WIN_H], [RIB_WIN_Y0, RIB_WIN_Z0 + RIB_WIN_H]],
                     [RIB_WIN_R, RIB_WIN_R, RIB_WIN_R, RIB_WIN_R], 6),                                 // corners R1
             -RIB_C_T/2 - 1, RIB_C_T/2 + 1);
    for (r = BASE_RECESSES)                                                                  // base underside recesses,
        extrude_xz(-1, D_LOWER + 1) hull() {                                                 // corners filleted R5
            translate([r[0] + RECESS_R, RECESS_DEPTH - RECESS_R]) circle(r = RECESS_R);
            translate([r[1] - RECESS_R, RECESS_DEPTH - RECESS_R]) circle(r = RECESS_R);
            translate([r[0], -1]) square([r[1] - r[0], 1]);
        }
    for (s = [-1, 1]) {
        cyl_z(22, -1, H_FOOT + 1, s*VHOLE_X, VHOLE_22_Y);
        drill(10) cyl_z(10, -1, H_FOOT + 1, s*VHOLE_X, VHOLE_10_Y);
    }
}

// ------------------------------------------------------------------
//  Assembly — preview colours match the marked-up drawing
// ------------------------------------------------------------------
module koziolek_all() {
    difference() {
        union() {
            difference() {                        // body with the windows cut first ...
                union() {
                    if (PART != "front_plate") {
                        color("orange")    main_plate();
                        color("red")       rims();
                        color("silver")    bosses();
                        color("limegreen") central_rib();
                        color("gold")      base();
                    }
                    if (PART != "frame") color("royalblue") front_plate();
                }
                window_cuts();
            }
            if (PART != "front_plate") color("magenta") trunnions();   // ... then the trunnions, which may reach into a window
        }
        cuts();                                   // bores, holes and all other cuts
    }
}

// PART selection: the front plate is separated from the rest on the top face of the base
// (z = Z_BASE) and on the back of its recessed strip, where the central rib ends (y = RIB_C_Y1).
module koziolek() {
    if (PART == "front_plate")
        intersection() { koziolek_all(); translate([-XMAX, 0, Z_BASE]) cube([2*XMAX, 200, H_TOTAL]); }
    else if (PART == "frame")
        difference() { koziolek_all(); translate([-XMAX, RIB_C_Y1, Z_BASE]) cube([2*XMAX, 200, H_TOTAL]); }
    else koziolek_all();
}

// Mirror so the part is oriented like the drawing when viewed from the front (see the note on
// coordinates at the top): the two-cylinder trunnion with wings and slits ends up on the
// viewer's right, the short Ø46 trunnion on the left.
scale(PRINT_SCALE) mirror([1, 0, 0]) koziolek();
