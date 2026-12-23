// =====================================================================
//  Tarcza linowa (rope sheave) 224 0671
//  Source: drawing 224091 "Części od Nr 2240671 do Nr 2240681", page 20
//
//  Scope of THIS version:
//    * axisymmetric body (rotate_extrude of the section)
//    * bevel gear Z6 (34 teeth, m 8) on the front cone, all teeth
//      (bevel_tooth_list can be reduced to three for a fast preview).
//      Outer tip corner of the teeth chamfered 5 x 5 (measured on the part)
//    * internal gear Z4 (31 teeth, m 6) on the hub side, all teeth
//      (int_tooth_list can be reduced to three for a fast preview)
//    * front rim Ø323..Ø355, 18 high (Z 30..48), with the 43 mm wide
//      gap at the top (12 o'clock) cut 17 deep, leaving 1 mm of rim, and
//      the lug next to it (left) extending the rim out to R188, 38 wide
//    * 9 mm deep cut in the front rim from 9 o'clock through the bottom to
//      ~4:30 (edges 3/7 and 48/50 from the centre lines, chord 257)
//    * rectangular window 54 x 13 through the upper disc at 9 o'clock
//    * two rope-clamp assemblies, mirrored about the vertical centre line:
//      lug = Ø320 wall thickened to R155 (5 thick, corners 105 apart, centred
//      135° / 45°, Z 0..22), M8 (Ø6.8) radial hole 36.5° from the vertical
//      (measured on the part), 5 deep Ø20 slot around the hole in the groove
//      bottom, 5 deep 8 wide groove running 75 away from 12 o'clock, and the
//      guide wedge (rim lip widening into the groove, 6 at the slot edge
//      tapering to 0 on the centre line, face parallel to the lip flank,
//      flush with the lip OD).
//      The right one is also flipped about the groove mid-plane (Z 17):
//      LEFT: hole Z 19, slot round towards the back, square at the front
//      rim; long groove Z 22..30 and wedge on the FRONT rim (Ø355).
//      RIGHT: hole Z 15, slot round towards the front, square at the back
//      rim; long groove Z 5..13 and wedge on the BACK rim (Ø360).
//    * boss right of the top gap: front rim extended inward to R142, 27
//      between the inner corners, Z 28..48, with a Ø4 x 21 hole centred on
//      the corner where its free side meets the Ø323 wall
//    * ledge Ø315..Ø323, 3 high (Z 28..31), at the foot of the front rim's
//      inner wall; R3 from the groove floor into the Ø315 wall
//    * NO lugs (M8 groove lugs and the front-face bosses left off)
//    * rope groove is constant (uninterrupted) around the circumference
//
//  Coordinate system
//    Z  = axis of rotation (axial direction)
//    Z = 0  at the plane of the big Ø360 rim lip (the BACK of the part;
//           left face in the section view). +Z = FRONT (teeth side).
//    hub protrudes to Z = -2.5, front rim face at Z = 48 ("48"),
//    bevel teeth tip out at Z ≈ 56 at their small end
//
//  The body profile was taken from the UPPER half of the section view
//  (the half not cut through a lug; it passes through a rim pocket, so
//  the rim block there is taken from the lower half: chain 6 / 3 / 17).
//  All numbers in mm. Values quoted on the drawing are used where
//  legible; the others were scaled from the drawing and are marked (~).
// =====================================================================

// Rendering: with all 34 + 31 teeth use the Manifold backend of OpenSCAD
// 2025 (Preferences > Advanced > 3D rendering, or --backend=manifold on
// the command line): about 1 min at $fn = 360. The CGAL backend needs
// hours for the full tooth set (10 min with 3 + 3 teeth).
$fn = 360;          // circumferential resolution of the revolve
fillet_segs = 10;   // points per fillet arc
sweep_angle = 360;  // 360 = full part; e.g. 270 = cutaway showing the section
render_part = true; // set false when including this file elsewhere
// Which bevel teeth to generate (tooth 0 is at bevel_phase = 12 o'clock,
// tooth 17 at 6 o'clock); the list itself is set below the gear data
// (bevel_tooth_list), because it needs z6.

// ---------------------------------------------------------------- dims
// hub
bore_d      = 22;      // Ø22 H9, through
hub_d1      = 36;      // Ø36 f8
hub_d2      = 40;      // Ø40 f8
hub_d3      = 46;      // Ø46
hub_z0      = -2.5;    // hub face stands 2.5 proud of the rim face
hub_z1      = 21;      // end of Ø36  (23.5 from hub face, "23.5")
hub_z2      = 33;      // end of Ø40  ("12")
hub_z3      = 46;      // right hub face ("5" of Ø46 + web + 2.5 overhang)

// vertical web (disc) between hub and internal-gear ring
web_zl      = 37.4;    // left  face of web (~)
web_zr      = 43.7;    // right face of web (~)   -> thickness 6.3 ("6")
web_top_r   = 174/2;   // Ø174 : outer end of the web right face = small end
                       //        of the bevel teeth (lower corner)

// internal gear ring Z4 (teeth are added to the ring bore, see below)
ring_r_root = 205.2/2; // Ds4 = 205.2  (root Ø of the internal gear = ring bore)
ring_r_tip  = 178.2/2; // Dg4 = 178.2  (tip  Ø of the internal gear)
ring_r_out  = 224/2;   // Ø224 step
ring_zl     = 21;      // left face of the ring body (~)
step_z      = 26.8;    // face at the Ø224 step (~)
cone_in_r0  = 118;     // inner cone surface: lower end (~)   (Ø236)
cone_in_r1  = 133;     // inner cone surface: upper end  Ø266
disc_zl     = 22;      // left face of the upper disc (~)

// rim / rope groove
rim_r_in    = 320/2;   // Ø320  inner face of rim ring
groove_r    = 336/2;   // Ø336  groove bottom
lip_r       = 360/2;   // Ø360  back rim lip
fin_r       = 355/2;   // Ø355  front rim
// Axial chain (view from above): 4 back rim + 1 flank taper + 24 groove
// + 1 flank taper + 18 front rim = 48. The rope groove is therefore 24 wide
// at the bottom (Ø336) and 26 wide at the top, both flanks tapered.
lip_t_top   = 4.0;     // back rim: thickness at its top edge, r = 180 ("4")
lip_t_bot   = 5.0;     // back rim: thickness at the groove bottom, r = 168
fin_zl_bot  = 29.0;    // front flank at the groove bottom -> 29 - 5 = 24
fin_zl_top  = 30.0;    // front flank at the top (r = 177.5) -> front rim
                       //   starts here: Z 30..48 = 18 high
