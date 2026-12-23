// =====================================================================
// Signalhebel - Seilscheibe (Tarcza linkowa) 2200011   --  1:1, mm
// ---------------------------------------------------------------------
// RECONSTRUCTION. The part drawing (sheet 220211) is missing from the
// album. Sources used instead:
//   [B] Book figure "Bild 36. Seilscheibe des Signalhebels" (photo)
//   [P] Polish assembly drawing 2201 "Dzwignia sygnalowa" (p. 79)
//   [W] Rope disc of the point lever, 2260071 (sheet 226221) - only
//       for details neither [B] nor [P] shows
// Dimensions marked "dim" are printed in [B]/[P]; everything else is
// scaled from the figures.  Since 2026-12-18 all scaled values are checked
// against an undistorted 300 dpi scan of [B] (scale 2.155 px/mm from the
// dimensions 318 and 335; accuracy about +-1 mm).
// The cam track itself is constructed, not traced: see "cam track".
//
// Orientation: seen from +Z you look at the FRONT = rope-groove side
// with the cam walls, exactly as the front view of Bild 36
// (X to the right, Y up).  Z = 0 is the back face of the rim
// (tooth side, towards the lever).
// =====================================================================

$fn = 180;
part = "all";   // "all" | "section" (cut A-B) | "track" (2D, for checking)

// ---------------- main dimensions ------------------------------------
d_flange   = 335;             // dim [B] 335 h11  rope flange diameter
d_groove   = 318;             // dim [B][P] 318 h11  rope seat diameter
w_rim      = 43;              // dim [B] rim width
w_groove   = 20;              // dim [B] rope groove width, at the bottom (measured on the original)
s_groove   = 0.8;             // each groove wall leans outward by this much up to the flange tip;
                              // leaves the wall next to the teeth 3.2 thick at its tip (measured: 3 ... 3.5)
t_flange1  = 4;               // front flange thickness (scaled)
t_flange2  = 4.5;             // middle flange thickness (scaled)
r_rim_in   = 150;             // inner radius of the rim under the groove
t_web      = 7;               // web thickness (scaled)
z_web      = 14;              // back face of the web

// back ring that carries the teeth
h_ring     = 15;              // axial length of the back ring: 5.5 + 9.5 (measured on the original)
r_ring_in  = 135;
r_ring_out = 153;             // tooth root radius
r_ring_end = 150;             // reduced radius at the very back
h_ring_end = 5.5;             // width of the smaller-diameter step at the back (measured)

// teeth (Z), stops e1/e2 and closed band, all in the same plane
z_tooth    = h_ring_end;      // the toothed rim starts at that step
w_tooth    = h_ring - z_tooth;   // 9.5 (measured): toothed rim and teeth, up to the groove wall
r_wall2    = d_groove / 2 + 6.5;   // 165.5: groove wall next to the teeth, 6.5 above the groove bottom (measured)
r_stop     = r_wall2 + 1.5;   // 167: base of the teeth = lower level of the toothed rim (e1 / e2 as well), measured
r_tip      = r_wall2 + 7.4;   // 172.9: tooth tips 7.4 above the groove wall next to them (measured)
pitch_mm   = 39;              // dim [B] 14 tooth + 25 gap
a_tooth1   = 61.7;             // centre of the first (top) tooth, degrees
n_teeth    = 10;              // regular 14 mm teeth; the last one is "Z"

// hub
// hub: same as on the rope disc 2260071 ([W]: D82, 53 long, bore D56 G7,
// edges rounded R2); [B] scales to D82 / 52.5 / D56.  Only its position
// differs: here it stands 8 mm proud of the rope-side rim face.
d_bore     = 56;              // 56 G7 as [W]
d_hub      = 82;
l_hub      = 53;
z_hub1     = 51;              // hub end, front (8 mm proud of the rim, scaled from [B])
z_hub0     = z_hub1 - l_hub;  // -2: hub end, back
r_hub_edge = 2;               // edge rounding at both hub ends, as [W]

// nose on the hub with the lubrication hole, built like on 2260071:
// a wedge from the hub end (hub radius) up to the web, 20 wide
a_nose     = 90;              // position: on the vertical centre line ([W]: 71)
w_nose     = 20;              // width, as [W]
r_nose_web = 50;              // height at the web, from the axis ([W]: 53)
d_oil      = 8;               // M8x1 as [W], plain bore, 12 deep
l_oil      = 12;
d_oil_core = 6.75;            // core hole down into the hub bore, as [W]
a_oil      = 70;              // inclination to the axis ([W]: 60), scaled from section A-B
s_oil      = 17.5;            // it meets the hub bore 17.5 from the front hub end ([W]: 24)
// oil groove in the hub bore: closed ring groove in an inclined plane, as [W]
w_groove_oil = 4;             // width, as [W]
t_groove_oil = 1.5;           // depth, as [W]
s_groove_far = 28;            // distance from the front hub end opposite the nose ([W]: 29)
s_groove_side = 11;           // swing to the sides, +-11 about the middle, as [W]

// cam walls on the front of the web
z_wall0    = z_web + t_web;   // 21
z_wall1    = w_rim - 1.5;     // walls end 1.5 mm below the front face

// ---------------- helpers --------------------------------------------
function arc(r, a0, a1, n = 48) =
    [for (i = [0:n]) let (a = a0 + (a1 - a0) * i / n) [r * cos(a), r * sin(a)]];
function mm2deg(s, r) = s / r * 180 / PI;

module ring2d(ro, ri) { difference() { circle(r = ro); circle(r = ri); } }
module sector(r, a0, a1) {
    polygon(concat([[0, 0]], arc(r, a0, a1, 60)));
}