rim_zr      = 48;      // front face of the front rim ("48" overall)
rim_cut     = 17;      // the gaps cut 17 deep into the front rim ("17"),
                       //   leaving a 1 mm sliver of rim (Z 30..31)
fin_zr      = rim_zr - rim_cut;  // = 31: floor of the gaps
recess_r    = 323/2;   // Ø323 : inner Ø of the rim block / groove outer wall
recess_z    = 28.0;    // (~) groove floor = front face of the upper disc ("6" thick: 22..28)
// Ledge at the foot of the Ø323 wall: the cast groove floor only runs out to
// Ø315 ("Ø315" in the section, solid circle in the front view); the Ø323
// bore of the rim is turned 17 deep from the front face (chain 6 / 3 / 17),
// which leaves a step 4 wide and 3 high, its top flush with the gap floors.
ledge_r     = 315/2;   // Ø315 : outer end of the groove floor
ledge_h     = 3;       // "3"  : ledge height, Z 28..31
ledge_z     = recess_z + ledge_h;   // = 31
recess_fil  = 3;       // (~) radius floor -> Ø315 wall (rim side of the groove around the bevel
                       //   gear): not dimensioned, drawn like the R3 on the back of the disc

// ----------------------------------------------- bevel gear Z6 (front cone)
// Drawing: Z6 = 34, mc = 8, α0 = 20°, shaft angle δ = 90°, Dp6 = 272,
//          pitch cone angle 2·δ6 = 153°32', apex 28 behind the hub face,
//          tooth height figures written along the tooth: 4,48 and 13,12
//          (4.48 + 13.12 = 17.6 = 2.2·m  -> full-depth tooth with a
//          shortened gear addendum, Gleason style, for the 8-tooth pinion)
//          Outer end of the teeth: turned to the cylinder Ø272, which is
//          the inner wall of the groove Ø272..Ø323 (floor Z = 28) in
//          front of the rim block. The root cone meets Ø272 at Z = 28.25.
z6        = 34;
bevel_tooth_list = [for (i = [0 : z6 - 1]) i];   // all 34 teeth
// three around 6 o'clock only (fast preview): bevel_tooth_list = [16, 17, 18];
// none:       bevel_tooth_list = [];
m6        = 8;                      // module at the large (outer) end
alpha6    = 20;                     // pressure angle
delta6    = (153 + 32/60) / 2;      // pitch cone half angle  76.767°
Dp6       = z6 * m6;                // 272 = pitch Ø at the large end
apex_z    = hub_z3 + 28;            // pitch-cone apex on the axis, Z = 74
ha6       = 4.48;                   // gear addendum   (drawing "4,48")
hf6       = 13.12;                  // gear dedendum   (drawing "13,12")
rootfil6  = 2.0;                    // root fillet radius (large end) (~)
bevel_phase = 90;                   // tooth centre at 90° (12 o'clock), as drawn
Re6       = (Dp6/2) / sin(delta6);  // outer cone distance        139.71
// inner cone distance: chosen so that the small-end back cone meets the
// web right face exactly at Ø174 (lower corner on the drawing)
Ri6       = web_top_r*sin(delta6) + (apex_z - web_zr)*cos(delta6);   // 91.63
b6        = Re6 - Ri6;              // face width ≈ 48   (drawing "50")

// derived points of the tooth zone, as [z, r]
_g6   = [-cos(delta6),  sin(delta6)];   // along the pitch cone, apex -> large end
_n6   = [ sin(delta6),  cos(delta6)];   // normal to the pitch cone, towards tips
_Pe6  = [apex_z, 0] + Re6*_g6;          // pitch point, large end  (42.0, 136)
_Pi6  = [apex_z, 0] + Ri6*_g6;          // pitch point, small end  (53.0, 89.2)
delta_a6 = delta6 + atan(ha6/Re6);      // tip  cone angle  78.60°
delta_f6 = delta6 - atan(hf6/Re6);      // root cone angle  71.40°
// LARGE end: the teeth are bounded by the cylinder Ø272 (= Dp6), which
// also forms the inner wall of the groove Ø272..Ø323 in front of the rim
outerR6 = Dp6/2;                                       // 136
rootE6 = [apex_z - outerR6/tan(delta_f6), outerR6];    // (28.25, 136) - at the recess face
tipE6  = [apex_z - outerR6/tan(delta_a6), outerR6];    // (46.6, 136)
// SMALL end: back cone (perpendicular to the pitch cone) through Ø174/Ø177
tipI6  = _Pi6 + ha6*(Ri6/Re6)*_n6;      // tip  corner, small end  (55.9, 89.9)
rootI6 = _Pi6 - hf6*(Ri6/Re6)*_n6;      // root corner, small end  (44.6, 87.2)
// Chamfer of the outer tip corner of the teeth (measured on the part, not
// in the drawing): from 5 below the tip on the Ø272 end face to 5 inward
// from it on the tip cone, turned on the blank, i.e. the same for all teeth
tip_chamfer_dz = 5;                     // down the Ø272 end face from the tooth tip
tip_chamfer_dr = 5;                     // inward along the tip from the Ø272 end face

// ------------------------------------- internal gear Z4 (hub side, in the ring)
// Drawing: Z4 = 31, m = 6, α0 = 20°, Dp4 = 186, Dg4 = 178.2 (tip, teeth
//          point inwards), Ds4 = 205.2 (root = bore of the ring body).
//          Addendum 3.9 = 0.65 m and dedendum 9.6 = 1.6 m -> a 2.25 m deep
//          tooth with profile shift x = +0.35 (thins the internal teeth so
//          that a small, positively shifted pinion fits).
z4        = 31;
m4        = 6;
alpha4    = 20;
Dp4       = z4 * m4;                 // 186
Dg4       = 2 * ring_r_tip;          // 178.2
Ds4       = 2 * ring_r_root;         // 205.2
ha4       = (Dp4 - Dg4) / 2;         // 3.9
hf4       = (Ds4 - Dp4) / 2;         // 9.6
x4        = 1 - ha4 / m4;            // 0.35
// Mating pinion 2240681 (lower left on the page): Z3 = 11, m 6, α 20°,
//          Dp3 = 66, Dg3 = 75.9, Ds3 = 53.1  ->  centre distance 60.
// Flank shape: as on every internal gear the tooth flanks are CONCAVE, so
// that the space between two teeth is a convex shape like the pinion tooth
// that goes into it. A true involute would flare to 18.7 mm at the bore and
// leave only a 2 mm slit, so each flank is ONE gently concave curve from the
// tip corner to the root corner (tangent to the involute at the tip, ~R94),
// lying everywhere inside the exact involute tooth -> the pinion teeth fit
// with clearance -> and ending on a FLAT root land (a section of the
// Ø205.2 circle) between the teeth. Tooth thickness at the pitch circle is
// 7.3 instead of the involute's 7.9, i.e. ~0.6 mm extra backlash.
int_space_root = 7.3;                // gap between neighbouring teeth at Ø205.2
                                     //   (max ≈ 9.5 for a concave flank)
rootfil4  = 1.0;                     // root fillet radius
tipround4 = 0.8;                     // round on the tip edges
int_z0    = ring_zl;                 // face width: ring face (Z 21) ...
int_z1    = web_zl;                  // ... to the web (Z 37.4)
int_phase = 180;                     // tooth 0 at 9 o'clock -> a tooth SPACE on the
                                     //   3 o'clock axis, as the dotted teeth show
// Which teeth to generate (tooth i is at int_phase + i*360/z4):
// 15 and 16 are the two teeth either side of 3 o'clock, 17 the next one up
int_tooth_list = [for (i = [0 : z4 - 1]) i];     // all 31 teeth
// three next to 3 o'clock only (fast preview): int_tooth_list = [15, 16, 17];

// ------------------------------------------------------------ orientation
// "FRONT" = the side with the bevel teeth and the thick rim block (+Z).
// The drawing's front view (upper left picture) looks at that side, so
// in the model:  top (12 o'clock) = +Y, bottom = -Y (the three teeth),
//                left (9 o'clock, rectangular hole) = -X, right = +X.

// ------------------------------------- rectangular window in the upper disc
// Front view, 9 o'clock (left): a straight-sided rectangle 54 (tangential)
// x 13 (radial), its inner edge 141 from the centre ("141", "13"), centred
// on the horizontal axis. It goes through the 6 mm upper disc (Z 22..28),
// from the cavity on the hub side into the groove in front of the rim block.
win_len   = 54;
win_wid   = 13;
win_r_in  = 141;            // inner edge; outer edge at 154
win_angle = 180;            // -X = left / 9 o'clock in the front view

// ------------------------------------------- gap in the front rim block
// Front view, 12 o'clock (top): the 18 mm front rim (Z 30..48) is cut
// 17 deep (down to Z = 31) over a sector with radial sides, 43 wide at
// Ø355 ("43", and "40" at Ø323). A 1 mm sliver of rim remains there, as
// the upper half of the section view shows.
// List of [centre angle, width at Ø355]; more gaps can be added here.
rim_gap_list = [[90, 43]];

// ------------------------------------ lug on the front rim next to the gap
// Front view: immediately LEFT of the 43 gap the front rim (Z 30..48) is
// extended outward to R188 ("Ø376") over a width of 38 (chord, measured at
// R188; the sides are radial, as drawn). Its right side is the gap's left
// side. The Ø4 hole drawn at its left end (r ≈ 180) is not modelled yet.
lug_r_out = 188;
lug_width = 38;             // chord at lug_r_out
lug_side  = +1;             // +1 = left of the gap (counter-clockwise), -1 = right

// ------------------------------ M8 holes of the two rope-clamp lugs (groove)
// RADIAL holes (axis through the centre), 36.5° either side of the vertical
// centre line - measured on the physical part; the drawing's "90" in the
// view from above is the X of the hole where it passes through the lug.
// LEFT hole 19 from the back face of the Ø360 rim ("19"), RIGHT hole 15
// from it ("15"). The whole clamp assembly (lug, slot, long groove, guide
// wedge, hole) exists on both sides, mirrored about the vertical centre
// line; the differences of the right one are listed with its parameters.
m8_tap_d      = 6.8;        // M8 tap drill (thread not modelled)
clamp_hole_z  = 19;         // LEFT: from the back face Z = 0
clamp_hole_ang = 90 + 36.5; // LEFT: 126.5°
clamp_hole_r0 = 150;        // inner end of the drilled holes (inside R155)
clamp_hole_r1 = 174;        // outer end, in the rope groove
// RIGHT clamp assembly
clampR_hole_z   = 15;                 // "15 from the outside of the lower rim"
clampR_hole_ang = 90 - 36.5;          // 53.5°, same distance from the centre line
clampR_lug_ang  = 180 - 135;          // 45°  (lug chord 105 as on the left)
// The right assembly is the left one mirrored about the vertical centre line
// AND about the mid-plane of the rope groove (Z 17): everything that sits
// against the FRONT rim on the left sits against the BACK rim on the right.
// Right slot: Ø20 round end towards the FRONT rim (centred on the hole),
// square end at the BACK rim (stops at its flank, Z 5; the lines above the
// back face at X 80..100 in the view from above are the extension lines of
// the "20" dimension, not a tab - the lug is flush with the back face like
// the left one). Right long groove: along the back-rim flank, Z 5..13 ("8"
// in the view from above, band from the Z 5 flank line to Z 13.5), towards
// 3 o'clock. Right guide wedge: the BACK rim widening into the groove
// (slanted double line from X 0, Z 4/5 to the slot edge, Z 10/11).
clampR_slot_z0   = lip_t_bot;         // 5: square end of the slot at the back-rim flank
clampR_groove_z0 = lip_t_bot;         // 5: flank of the back rim at the groove bottom
clampR_groove_z1 = clampR_hole_z - 2; // 13 -> 8 wide