// ---------------- body of revolution ---------------------------------
module rim_profile() {
    rg = d_groove / 2;  rf = d_flange / 2;
    zg0 = w_rim - t_flange1 - w_groove;      // 19  groove, back end
    zg1 = w_rim - t_flange1;                 // 39  groove, front end
    polygon(concat([
        // back ring
        [r_ring_in, 0], [r_ring_end, 0], [r_ring_end, h_ring_end],
        [r_ring_out, h_ring_end], [r_ring_out, h_ring],
        // middle flange: its back face is plane, the toothed ring lies against it
        [r_wall2, h_ring], [r_wall2, zg0 - s_groove * (r_wall2 - rg) / (rf - rg)],
        // rope seat: w_groove wide at the bottom, sharp corners, walls slightly slanted
        [rg, zg0], [rg, zg1],
        // front flange
        [rf, zg1 + s_groove], [rf, w_rim - 0.8], [rf - 2.5, w_rim],
        [r_rim_in, w_rim], [r_rim_in, z_wall0],
        // web, front face ... back face
        [d_hub / 2 + 3, z_wall0], [d_hub / 2, z_wall0 + 3]],
        // hub, front end: outer edge rounded
        [for (a = [0:10:90]) [d_hub / 2 - r_hub_edge + r_hub_edge * cos(a),
                              z_hub1 - r_hub_edge + r_hub_edge * sin(a)]],
        [[d_bore / 2, z_hub1], [d_bore / 2, z_hub0]],
        // hub, back end: outer edge rounded
        [for (a = [270:10:360]) [d_hub / 2 - r_hub_edge + r_hub_edge * cos(a),
                                 z_hub0 + r_hub_edge + r_hub_edge * sin(a)]],
        [[d_hub / 2, z_web - 3], [d_hub / 2 + 3, z_web],
        [r_ring_in - 3, z_web], [r_ring_in, z_web - 3]]
    ));
}
module body() { rotate_extrude() rim_profile(); }

// ---------------- cam track and walls ---------------------------------
// The track for the guide roller is built from its CENTRE LINE, which
// consists only of tangent circular arcs and straight lines.  The track
// is that line widened by w_track/2 on both sides, so its width is
// exactly w_track (31 mm, dim [B]) everywhere.  The walls follow the
// track edges with the cross-section "wall_profile".
//
// Course of the centre line (front view):
//   a   end pocket on the outer circle
//   1   outer circle R_o, concentric, from a over the top and down the left
//   2   bend R_b1 (left turn)                        -> "b"
//   3   straight, parallel to the X axis
//   4   bend R_b3 (right turn)
//   5   inner circle R_i, concentric, below the hub  -> "c"
//   6   bend R_b2 (left turn)                        -> "d"
//   7   straight up to the end pocket                -> "e"
w_track = 31;                 // dim [B] track width = roller + play
t_wall_base = 10;             // wall thickness at the web (scaled from section A-B)
t_wall_top  = 8;              // wall thickness at the top
R_o     = r_rim_in - w_track / 2;   // 133.5  outer circle (rim = outer edge)
R_i     = 84.3;               // inner circle, track edges R68.8 / R99.8
a_A     = 17;                 // angle of end pocket "a"
y_str   = -69;                // height of the straight (3)
R_b1    = 26;                 // bend radii of the centre line
R_b3    = 30;
R_b2    = 30;
p_E     = [45, 43.5];         // centre of end pocket "e"
a_leg   = 119.3;              // direction of the straight (7) towards "e"

// --- derived points (tangency conditions) ---
c1  = [-sqrt(pow(R_o - R_b1, 2) - pow(R_b1 + y_str, 2)), y_str + R_b1];
a1  = atan2(c1[1], c1[0]) + 360;                     // end of the outer circle
c3  = [-sqrt(pow(R_i + R_b3, 2) - pow(R_b3 - y_str, 2)), y_str - R_b3];
a3  = atan2(-c3[1], -c3[0]);                         // direction c3 -> axis
u7  = [cos(a_leg), sin(a_leg)];                      // direction of (7)
n7  = [-sin(a_leg), cos(a_leg)];                     // its left normal
d7  = -(p_E[0] * n7[0] + p_E[1] * n7[1]);            // distance axis - line (7)
f7  = [-d7 * n7[0], -d7 * n7[1]];                    // foot of the axis on (7)
s7  = -sqrt(pow(R_i - R_b2, 2) - pow(R_b2 - d7, 2));
p_T = f7 + s7 * u7;                                  // start of the straight (7)
c2  = p_T + R_b2 * n7;
a2  = atan2(c2[1], c2[0]) + 360;                     // end of the inner circle