// ------------------------------------------ left rope-clamp lug + its slot
// Front view (hatched local section around 10:30): the Ø320 wall of the
// rim ring is thickened inward to R155 ("r 155"; "5" = its thickness) over
// an arc whose inner corners are 105 apart ("105"), centred at 135°. The
// M8 hole is 8.5° from the lug centre, towards 12 o'clock. Height: from
// the back face (Z 0, flush with the Ø360 back rim) to the upper disc
// (Z 22), which already fills r 155..160 above that.
clamp_lug_r_in  = 155;
clamp_lug_chord = 105;      // between the inner corners (at R155)
clamp_lug_ang   = 135;      // LEFT centre angle (10:30 in the front view)
clamp_lug_z0    = 0;           // flush with the back face of the Ø360 rim
clamp_lug_z1    = disc_zl;     // 22
// Slot ("groove") in the groove bottom around the hole, as drawn in the
// view from above: 5 deep (Ø336 -> Ø326), 20 wide (Ø20 round end towards
// the back rim, centred on the hole), square end at the front rim (Z 30).
clamp_slot_depth = 5;
clamp_slot_width = 20;
clamp_slot_z1    = fin_zl_top; // 30
// Extension of the slot to the LEFT (front view), continuing its square
// part along the groove bottom: 5 deep, 8 wide (from 3 below the hole
// centre line, Z 22, to the front rim, Z 30), ending 75 from the hole
// centre ("75" in the front view; straight distance, not arc), radial end.
clamp_groove_len = 75;         // chord from the hole centre to the end
clamp_groove_off = 3;          // groove starts this far below the hole centre line -> 8 wide
// Rope guide wedge (view from above: the slanted double line from the slot
// to the centre line): on the 12-o'clock side of the slot the rim lip
// widens into the rope groove, 6 wide right at the slot edge, tapering
// linearly (along the arc) to nothing on the vertical centre line (90°).
// Radially from the groove bottom (Ø336) up to and flush with the OD of its
// lip (checked on the part: same height as the rim). Its sloping face runs
// parallel to the lip's 1 mm groove flank (the two drawn lines are 1 apart).
// LEFT: the front lip (Ø355), wedge towards -Z; RIGHT: the back lip (Ø360),
// wedge towards +Z.
wedge_w   = 6;                 // axial width at the slot edge
wedge_end = 90;                // angle where it runs out (vertical centre line)

// ------------------------------------ boss on the front face next to the gap
// Front view: RIGHT of the 43 gap (towards 3 o'clock) the front rim extends
// inward to R142 over 27 (chord between its inner corners, "27"), from the
// groove floor (Z 28) up to the front face (Z 48); its left side is the
// gap's right side. A Ø4 hole, 21 deep from the front face ("Ø4 x 21"),
// is centred exactly on the corner where the boss's free (right) side meets
// the Ø323 rim wall, so the bore straddles boss and rim.
boss_r_in       = 142;
boss_chord      = 27;          // between the inner corners at R142
boss_side       = -1;          // -1 = right of the gap (clockwise), +1 = left
boss_hole_d     = 4;
boss_hole_depth = 21;
boss_hole_r     = recess_r;    // 161.5: on the Ø323 wall ...
boss_hole_off   = 0;           // ... and on the free side face = the corner

// ------------------------------------ 9 mm deep cut in the front rim
// Front view: starts at the left just below the horizontal centre line
// (start edge from 3 below it at Ø355 to 7 below it at Ø323: "3", "7"),
// runs through the whole lower left quadrant and ends in the lower right
// quadrant with an edge from 48 right of the vertical centre line at Ø323
// to 50 at Ø355 ("48", "50"). Chord between the two Ø323 corners = 257
// ("257"). Depth 9 (Z 39..48; the step in the lower half of the section).
cut2_depth = 9;
cut2_start = [3, 7];        // below the horizontal centre line: at Ø355, at Ø323
cut2_end   = [48, 50];      // right of the vertical centre line: at Ø323, at Ø355

// ---------------------------------------------------------------- info
// Overall: back rim face Z=0 ... front rim face Z=48 ("48"); the bevel tooth
//          tips reach Z≈56 near the centre (the bump in the top view)
// Left off for later:
//   - the Ø4 hole at the left end of the R188 rim lug (r ≈ 180, ~109°)
//   - front-face ribs right of the boss (thick lines at ~72° and r ≈ 155)
//   - two M8 lugs in the rope groove (top view, at ±90 from the centre)
//   - bosses/ribs on the front face between the bevel gear and the rim
//     (r ≈ 142..161.5, wall "5", Ø4 hole at r = 155)

// ------------------------------------------------- rounded-polygon helpers
function _unit(v) = v / norm(v);
function _arc(c, r, a0, a1, n) =
    [for (i = [0:n]) c + r * [cos(a0 + (a1 - a0) * i / n),
                               sin(a0 + (a1 - a0) * i / n)]];
// replace corner p1 (between p0 and p2) by a fillet arc of radius rad
function _fillet(p0, p1, p2, rad, n) =
    let(d1  = _unit(p0 - p1),
        d2  = _unit(p2 - p1),
        ang = acos(max(-1, min(1, d1 * d2))),       // interior angle
        t   = rad / tan(ang / 2),                    // tangent length
        t1  = p1 + d1 * t,
        t2  = p1 + d2 * t,
        c   = p1 + _unit(d1 + d2) * rad / sin(ang / 2),
        a0  = atan2(t1[1] - c[1], t1[0] - c[0]),
        a1  = atan2(t2[1] - c[1], t2[0] - c[0]),
        da  = ((a1 - a0 + 540) % 360) - 180)         // shortest sweep
    _arc(c, rad, a0, a0 + da, n);
// pts = [[x, y, radius], ...]  (radius optional / 0 = sharp corner)
function rounded_poly(pts, n = 8) =
    [for (i = [0:len(pts) - 1])
        let(p   = pts[i],
            rad = len(p) > 2 ? p[2] : 0,
            p0  = pts[(i - 1 + len(pts)) % len(pts)],
            p2  = pts[(i + 1) % len(pts)])
        each (rad > 0
              ? _fillet([p0[0], p0[1]], [p[0], p[1]], [p2[0], p2[1]], rad, n)
              : [[p[0], p[1]]])];

// ------------------------------------------------------------ profile
// Half section as [z, r, fillet] going around the material.
// The bevel tooth zone is the ROOT cone (as hatched on the drawing); the
// teeth are added on top of it afterwards.
profile_zr = [
    // hub, bore side -> outer
    [hub_z0,      bore_d/2,     0  ],
    [hub_z0,      hub_d1/2,     0.5],
    [hub_z1,      hub_d1/2,     0  ],
    [hub_z1,      hub_d2/2,     0.5],
    [hub_z2,      hub_d2/2,     0  ],
    [hub_z2,      hub_d3/2,     0.5],
    // web, left face up to the internal-gear ring
    [web_zl,      hub_d3/2,     3  ],   // R3 (drawing)
    [web_zl,      ring_r_root,  3  ],
    [ring_zl,     ring_r_root,  0  ],   // ring body, left face
    [ring_zl,     ring_r_out,   0  ],
    [step_z,      ring_r_out,   1.5],   // Ø224 step
    [step_z,      cone_in_r0,   0  ],
    [disc_zl,     cone_in_r1,   0  ],   // inner cone surface (Ø266 at top)
    [disc_zl,     rim_r_in,     3  ],   // upper disc, left face -> rim ring
    // rim ring and front lip
    [0,           rim_r_in,     0  ],
    [0,           lip_r,        0.8],
    [lip_t_top,   lip_r,        0.8],
    [lip_t_bot,   groove_r,     1.5],   // groove bottom Ø336
    [fin_zl_bot,  groove_r,     1.5],
    [fin_zl_top,  fin_r,        0.5],   // front lip Ø355 ...
    [rim_zr,      fin_r,        1  ],   // ... continues as the thick rim block
    [rim_zr,      recess_r,     1  ],   // front face Z=48, inner Ø323
    [ledge_z,     recess_r,     0  ],   // Ø323 bore down to the ledge, Z=31
    [ledge_z,     ledge_r,      0  ],   // ledge top in to Ø315
    [recess_z,    ledge_r,      recess_fil],   // Ø315 wall down to the floor Z=28, R3 into the floor
    // bevel gear body (root cone), bounded outside by the Ø272 cylinder
    [recess_z,    outerR6,      0  ],   // groove floor Z=28 ends at Ø272
    [rootE6[0],   rootE6[1],    0  ],   // root cone starts 0.25 above it
    [rootI6[0],   rootI6[1],    0  ],   // root cone down to the small end
    [web_zr,      web_top_r,    0  ],   // small-end back cone -> web face (Ø174)
    // web right face -> hub
    [web_zr,      hub_d3/2,     1.5],
    [hub_z3,      hub_d3/2,     0.5],
    [hub_z3,      bore_d/2,     0  ],
];

// rotate_extrude wants [radius, height]
profile_rz = [for (p = profile_zr) [p[1], p[0], len(p) > 2 ? p[2] : 0]];

module section_2d() { polygon(rounded_poly(profile_rz, fillet_segs)); }

module tarcza_linowa_blank() {
    rotate_extrude(angle = sweep_angle, convexity = 10) section_2d();
}

// ------------------------------------------------------ bevel gear teeth
// Straight bevel teeth, octoid approximated by Tredgold's equivalent spur
// gear: the tooth profile is drawn in the normal plane at the large end
// and extruded towards the apex with a linear scale (standard taper:
// everything, including the depth, shrinks proportionally to the cone
// distance). Each tooth is a separate solid standing on the root cone,
// with a 1 mm foot reaching into the body so the union is clean.
function inv(a) = tan(a) - a * PI / 180;        // involute function [rad]

tipround6 = 0.6;                                // small round on the tip edges

// Flank curvature: involute of a spur gear with zv6_profile teeth, module m6.
//   z6 (34)            -> the clearly curved "typical" tooth form drawn over
//                         the three teeth in the front view (flank is an
//                         involute down to the base circle, 8 mm below
//                         pitch, and radial below that)
//   z6/cos(delta6) (148.5) -> Tredgold's equivalent gear, the theoretical
//                         normal section of a bevel tooth (almost straight)
zv6_profile = z6;

module bevel_tooth_2d() {
    Rv  = zv6_profile * m6 / 2;                 // pitch radius of the profile gear (136)
    rb  = Rv * cos(alpha6);                     // base radius (127.8)
    // tooth thickness at the pitch cone: the shortened addendum acts like
    // a negative profile shift of (m - ha)
    s   = m6 * PI / 2 - 2 * (m6 - ha6) * tan(alpha6);   // 10.0
    psi = s / (2 * Rv);                         // tooth half angle at pitch [rad]
    rf  = Rv - hf6;                             // root radius
    ra  = Rv + ha6;                             // tip radius
    N   = 16;
    function theta(rho) =                       // tooth half angle at radius rho [rad]
        psi + inv(alpha6) - (rho > rb ? inv(acos(rb / rho)) : 0);   // radial below rb
    function pt(rho, sgn) =
        [sgn * rho * sin(theta(rho) * 180 / PI), -Rv + rho * cos(theta(rho) * 180 / PI)];
    right = [for (i = [0:N])    pt(rf + (ra - rf) * i / N, +1)];   // root -> tip
    left  = [for (i = [N:-1:0]) pt(rf + (ra - rf) * i / N, -1)];   // tip -> root
    u0    = right[0][0];                        // half width at the root
    // foot: follows the actual root surface (its trace in the normal plane
    // is nearly flat: radius Re6*tan(delta6) - hf6), slightly below it, and
    // reaches 1 mm into the body; wide enough to carry the root fillets
    w     = u0 + rootfil6 + 0.5;
    Rt    = Re6 * tan(delta6);                  // Tredgold radius (594)
    foot  = [for (u = [-w, -w/2, 0, w/2, w]) [u, -Rt + sqrt((Rt-hf6)*(Rt-hf6) - u*u) - 0.05]];
    base  = concat([[-w, -hf6 - 1]], foot, [[w, -hf6 - 1]]);
    // closing (grow, shrink) = root fillets
    offset(r = -rootfil6) offset(r = rootfil6) union() {
        // flanks + tip, with the tip edges rounded (opening = shrink, grow);
        // extended 0.5 below the root so it overlaps the foot
        offset(r = tipround6) offset(delta = -tipround6)
            polygon(concat(right, left, [[-u0, -hf6 - 0.5], [u0, -hf6 - 0.5]]));
        polygon(base);
    }
}

// one tooth, centred on the +X axis, running past the large end (it is
// trimmed to the Ø272 cylinder in bevel_gear_z6_teeth)
module bevel_tooth() {
    R0 = Re6 + 5;                               // beyond the Ø272 cylinder
    R1 = Ri6 + 0.1;                             // small end back cone
    // local frame: x = circumferential, y = tooth height (along _n6),
    //              z = along the pitch cone towards the apex
    multmatrix([[ 0, cos(delta6), -sin(delta6), R0 * sin(delta6)],
                [-1, 0,            0,           0               ],
                [ 0, sin(delta6),  cos(delta6), apex_z - R0 * cos(delta6)],
                [ 0, 0,            0,           1               ]])
        linear_extrude(height = R0 - R1, scale = R1 / R0, convexity = 4)
            scale(R0 / Re6) bevel_tooth_2d();
}