module ringseg0(c, ri, ro, a0, a1) {                 // ring segment around c
    n = max(6, ceil(abs(a1 - a0)));
    translate(c) polygon(concat(arc(ro, a0, a1, n), arc(ri, a1, a0, n)));
}
module band(c, r, a0, a1) {                          // track piece on an arc
    ringseg0(c, r - w_track / 2, r + w_track / 2, a0, a1);
}
module track_2d() {
    e = 0.02;                                        // tiny overlap of the pieces
    pA = [R_o * cos(a_A), R_o * sin(a_A)];
    translate(pA) circle(d = w_track);                                // a
    band([0, 0], R_o, a_A, a1 + e);                                   // 1
    band(c1, R_b1, a1, 270 + e);                                      // 2
    translate([c1[0] - e, y_str - w_track / 2])
        square([c3[0] - c1[0] + 2 * e, w_track]);                     // 3
    band(c3, R_b3, a3 - e, 90 + e);                                   // 4
    band([0, 0], R_i, a3 + 180 - e, a2 + e);                          // 5
    band(c2, R_b2, a2 - 360 - e, a_leg - 90 + e);                     // 6
    hull() { translate(p_T) circle(d = w_track);                      // 7 + e
             translate(p_E) circle(d = w_track); }
}
// Wall cross-section: the side facing the track is perpendicular to the
// web, the side facing away from it is slanted - thick at the web, thin
// at the top ([B]: double line in the front view, wall cut in section A-B).
module wall_profile(side) {          // side = +1: wall outside the arc, -1: inside
    h = z_wall1 - z_wall0;
    o = 0.3;                         // overlap into the track, cut off again below
    polygon([[-side * o, 0], [side * t_wall_base, 0],
             [side * t_wall_top, h], [-side * o, h]]);
}
module wall_arc(c, r, a0, a1, outer = true, inner = true) {   // walls along an arc
    e = 0.05;
    translate(c) rotate(a0 - e) rotate_extrude(angle = a1 - a0 + 2 * e, $fn = 360) {
        if (outer) translate([r + w_track / 2, 0]) wall_profile(1);
        if (inner) translate([r - w_track / 2, 0]) wall_profile(-1);
    }
}
module wall_line(p0, p1) {                                    // walls along a straight
    d = p1 - p0;  l = norm(d);  e = 0.05;
    translate(p0) rotate(atan2(d[1], d[0])) translate([-e, 0, 0])
        rotate([90, 0, 90]) linear_extrude(l + 2 * e) {
            translate([ w_track / 2, 0]) wall_profile(1);
            translate([-w_track / 2, 0]) wall_profile(-1);
        }
}
// End of the outer wall at "a" with the rope hook for slot D1 - ONE piece:
// behind the end pocket "a" the back of the wall runs on straight towards
// the rim, turns down along the rim around a rounded bay and ends in a
// small hook.  The outer rounding of the hook touches the rope seat from
// inside, so the rope runs from the groove through slot D1 onto the hook
// without an edge (same construction as the hooks of 2260071).  The face
// towards the bay is slanted like the back of the walls (double line in [B]);
// the slant runs out to nothing at the hook tip.
a_hook    = -0.6;             // where the hook rounding touches the rope seat (angle)
r_hook_o  = 18;               // outer rounding of the hook (scaled from [B])
r_hook_i  = 12.5;             // rounding of the bay behind "a" (scaled)
p_bay     = [137, -1];        // centre of the lower bay rounding = inner edge of the hook
h_bay     = 9.5;              // that rounding is flattened: half-axes r_hook_i x h_bay (scaled)
l_bay     = 6;                // the upper rounding lies this much higher
a_tip     = 272;              // the hook ends here (angle about p_bay)
p_hook_o  = (d_groove / 2 - r_hook_o) * [cos(a_hook), sin(a_hook)];
module hook_end() {
    pA = [R_o * cos(a_A), R_o * sin(a_A)];
    h  = z_wall1 - z_wall0;
    dt = t_wall_base - t_wall_top;
    yb = pA[1] - w_track / 2;                    // lowest point of pocket "a"
    p_bay_u = p_bay + [0.5, l_bay];              // centre of the upper bay rounding
    difference() {
        union() {
            // straight continuation of the wall behind "a" (slanted back, as wall_profile)
            translate([pA[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(r_rim_in + 2 - pA[0])
                polygon([[yb - t_wall_base, 0], [yb + 6, 0], [yb + 6, h], [yb - t_wall_top, h]]);
            linear_extrude(h) {
                // filling between that wall, the bay and the rim
                translate([p_bay_u[0], p_bay[1]]) square([r_rim_in + 2 - p_bay_u[0], yb + 6 - p_bay[1]]);
                // hook: crescent between the outer rounding and the bay, with a rounded tip
                intersection() {
                    translate(p_hook_o) circle(r = r_hook_o);
                    translate(p_bay) polygon(concat([[0, 0]], arc(60, a_tip - 360, 60, 40)));
                }
                re = 1 / sqrt(pow(cos(a_tip) / r_hook_i, 2) + pow(sin(a_tip) / h_bay, 2));  // bay edge at the tip
                wt = r_hook_o + (p_hook_o - p_bay) * [cos(a_tip), sin(a_tip)] - re;         // width at the tip
                translate(p_bay + (re + wt / 2) * [cos(a_tip), sin(a_tip)]) circle(d = wt, $fn = 48);
            }
        }
        // The bay, narrower at the web than at the top (= slanted face).  Along the hook
        // the slant fades out: the lower rounding at the web touches the
        // one at the top at the hook tip, so the slant is full behind "a", about 2.4 at the
        // rim and zero at the tip - no step at the end of the hook.
        hull() {
            translate([p_bay_u[0], p_bay_u[1], -0.01])
                cylinder(r1 = r_hook_i - dt, r2 = r_hook_i, h = h + 0.02);
            translate([p_bay[0], p_bay[1], h]) scale([1, h_bay / r_hook_i, 1])
                cylinder(r = r_hook_i, h = 0.01);
            translate(concat(p_bay + (dt / 2) * [cos(a_tip), sin(a_tip)], [-0.01]))
                scale([1, (h_bay - dt / 2) / (r_hook_i - dt / 2), 1])
                    cylinder(r = r_hook_i - dt / 2, h = 0.01);
        }
    }
}
// ---- how the track walls join the hub ---------------------------------
// Both joints are built the same way: a filling block between wall and hub,
// out of which a rounded groove (hollow fillet) is cut.  The groove follows
// the slanted back of the wall from the web to the top, so there is no step.
r_fil_e   = 6;                // fillet where the wall round "e" runs into the hub (scaled)
y_shelf   = 42.5;             // the fillet ends on a short shelf at this height, beside the nose
r_fil_d   = 4;                // fillet where the wall coming from "d" runs into the hub
// fillet centre at "e" for a wall thickness t: touches the shelf and the wall round "e"
function c_fil_e(t) = let (rr = w_track / 2 + t + r_fil_e, dy = y_shelf + r_fil_e - p_E[1])
    [p_E[0] - sqrt(rr * rr - dy * dy), y_shelf + r_fil_e];
// fillet centre at "d" for a wall thickness t: touches the hub and the back of the wall of (7)
function c_fil_d(t) = let (q = p_E + (w_track / 2 + t + r_fil_d) * n7, b = q * u7,
                           R = d_hub / 2 + r_fil_d)
    q + (-b - sqrt(b * b - q * q + R * R)) * u7;
module slab(z) { translate([0, 0, z]) linear_extrude(0.01) children(); }
module joint_e() {
    h = z_wall1 - z_wall0;  ct = c_fil_e(t_wall_top);  cb = c_fil_e(t_wall_base);
    difference() {
        union() {
            // shelf beside the nose, down into the hub
            linear_extrude(h) translate([5, 30]) square([p_E[0] - w_track / 2 + 1 - 5, y_shelf - 30]);
            // block between the shelf and the wall round "e"
            hull() {
                slab(0)        translate([cb[0], y_shelf - 0.01]) square([p_E[0] - w_track / 2 + 1 - cb[0], r_fil_e]);
                slab(h - 0.01) translate([ct[0], y_shelf - 0.01]) square([p_E[0] - w_track / 2 + 1 - ct[0], r_fil_e]);
            }
        }
        hull() { slab(-0.02) translate(cb) circle(r = r_fil_e, $fn = 96);
                 slab(h + 0.01) translate(ct) circle(r = r_fil_e, $fn = 96); }
    }
}
module joint_d() {
    h = z_wall1 - z_wall0;  rh = d_hub / 2;
    module block(t) {             // between the hub and the wall of (7), above the fillet
        c = c_fil_d(t);
        polygon([c * ((rh - 5) / norm(c)), c, c - (r_fil_d + 2) * n7,
                 p_E + (w_track / 2 + t - 2) * n7 - 22 * u7, [33, 13]]);
    }
    difference() {
        hull() { slab(0) block(t_wall_base);  slab(h - 0.01) block(t_wall_top); }
        hull() { slab(-0.02) translate(c_fil_d(t_wall_base)) circle(r = r_fil_d, $fn = 96);
                 slab(h + 0.01) translate(c_fil_d(t_wall_top)) circle(r = r_fil_d, $fn = 96); }
    }
}

// ---- thick end of the lower wall at "b", next to rope slot D2 -----------
// From the right the wall has its normal thickness; towards "b" its back
// drops in a soft S by t_b_extra and then runs on concentric with bend (2),
// through the rim out to the rope seat.  That curved face is one side of
// rope slot D2 (hidden lines in [B]).  The corner between it and the rim
// is rounded.  All faces keep the slant of the walls.
t_b_extra = 7;                // additional thickness of the wall end (scaled from the scan of [B])
x_b_s0    = -80;              // the S starts here ...
x_b_s1    = -98;              // ... and ends here
r_fil_b   = 5.5;              // rounding of the corner between wall end and rim (scaled)
a_b_out   = 200;              // the curved face is built from this angle about c1 (far enough to reach the rope seat)
function t_b(z01) = t_wall_base + (t_wall_top - t_wall_base) * z01 + t_b_extra;   // thickness at relative height
// fillet centre: touches the curved back of the wall end (about c1) and the inside of the rim
function c_fil_b(t) = let (ra = R_b1 + w_track / 2 + t + r_fil_b, rb = r_rim_in - r_fil_b,
                           d = norm(c1), x = (d * d + rb * rb - ra * ra) / (2 * d),
                           y = sqrt(rb * rb - x * x), e = c1 / d)
    x * e + y * [-e[1], e[0]];                // the intersection on the right-hand side
module land_b(r_clip = r_rim_in + 1, fillet = true) {
    h  = z_wall1 - z_wall0;
    ye = y_str - w_track / 2;                 // track edge of the straight (3)
    module prof(te) {                         // wall cross-section with te extra thickness, in (y, z)
        polygon([[ye + 0.3, 0], [ye - t_wall_base - te, 0], [ye - t_wall_top - te, h], [ye + 0.3, h]]);
    }
    module slice(x, te) { translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.01) prof(te); }
    n = 12;
    difference() {
        intersection() {
            union() {
                // soft S from the normal to the thick wall
                for (i = [0:n - 1]) hull() for (j = [i, i + 1]) {
                    u = j / n;
                    slice(x_b_s0 + (x_b_s1 - x_b_s0) * u, t_b_extra * (3 * u * u - 2 * u * u * u));
                }
                // straight thick piece up to the start of bend (2)
                hull() { slice(x_b_s1, t_b_extra); slice(c1[0] - 0.01, t_b_extra); }
                // curved thick piece, concentric with bend (2), out to the rope seat
                translate(c1) rotate(a_b_out) rotate_extrude(angle = 270 - a_b_out + 0.05, $fn = 360)
                    translate([R_b1 + w_track / 2, 0])
                        polygon([[-0.3, 0], [t_b(0), 0], [t_b(1), h], [-0.3, h]]);
                // rounded corner between the wall end and the rim
                if (fillet) difference() {
                    hull() for (k = [0, 1]) {
                        t = t_b(k);  c = c_fil_b(t);  rr = R_b1 + w_track / 2 + t - 2;
                        translate([0, 0, k * (h - 0.01)]) linear_extrude(0.01)
                            polygon([c, c * ((r_rim_in + 5) / norm(c)),
                                     c1 + rr * [cos(245), sin(245)],
                                     c1 + rr * (c - c1) / norm(c - c1)]);
                    }
                    hull() for (k = [0, 1]) translate(concat(c_fil_b(t_b(k)), [k * (h + 0.03) - 0.02]))
                        cylinder(r = r_fil_b, h = 0.01, $fn = 96);
                }
            }
            translate([0, 0, -1]) cylinder(r = r_clip, h = h + 2, $fn = 360);
        }
        translate([0, 0, -1]) linear_extrude(h + 3) track_2d();
    }
}

// ---- two supporting ribs between the track walls ----------------------
// Not in [B]; taken from the Polish drawings 2201 (front view, rib 2 hidden
// behind the stand, dashed) and 220021 (rib 1 visible).  Like the walls they
// are slanted on both sides (w_rib_base at the web, w_rib_top at the top),
// as high as the walls, with small fillets where they run into the walls.
//   rib 1: from the wall of the straight (7) near "e" to the inner wall of
//          the outer circle (1)
//   rib 2: from the hub to the wall of bend (4), lower left of the hub
w_rib_base = 10;              // scaled: 9.3 ... 10.8
w_rib_top  = 8;
r_fil_rib  = 3;               // fillets at both ends (scaled, about R2 ... R3)
p_rib1 = [87.5, 45];  a_rib1 = 24;    // a point on the centre line, and its direction
p_rib2 = [-29.5, -31]; a_rib2 = 238;  // (direction: from the hub towards the wall)
function t_wk(k) = t_wall_base + (t_wall_top - t_wall_base) * k;      // wall thickness, k = 0 web .. 1 top
function w_rk(k) = (w_rib_base + (w_rib_top - w_rib_base) * k) / 2;   // half rib width
// first hit of the line q + t*u (t*e > 0) with the circle (c, r); e = +1 / -1 = direction of travel
function hit_circ(q, u, c, r, e) =
    let (v = q - c, b = v * u, dsc = b * b - (v * v - r * r),
         t1 = -b - sqrt(dsc), t2 = -b + sqrt(dsc))
    (t1 * e > 0 && t2 * e > 0) ? (abs(t1) < abs(t2) ? t1 : t2) : (t1 * e > 0 ? t1 : t2);
// hit of the line q + t*u with the line (p - p0) * n = dist
function hit_line(q, u, p0, n, dist) = (dist - (q - p0) * n) / (u * n);
// one fillet: fc = centre of the fillet circle per level k, f2 = its foot on the wall, s*nr = towards the rib
module rib_fillet(fc0, fc1, foot0, foot1, nr0, nr1) {
    h = z_wall1 - z_wall0;
    module tri(c, f2, nr) {
        f1 = c + r_fil_rib * nr;
        polygon([c, f1, c + 1.6 * ((f1 - c) + (f2 - c)), f2]);
    }
    difference() {
        hull() { linear_extrude(0.01) tri(fc0, foot0, nr0);
                 translate([0, 0, h - 0.01]) linear_extrude(0.01) tri(fc1, foot1, nr1); }
        hull() { translate(concat(fc0, [-0.02])) cylinder(r = r_fil_rib, h = 0.01, $fn = 64);
                 translate(concat(fc1, [h + 0.01])) cylinder(r = r_fil_rib, h = 0.01, $fn = 64); }
    }
}
// the rib body between two points on its centre line (both lie inside solid material or in the track)
module rib_body(p, ang, t0, t1) {
    h = z_wall1 - z_wall0;
    u = [cos(ang), sin(ang)];
    translate(p + t0 * u) rotate(ang) rotate([90, 0, 90]) linear_extrude(t1 - t0)
        polygon([[-w_rib_base / 2, 0], [w_rib_base / 2, 0], [w_rib_top / 2, h], [-w_rib_top / 2, h]]);
}
u_r1 = [cos(a_rib1), sin(a_rib1)];  n_r1 = [-u_r1[1], u_r1[0]];
u_r2 = [cos(a_rib2), sin(a_rib2)];  n_r2 = [-u_r2[1], u_r2[0]];
// centres of the fillet circles; s = -1 / +1 = side of the rib, k = 0 web .. 1 top
function q_r1(s, k) = p_rib1 + s * (w_rk(k) + r_fil_rib) * n_r1;
function q_r2(s, k) = p_rib2 + s * (w_rk(k) + r_fil_rib) * n_r2;
// rib 1 at the wall of the straight (7): its back is the line (p - p_E) * n7 = -(w_track/2 + t)
function c_r1a(s, k) = q_r1(s, k)
    + hit_line(q_r1(s, k), u_r1, p_E, n7, -(w_track / 2 + t_wk(k) + r_fil_rib)) * u_r1;
// rib 1 at the inner wall of the outer circle: its back is the circle R_o - w_track/2 - t
function c_r1b(s, k) = q_r1(s, k)
    + hit_circ(q_r1(s, k), u_r1, [0, 0], R_o - w_track / 2 - t_wk(k) - r_fil_rib, 1) * u_r1;
// rib 2 at the hub (cylinder, not slanted); started 30 mm back so that the hub lies ahead
function c_r2a(s, k) = q_r2(s, k) - 30 * u_r2
    + hit_circ(q_r2(s, k) - 30 * u_r2, u_r2, [0, 0], d_hub / 2 + r_fil_rib, 1) * u_r2;
// rib 2 at the wall of bend (4): its back is the circle R_b3 + w_track/2 + t about c3
function c_r2b(s, k) = q_r2(s, k)
    + hit_circ(q_r2(s, k), u_r2, c3, R_b3 + w_track / 2 + t_wk(k) + r_fil_rib, 1) * u_r2;
function unit(v) = v / norm(v);
module ribs() {
    rib_body(p_rib1, a_rib1, -28, 29.5);
    rib_body(p_rib2, a_rib2, -10, 32);
    for (s = [-1, 1]) {
        rib_fillet(c_r1a(s, 0), c_r1a(s, 1), c_r1a(s, 0) + r_fil_rib * n7, c_r1a(s, 1) + r_fil_rib * n7,
                   -s * n_r1, -s * n_r1);
        rib_fillet(c_r1b(s, 0), c_r1b(s, 1), c_r1b(s, 0) + r_fil_rib * unit(c_r1b(s, 0)),
                   c_r1b(s, 1) + r_fil_rib * unit(c_r1b(s, 1)), -s * n_r1, -s * n_r1);
        rib_fillet(c_r2a(s, 0), c_r2a(s, 1), c_r2a(s, 0) - r_fil_rib * unit(c_r2a(s, 0)),
                   c_r2a(s, 1) - r_fil_rib * unit(c_r2a(s, 1)), -s * n_r2, -s * n_r2);
        rib_fillet(c_r2b(s, 0), c_r2b(s, 1), c_r2b(s, 0) - r_fil_rib * unit(c_r2b(s, 0) - c3),
                   c_r2b(s, 1) - r_fil_rib * unit(c_r2b(s, 1) - c3), -s * n_r2, -s * n_r2);
    }
}

module walls() {
    pA = [R_o * cos(a_A), R_o * sin(a_A)];
    h  = z_wall1 - z_wall0;
    translate([0, 0, z_wall0 - 0.01]) difference() {
        intersection() {
            union() {
                wall_arc(pA, 0, a_A - 180, a_A, inner = false);       // round end "a"
                wall_arc([0, 0], R_o, a_A, a1, outer = false);         // 1 (outside = rim)
                wall_arc(c1, R_b1, a1, 270);                           // 2
                wall_line([c1[0], y_str], [c3[0], y_str]);             // 3
                // 4 is a right turn: seen from its centre the sides swap, which
                // makes no difference because both sides get a wall
                wall_arc(c3, R_b3, a3, 90);                            // 4
                wall_arc([0, 0], R_i, a3 + 180, a2);                   // 5
                wall_arc(c2, R_b2, a2 - 360, a_leg - 90);              // 6
                wall_line(p_T, p_E);                                   // 7
                wall_arc(p_E, 0, a_leg - 90, a_leg + 170, inner = false); // round end "e", on to the hub
                joint_e();                                             // ... and into the hub
                joint_d();                                             // wall from "d" into the hub
                land_b();                                              // thick wall end at "b"
                hook_end();                                            // wall end at "a" with the hook
                ribs();                                                // two supporting ribs
            }
            linear_extrude(h + 1) ring2d(r_rim_in + 1, d_bore / 2 + 5);
        }
        translate([0, 0, -1]) linear_extrude(h + 3) track_2d();
    }
}

// ---------------- other features on the front ------------------------
p_m10  = [82, -100];          // "5": boss with M10 thread
h_m10  = 10;                  // its height above the web: ASSUMED for now, not yet measured on the original
// (the rounded rectangle drawn next to "5" in [B] is not modelled: no other view
// or drawing shows it as part of the casting)
// "6", "7": tapped holes M6 for the stop A'' - one on each side of the
// outer track wall, right next to it (re-measured from [B])
d_h67  = 5;                   // core hole M6
// Positions from the stop piece itself (Bild 37, file Signalhebel_Anschlagstueck_2200011_Anschlagstueck):
// its holes are 20 apart, and it is placed so that the top edge of its block lies against the
// inside of the rim (0.3 clearance) with hole 6 at the angle read from the scan of [B].
// The scan draws the holes at R126.5 / R105.8, i.e. 1.5 ... 2.6 further out.
r_h6   = 123.92;              // 4.9 mm outside the wall face (in the track floor)
a_h6   = 119.1;
r_h7   = 104.27;              // 4.7 mm inside the foot of the wall
a_h7   = 117.24;
p_h6   = [r_h6 * cos(a_h6), r_h6 * sin(a_h6)];
p_h7   = [r_h7 * cos(a_h7), r_h7 * sin(a_h7)];

module front_bosses() {
    // M10 boss
    translate([p_m10[0], p_m10[1], z_wall0 - 0.01]) cylinder(d = 20, h = h_m10);
    nose();
}

// nose on the hub: wedge from the front hub end (hub radius) to the web
module nose() {
    rn = d_hub / 2;
    rotate([0, 0, a_nose]) rotate([90, 0, 0]) linear_extrude(w_nose, center = true)
        polygon([[rn - 6, z_hub1], [rn, z_hub1], [r_nose_web, z_wall0],
                 [r_nose_web, z_wall0 - 0.5], [rn - 6, z_wall0 - 0.5]]);   // reaches under the rounded hub edge
}
// lubrication hole: from the nose obliquely into the hub bore
module oil_hole() {
    rn = d_hub / 2;  rb = d_bore / 2;
    zb = z_hub1 - s_oil;                                  // where the axis meets the bore
    st = (r_nose_web - rn) / (z_hub1 - z_wall0);          // slope of the nose surface
    lf = (rn + s_oil * st - rb) / (sin(a_oil) + cos(a_oil) * st);   // bore -> nose surface
    rotate([0, 0, a_nose]) translate([rb, 0, zb]) rotate([0, a_oil, 0]) {
        translate([0, 0, -8]) cylinder(d = d_oil_core, h = 50, $fn = 48);
        translate([0, 0, lf - l_oil]) cylinder(d = d_oil, h = 30, $fn = 48);
    }
}
// oil groove in the hub bore
module oil_groove() {
    rb = d_bore / 2;
    zm = z_hub1 - (s_oil + s_groove_far) / 2;             // middle of the groove
    c  = (s_groove_far - s_oil) / 2;                      // share towards the nose
    kx = c / rb;  ky = -s_groove_side / rb;               // slopes of the groove plane
    h  = w_groove_oil / cos(atan(norm([kx, ky])));        // axial width
    rotate([0, 0, a_nose])
        multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [kx, ky, 1, zm], [0, 0, 0, 1]])
            cylinder(r = rb + t_groove_oil, h = h, center = true, $fn = 96);
}

// ---------------- back: teeth, stops, lug K ---------------------------
module ringseg(ri, ro, a0, a1) {     // ring segment as one polygon
    n = max(4, ceil(abs(a1 - a0) / 1.5));
    polygon(concat(arc(ro, a0, a1, n), arc(ri, a1, a0, n)));
}
module tooth(a, w) {                 // straight-sided tooth, w mm wide
    rotate(a) translate([r_ring_out - 3, -w / 2]) square([r_tip - r_ring_out + 3, w]);
}
module tooth_plane() {
    // dim [B], along the tip circle: ... 25 | Z 14 | 12 | Z1: ramp 11 + full 10 | 25 | e2
    dp  = mm2deg(pitch_mm, r_tip);
    aZe = a_tooth1 - (n_teeth - 1) * dp - mm2deg(7, r_tip);   // lower flank of the last regular tooth (Z)
    aR0 = aZe - mm2deg(12, r_tip);                             // Z1: the ramp starts after a 12 mm gap ...
    aR1 = aR0 - mm2deg(11, r_tip);                             // ... is 11 mm long ...
    aZ1 = aR1 - mm2deg(10, r_tip);                             // ... then 10 mm at full height
    aE2 = aZ1 - mm2deg(25, r_tip);                             // e2 starts 25 mm after Z1
    ri  = r_ring_out - 3;
    translate([0, 0, z_tooth]) linear_extrude(w_tooth) union() {
        for (k = [0:n_teeth - 1]) tooth(a_tooth1 - k * dp, 14);  // regular teeth
        // Z1: rises from the flange radius to the full height, then stays there
        polygon(concat([for (a = [aR0, aZ1]) ri * [cos(a), sin(a)]],
                       arc(r_tip, aZ1, aR1, 8),
                       [r_stop * [cos(aR0), sin(aR0)]]));
        // The ring has only two heights: r_stop and r_tip.  It is r_stop high all the
        // way from the band over e2, the teeth and e1 back to the band, so the gaps
        // between the teeth are as high as the stops e1 / e2; the teeth stand on it.
        ringseg(ri, r_stop, -100, 107);          // lower rim; its ends are shaped by rim_gaps()
        ringseg(ri, r_tip, 100, 268);            // closed band on the left half; its ends are shaped by rim_gaps()
    }
}
// ---- gaps at both ends of the closed band ------------------------------
// At the top and at the bottom the band does not step down to the lower
// rim.  Each gap is a scallop with two hollow curves (scan of [B], partly
// hidden lines): one runs from the outer edge of the band down to the
// ground, the other from the ground up to the lower rim, where it forms
// the stop e1 / e2.  Ground = level of the small step at the back
// (r_ring_end); both gaps go down to it.  The gaps are as wide as the
// toothed rim.
r_gap    = 50;                // curve band -> ground, top and bottom (fitted to the scan: 48 ... 54)
a_gap_t  = 93.66;             // top: it touches the ground at this angle (fitted)
a_gap_b  = 274.72;            // bottom: it would touch the ground here (fitted)
r_gap2_t = 52;                // top: curve ground -> lower rim (fitted), ...
a_gap2_t = 96.31;             // ... touching the ground here; the two curves cross just above the ground
r_gap2_b = 24.4;              // bottom: curve ground -> lower rim (fitted), ...
a_gap2_b = 274.65;            // ... touching the ground here
h_floor_b = 0;                // bottom: the gap goes down to the ground as well (as deep as the inner ring)
r_nose   = 1.5;               // the outer corner of the band is rounded at the bottom (scan)
function c_gap(a) = (r_ring_end + r_gap) * [cos(a), sin(a)];
// angle between the touching point and the point where the curve reaches radius r
function da_gap(r) = let (d = r_ring_end + r_gap) acos((r * r + d * d - r_gap * r_gap) / (2 * r * d));
// everything above a hollow curve: the circle (ground rg, radius r, touching at a) and
// all that lies beyond the touching point in direction dir (+1 / -1 = rising / falling angle)
module above_curve(rg, r, a, dir) {
    translate((rg + r) * [cos(a), sin(a)]) circle(r = r, $fn = 360);
    if (dir > 0) sector(r_tip + 10, a, a + 40); else sector(r_tip + 10, a - 40, a);
}
module rim_gaps_2d() {
    ro = r_tip + 3;
    // top: the band lies at larger angles, the lower rim at smaller ones
    intersection() {
        ring2d(ro, r_ring_end);
        above_curve(r_ring_end, r_gap, a_gap_t, -1);
        above_curve(r_ring_end, r_gap2_t, a_gap2_t, 1);
    }
    // bottom: the band lies at smaller angles, the lower rim at larger ones
    intersection() {
        ring2d(ro, r_ring_end + h_floor_b);
        above_curve(r_ring_end, r_gap, a_gap_b, 1);
        above_curve(r_ring_end + h_floor_b, r_gap2_b, a_gap2_b, -1);
    }
    // rounded outer corner of the band at the bottom
    ac = a_gap_b - da_gap(r_tip);
    pc = r_tip * [cos(ac), sin(ac)];
    intersection() {
        translate(pc) circle(r = 2 * r_nose, $fn = 48);
        difference() {
            band_end_b(pc);
            offset(r = r_nose, $fn = 48) offset(delta = -r_nose) band_end_b(pc);
        }
    }
}
module band_end_b(pc) {       // the band near its bottom corner, sharp
    intersection() {
        translate(pc) circle(r = 6 * r_nose);
        difference() { circle(r = r_tip, $fn = 720); translate(c_gap(a_gap_b)) circle(r = r_gap, $fn = 360); }
    }
}
module rim_gaps() {
    translate([0, 0, z_tooth]) linear_extrude(w_tooth) rim_gaps_2d();
}