// conical chamfer of the outer tip corner: through (Ø272 face, tip - 5) and
// (5 inside the Ø272 face, on the tip cone), extended 1 beyond both so that
// no edge of the cutter lies on a tooth surface
module bevel_tip_chamfer() {
    r1 = outerR6 - tip_chamfer_dr;               // 131
    z1 = apex_z - r1 / tan(delta_a6);            // tooth tip at r1 (47.6)
    z0 = tipE6[0] - tip_chamfer_dz;              // 41.6 on the Ø272 face
    k  = (z1 - z0) / tip_chamfer_dr;             // rise per mm inward (1.2)
    rotate_extrude(convexity = 2)
        polygon([[r1 - 1, z1 + k], [outerR6 + 4, z0 - 4 * k],
                 [outerR6 + 4, apex_z], [r1 - 1, apex_z]]);
}

module bevel_gear_z6_teeth() {
    difference() {
        intersection() {
            union()
                for (i = bevel_tooth_list)
                    rotate([0, 0, bevel_phase + i * 360 / z6]) bevel_tooth();
            // outer end of the teeth = cylinder Ø272 (inner wall of the groove)
            cylinder(r = outerR6, h = 2 * apex_z, center = true);
        }
        bevel_tip_chamfer();
    }
}

// ----------------------------------------------------- cut-outs (subtracted)
module disc_window_cut() {
    rotate([0, 0, win_angle])
        translate([win_r_in, -win_len/2, disc_zl - 5])
            cube([win_wid, win_len, recess_z - disc_zl + 10]);
}

// sector-shaped gap in the front rim, from Z = fin_zr (= 48 - 17) up
module rim_gap_cut(ang, width) {
    half = asin((width / 2) / fin_r);           // half angle of the sector
    rotate([0, 0, ang - half])
        rotate_extrude(angle = 2 * half, convexity = 2)
            translate([recess_r - 1, fin_zr])
                square([fin_r + 2 - (recess_r - 1), rim_zr + 1 - fin_zr]);
}
module rim_gaps_cut() { for (g = rim_gap_list) rim_gap_cut(g[0], g[1]); }

// ------------------------------------------------ rope-clamp assemblies
// All clamp modules take the hole angle `ha` and `side` (+1 = left of the
// vertical centre line, i.e. angles > 90°; -1 = right). "Towards 12
// o'clock" is -side in angle, "away from it" is +side.

// lug: Ø320 wall thickened inward to R155 over the 105 chord, Z z0..22
module rope_clamp_lug(ang_c, z0 = clamp_lug_z0) {
    half = asin((clamp_lug_chord / 2) / clamp_lug_r_in);        // 19.8°
    rotate([0, 0, ang_c - half])
        rotate_extrude(angle = 2 * half, convexity = 2)
            translate([clamp_lug_r_in, z0])
                square([rim_r_in + 1 - clamp_lug_r_in, clamp_lug_z1 - z0]);
}

// slot in the groove bottom around the hole: Ø20 round end centred on the
// hole (Z hz), 5 deep, square end at Z z_end: LEFT z_end = 30 (front rim,
// round end towards the back), RIGHT z_end = 5 (back-rim flank, round end
// towards the front)
module rope_clamp_slot(ha, hz, z_end = clamp_slot_z1) {
    rotate([0, 0, ha])
        translate([groove_r - clamp_slot_depth, 0, 0])
            rotate([90, 0, 90])            // 2-D (tangential, Z), extruded radially outwards
                linear_extrude(height = clamp_slot_depth + 30, convexity = 2)
                    hull() {
                        translate([0, hz]) circle(d = clamp_slot_width, $fn = 48);
                        translate([-clamp_slot_width / 2, min(hz, z_end)])
                            square([clamp_slot_width, abs(z_end - hz)]);
                    }
}

// long groove: 8 wide, 5 deep, from the hole away from 12 o'clock, ending
// 75 (chord) from the hole centre. Axial range z0..z1: LEFT Z 22..30 (to the
// front rim), RIGHT Z 5..13 (from the back-rim flank).
module rope_clamp_groove(ha, side, z0 = clamp_hole_z + clamp_groove_off, z1 = clamp_slot_z1) {
    r_mid = groove_r - clamp_slot_depth / 2;                     // 165.5
    da = 2 * asin((clamp_groove_len / 2) / r_mid);               // 26.2°
    rotate([0, 0, side > 0 ? ha : ha - da])
        rotate_extrude(angle = da, convexity = 2)
            translate([groove_r - clamp_slot_depth, z0])
                square([clamp_slot_depth + 10, z1 - z0]);
}