// Coupling lug K on the back.  It stands only on the small ring (r_ring_in ... r_ring_end),
// about 14.5 mm proud of it.  Contour from the hidden lines in the scan of [B]: inner and
// outer side follow the ring, one end is a straight edge that does not point to the
// centre of the disc, the other end is a semicircle over the width of the ring.
h_K     = 15;                 // height above the back face of the ring (as the block of the stop A'': 15)
p_K     = [-115.3, 96.2];     // the straight edge starts here on the outer edge of the ring ...
a_K     = -55.2;              // ... and runs in this direction
a_K_end = 153;                // angle of the centre of the semicircle
module lug_K_2d() {
    d = [cos(a_K), sin(a_K)];  n = [-d[1], d[0]];           // n points away from K
    rm = (r_ring_in + r_ring_end) / 2;
    intersection() {
        ring2d(r_ring_end, r_ring_in);
        sector(200, 130, a_K_end);
        polygon([p_K - 60 * d, p_K + 60 * d, p_K + 60 * d - 120 * n, p_K - 60 * d - 120 * n]);
    }
    translate(rm * [cos(a_K_end), sin(a_K_end)]) circle(d = r_ring_end - r_ring_in, $fn = 96);
}
module lug_K() {
    translate([0, 0, -h_K]) linear_extrude(h_K + 1) lug_K_2d();
}