// guide wedge: the rim lip widening into the groove, wedge_w at the slot
// edge (12-o'clock side), tapering to 0 at wedge_end (90°); its sloping
// face runs parallel to the lip's groove flank.
// axial = -1: front lip (Ø355), the wedge grows towards -Z (LEFT);
// axial = +1: back lip (Ø360), the wedge grows towards +Z (RIGHT).
module rope_guide_wedge(ha, side, axial = -1) {
    a_edge = ha - side * asin((clamp_slot_width / 2) / groove_r);  // slot edge on the 12-o'clock side
    a_lo = side > 0 ? wedge_end - 0.5 : a_edge - 1.5;  // 0.5 past the centre line (nothing is left there),
    a_hi = side > 0 ? a_edge + 1.5 : wedge_end + 0.5;  // 1.5 into the slot (the slot cut trims it)
    // the lip's groove flank Z(r), linear between the groove bottom and the OD
    r_od = axial < 0 ? fin_r      : lip_r;
    z_od = axial < 0 ? fin_zl_top : lip_t_top;
    z_gb = axial < 0 ? fin_zl_bot : lip_t_bot;
    function flank(r) = z_gb + (r - groove_r) * (z_od - z_gb) / (r_od - groove_r);
    // radially from inside the groove-bottom wall up to the lip OD (flush with
    // it). The OD is kept a hair inside the lip's faceted cylinder (its facet
    // sagitta + 5 µm: 0.012 at $fn = 360): exactly coincident surfaces make
    // CGAL crawl, and the two facet sets must not cross each other.
    ri = groove_r - 1;
    ro = r_od - (r_od * (1 - cos(180 / ($fn > 0 ? $fn : 360))) + 0.005);
    k = wedge_w / abs(a_edge - wedge_end);  // wedge thickness per degree (mm/°)
    // blank: band from 0.9 inside the lip to 1 beyond the wedge tip, parallel to the flank
    band = [[ri, flank(ri) - axial * 0.9], [ro, flank(ro) - axial * 0.9],
            [ro, flank(ro) + axial * (wedge_w + 1)], [ri, flank(ri) + axial * (wedge_w + 1)]];
    zs = [for (p = band) p[1]];
    z0 = min(zs) - 0.1;  h = max(zs) - min(zs) + 0.2;
    // The sloping face  Z = flank(r) -/+ k * (angle - wedge_end)  is linear in r
    // and in the angle. It is made exactly as a twisted extrusion (the angle
    // shifts by 1/k degrees per mm of Z) of a 2-D region bounded by the
    // Archimedean spiral  phi(r) = wedge_end + flank(r) / k.
    spiral = [for (r = [ri - 2 : 1 : ro + 2]) [r, wedge_end + flank(r) / k]];
    n = len(spiral);
    span = side * 90;                        // region on the +angle (left) / -angle (right) side of the spiral
    pts = concat(
        [for (p = spiral) [p[0] * cos(p[1]), p[0] * sin(p[1])]],
        [for (i = [1 : 9]) let(a = spiral[n - 1][1] + span * i / 9, r = ro + 2) [r * cos(a), r * sin(a)]],
        [for (j = [n - 1 : -1 : 0]) let(p = spiral[j], a = p[1] + span) [p[0] * cos(a), p[0] * sin(a)]],
        [for (i = [8 : -1 : 1]) let(a = spiral[0][1] + span * i / 9, r = ri - 2) [r * cos(a), r * sin(a)]]);
    intersection() {
        rotate([0, 0, a_lo])
            rotate_extrude(angle = a_hi - a_lo, convexity = 2) polygon(band);
        translate([0, 0, z0])
            linear_extrude(height = h, twist = h / k, slices = ceil(h / k / 1.5), convexity = 4)
                rotate([0, 0, -z0 / k]) polygon(pts);
    }
}

module rope_clamp_hole(ha, hz) {
    rotate([0, 0, ha])
        translate([clamp_hole_r0, 0, hz])
            rotate([0, 90, 0])
                cylinder(d = m8_tap_d, h = clamp_hole_r1 - clamp_hole_r0, $fn = 48);
}

// full-height prism over the slot's width (its two side walls), used to end
// the guide wedge exactly at the slot wall. Without it the wedge sector,
// which overlaps the slot by 1.5°, would be cut by the slot only above the
// slot's square end and leave a 1 mm step on the lip's flank inside the
// slot (right side: flank Z 4..5, slot end Z 5). 0.01 wider than the slot
// so that no face coincides with the slot cut.
module rope_clamp_slot_prism(ha) {
    rotate([0, 0, ha])
        translate([groove_r - clamp_slot_depth - 1, -(clamp_slot_width / 2 + 0.01), -10])
            cube([40, clamp_slot_width + 0.02, 70]);
}

// the two assemblies: additive parts ...
module rope_clamps_add() {
    rope_clamp_lug(clamp_lug_ang);                                   // left
    difference() { rope_guide_wedge(clamp_hole_ang, +1);   rope_clamp_slot_prism(clamp_hole_ang); }
    rope_clamp_lug(clampR_lug_ang);                                  // right
    difference() { rope_guide_wedge(clampR_hole_ang, -1, +1); rope_clamp_slot_prism(clampR_hole_ang); }  // wedge on the back lip
}
// ... and cuts
module rope_clamps_cut() {
    rope_clamp_slot(clamp_hole_ang, clamp_hole_z, clamp_slot_z1);    // left: square end at the front rim
    rope_clamp_groove(clamp_hole_ang, +1);
    rope_clamp_hole(clamp_hole_ang, clamp_hole_z);
    rope_clamp_slot(clampR_hole_ang, clampR_hole_z, clampR_slot_z0); // right: square end at the back rim
    rope_clamp_groove(clampR_hole_ang, -1, clampR_groove_z0, clampR_groove_z1);  // along the back lip
    rope_clamp_hole(clampR_hole_ang, clampR_hole_z);
}

function _boss_a_gap() = rim_gap_list[0][0] + boss_side * asin((rim_gap_list[0][1] / 2) / fin_r);
function _boss_da()    = 2 * asin((boss_chord / 2) / boss_r_in);           // 10.9°
module front_boss() {
    a_start = boss_side < 0 ? _boss_a_gap() - _boss_da() : _boss_a_gap();   // 72.1°
    rotate([0, 0, a_start])
        rotate_extrude(angle = _boss_da(), convexity = 2)
            translate([boss_r_in, recess_z])
                square([recess_r + 1.5 - boss_r_in, rim_zr - recess_z]);    // into the rim wall
}
module front_boss_hole() {
    off = boss_hole_off / boss_hole_r * 180 / PI;
    ah  = boss_side < 0 ? _boss_a_gap() - _boss_da() + off : _boss_a_gap() + _boss_da() - off;
    rotate([0, 0, ah])
        translate([boss_hole_r, 0, rim_zr - boss_hole_depth])
            cylinder(d = boss_hole_d, h = boss_hole_depth + 1, $fn = 32);
}

module rim_lug_top() {
    gap_half = asin((rim_gap_list[0][1] / 2) / fin_r);      // 6.95°
    da = 2 * asin((lug_width / 2) / lug_r_out);             // 11.62°
    a0 = rim_gap_list[0][0] + lug_side * gap_half;          // the gap's side: 96.95°
    rotate([0, 0, lug_side > 0 ? a0 : a0 - da])
        rotate_extrude(angle = da, convexity = 2)
            polygon(rounded_poly([[fin_r - 2,  fin_zl_top, 0],   // overlaps the rim
                                  [lug_r_out,  fin_zl_top, 1],
                                  [lug_r_out,  rim_zr,     1],
                                  [fin_r - 2,  rim_zr,     0]], fillet_segs));
}

// 9 mm deep cut over the lower part of the front rim, bounded by two
// straight (non-radial) edges; see cut2_* above
module rim_cut_lower() {
    ro = fin_r;  ri = recess_r;
    S_out = [-sqrt(ro*ro - cut2_start[0]*cut2_start[0]), -cut2_start[0]];  // left, Ø355
    S_in  = [-sqrt(ri*ri - cut2_start[1]*cut2_start[1]), -cut2_start[1]];  // left, Ø323
    E_in  = [ cut2_end[0], -sqrt(ri*ri - cut2_end[0]*cut2_end[0])];        // right, Ø323
    E_out = [ cut2_end[1], -sqrt(ro*ro - cut2_end[1]*cut2_end[1])];        // right, Ø355
    ext   = 0.4;                                  // extend the edges past the rim
    S_out2 = S_out + ext*(S_out - S_in);  S_in2 = S_in + ext*(S_in - S_out);
    E_out2 = E_out + ext*(E_out - E_in);  E_in2 = E_in + ext*(E_in - E_out);
    a1 = atan2(S_in2[1], S_in2[0]);               // ≈ -177° (y < 0, so negative)
    a2 = atan2(E_in2[1], E_in2[0]);               // ≈ -73°
    n  = 60;
    inner = [for (i = [0:n]) let(a = a1 + (a2 - a1)*i/n) (ri - 10)*[cos(a), sin(a)]];
    outer = [for (i = [0:n]) let(a = a2 + (a1 - a2)*i/n) (ro + 8)*[cos(a), sin(a)]];
    translate([0, 0, rim_zr - cut2_depth])
        linear_extrude(cut2_depth + 1, convexity = 4)
            polygon(concat([S_out2, S_in2], inner, [E_in2, E_out2], outer));
}

// -------------------------------------------- placeholders for later
// ------------------------------------------------ internal gear teeth
// Internal involute teeth pointing inwards from the ring bore (Ø205.2) to
// the tip circle Ø178.2. Profile built with the tooth centre on +Y; the
// foot reaches 1 mm outwards into the ring so the union is clean.
module int_tooth_2d() {
    rp = Dp4 / 2;                       // 93
    rb = rp * cos(alpha4);              // 87.4
    ra = Dg4 / 2;                       // 89.1  tip (inner)
    rf = Ds4 / 2;                       // 102.6 root (outer) = ring bore
    s2 = m4 * PI / 2 - 2 * x4 * m4 * tan(alpha4);   // tooth thickness at pitch 7.9
    e2 = PI * m4 - s2;                               // space width at pitch 10.95
    // involute half angle at radius rho (complement of an external tooth of
    // thickness e2 = the space width at pitch)
    function theta_inv(rho) = PI / z4 - e2 / (2 * rp) - inv(alpha4) + inv(acos(rb / rho));
    wa = ra * theta_inv(ra);                      // half width at the tip (2.6)
    s0 = theta_inv(ra) + tan(acos(rb / ra));      // involute slope d(w)/d(rho) at the tip (0.227)
    wf = (PI * m4 * rf / rp - int_space_root) / 2;   // half width at the bore (6.75)
    // flank: w(rho) = wa + s0*t + c*t^2, t = rho - ra; c > 0 -> concave tooth
    L  = rf - ra;
    c  = (wf - wa - s0 * L) / (L * L);
    if (c <= 0) echo(str("WARNING: int_space_root too wide for a concave flank, max ≈ ",
                          PI * m4 * rf / rp - 2 * (wa + s0 * L)));
    function w_fl(rho) = let(t = rho - ra) wa + s0 * t + c * t * t;
    function pt(rho, sgn) = let(th = w_fl(rho) / rho * 180 / PI)
        [sgn * rho * sin(th), rho * cos(th)];
    N = 20;
    right = [for (i = [0:N])    pt(ra + (rf - ra) * i / N, +1)];   // tip -> root
    left  = [for (i = [N:-1:0]) pt(ra + (rf - ra) * i / N, -1)];   // root -> tip
    thr   = wf / rf * 180 / PI;                   // half angle at the root [deg]
    dphi  = (rootfil4 + 0.5) / rf * 180 / PI;     // extra foot width for the fillets
    // flank polygon, extended 0.5 outwards past the root so it overlaps the foot
    ext_r = (rf + 0.5) * [sin(thr), cos(thr)];
    ext_l = (rf + 0.5) * [-sin(thr), cos(thr)];
    flank = concat(right, [ext_r, ext_l], left);
    // foot: annular sector r = rf+0.05 .. rf+1, angles ±(thr + dphi)
    nf = 6;
    foot = concat(
        [for (i = [0:nf]) let(a = -(thr + dphi) + 2 * (thr + dphi) * i / nf) (rf + 0.05) * [sin(a), cos(a)]],
        [for (i = [nf:-1:0]) let(a = -(thr + dphi) + 2 * (thr + dphi) * i / nf) (rf + 1.0)  * [sin(a), cos(a)]]);
    offset(r = -rootfil4) offset(r = rootfil4) union() {     // root fillets
        offset(r = tipround4) offset(delta = -tipround4)     // tip rounds
            polygon(flank);
        polygon(foot);
    }
}

// one internal tooth, centred at angle `ang` (deg), Z from the ring face
// into the web
module int_tooth(ang) {
    rotate([0, 0, ang - 90])
        translate([0, 0, int_z0])
            linear_extrude(height = int_z1 + 1 - int_z0, convexity = 4)
                int_tooth_2d();
}

module internal_gear_z4_teeth() {
    for (i = int_tooth_list) int_tooth(int_phase + i * 360 / z4);
}
module groove_lugs()            { /* 2 x M8 lugs in the groove — later */ }
module front_face_bosses()      { /* bosses with Ø4 hole at r155 — later */ }

module tarcza_linowa() {
    difference() {
        union() {
            tarcza_linowa_blank();
            bevel_gear_z6_teeth();
            internal_gear_z4_teeth();
            groove_lugs();
            front_face_bosses();
            rim_lug_top();
            rope_clamps_add();
            front_boss();
        }
        disc_window_cut();
        rim_gaps_cut();
        rim_cut_lower();
        rope_clamps_cut();
        front_boss_hole();
    }
}

// ------------------------------------------------------------- output
if (render_part) tarcza_linowa();

// Debug views:
// section_2d();                       // 2-D body section (r horizontal, z vertical)
// bevel_tooth_2d();                   // tooth profile at the large end
// bevel_tooth();                      // one tooth in place (centred on +X)
// int_tooth_2d();                     // internal tooth profile (centre on +Y)