// ---------------- rope slot D2 and the wedge behind it -----------------
// (measured on the original)
w_slot    = 8;                // width of the rope slots
z_d2      = 30.5;             // D2 lies in the front half of the groove
a_d2_0    = 215.5;            // D2 opens in the rope seat from here (where the wall end at "b" leaves the seat)
l_d2      = 60;               // length of D2 along the rope seat
a_d2_end  = a_d2_0 + mm2deg(l_d2, d_groove / 2);       // 237.1
// Wedge in the rope groove directly behind the end of D2, towards slot D1,
// in line with D2 and against the front groove wall: 8 wide for the first
// 15 mm, then narrowing steadily to nothing; 2 mm lower than the flange.
l_wedge   = 110;              // length along the rope seat (measured on the original)
l_wedge0  = 15;               // length of the part with full width
w_wedge   = 8;                // full width
h_wedge   = 2;                // its top lies this much below the flange diameter
// One wedge: starts at angle a0 and runs in direction dir (+1 / -1), lies against the
// groove wall whose foot is at zw, on its side sgn (+1: the groove lies at larger z),
// top at radius rt.
module wedge1(a0, dir, zw, sgn, rt) {
    rg = d_groove / 2;
    a1 = a0 + dir * mm2deg(l_wedge0, rg);  a2 = a0 + dir * mm2deg(l_wedge, rg);
    module slice(a, w) {                         // cross-section at angle a, w wide
        rotate(a) rotate([90, 0, 0]) linear_extrude(0.005, center = true)
            polygon([[rg - 0.5, zw + sgn * w], [rt, zw + sgn * w], [rt, zw - sgn], [rg - 0.5, zw - sgn]]);
    }
    n0 = 6;  n1 = 32;
    for (i = [0:n0 - 1]) hull() { slice(a0 + (a1 - a0) * i / n0, w_wedge); slice(a0 + (a1 - a0) * (i + 1) / n0, w_wedge); }
    for (i = [0:n1 - 1]) hull() {
        slice(a1 + (a2 - a1) * i / n1,       max(0.02, w_wedge * (1 - i / n1)));
        slice(a1 + (a2 - a1) * (i + 1) / n1, max(0.02, w_wedge * (1 - (i + 1) / n1)));
    }
}
// Slot D1 (back half of the groove, at the hook near "a"): 63 mm long on the rope seat
// (measured), from the point where the hook rounding leaves the seat.
z_d1      = 20;
l_d1      = 63;
a_d1_end  = a_hook - mm2deg(l_d1, d_groove / 2);       // -23.3
module wedge() {
    // behind D2: against the front groove wall, h_wedge lower than the flange
    wedge1(a_d2_end, 1, w_rim - t_flange1, -1, d_flange / 2 - h_wedge);
    // behind D1: pointing the other way, against the groove wall next to the teeth
    // and exactly as high as that wall
    wedge1(a_d1_end, -1, w_rim - t_flange1 - w_groove, 1, r_wall2);
}

// ---------------- openings -------------------------------------------
module rope_slot(a0, a1, z0, w) {   // slot through the groove floor
    translate([0, 0, z0]) linear_extrude(w) intersection() {
        ring2d(d_groove / 2 + 1, r_rim_in - 6);
        sector(200, a0, a1);
    }
}
// Recess in the back ring for the plate of the stop A'' (part 2200011_Anschlagstueck, Bild 37):
// a cut straight across the ring, 36.5 wide (36.5 h9 on the part) and as deep as the plate (5).
// Its sides are the block's left edge and right face in the part's position on the disc.
a_A2   = 38.865;              // position of the part on the disc (holes on holes 6 and 7)
t_A2   = [-49.078, 80.051];
w_A2   = 36.5;
x_A2   = 20.5;                // left side of the cut in the part's coordinates
h_A2   = 5;
module recess_A2() {
    translate([t_A2[0], t_A2[1], -1]) rotate(a_A2)
        translate([x_A2, 10, 0]) cube([w_A2, 60, h_A2 + 1]);
}

module cuts() {
    // D1: rope slot, back half of the groove (right, below centre line).
    // It starts where the hook rounding leaves the rope seat; the hook itself stays.
    difference() {
        rope_slot(a_d1_end, a_hook, z_d1, w_slot);
        translate([p_hook_o[0], p_hook_o[1], 19]) cylinder(r = r_hook_o, h = 10);
    }
    // D2: rope slot, front half of the groove (lower left).  Its upper side is the
    // curved back of the wall end at "b", which therefore stays standing in the rim.
    difference() {
        rope_slot(212, a_d2_end, z_d2, w_slot);
        translate([0, 0, z_wall0 - 0.01]) land_b(d_groove / 2 + 2, fillet = false);
    }
    // holes 1..4: pins across the groove, 73 mm apart (dim [B])
    for (a = [238.9, 238.9 + mm2deg(73, 162), -51.5, -51.5 + mm2deg(73, 162)])
        rotate(a) translate([162, 0, h_ring - 1]) cylinder(d = 4, h = 40, $fn = 24);
    // M10 (core hole) in boss "5"
    translate([p_m10[0], p_m10[1], z_web - 1]) cylinder(d = 8.5, h = 30, $fn = 32);
    // holes 6 and 7 for the stop A'' (only fitted on coupled levers)
    for (p = [p_h6, p_h7])
        translate([p[0], p[1], z_web - 1]) cylinder(d = d_h67, h = t_web + 2, $fn = 32);
    // bore (again, through walls and bosses)
    translate([0, 0, z_hub0 - 1]) cylinder(d = d_bore, h = z_hub1 - z_hub0 + 2);
    oil_hole();
    oil_groove();
    recess_A2();
}

// ---------------- assembly -------------------------------------------
module seilscheibe() {
    difference() {
        union() { body(); walls(); front_bosses(); tooth_plane(); lug_K(); wedge(); }
        cuts();
        rim_gaps();
    }
}

if (part == "track") track_2d();
else if (part == "section")
    difference() { seilscheibe(); translate([0, -250, -50]) cube([500, 500, 200]); }
else
    seilscheibe();
