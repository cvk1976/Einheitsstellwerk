// =====================================================================
// Signalhebel - Seilscheibe (Tarcza linkowa) 2200011   --  1:1, mm
// ---------------------------------------------------------------------
// DRUCKVERSION im Massstab 1:2,5 - abgeleitet von Signalhebel_Seilscheibe_2200011.scad (1:1).
// Aenderungen gegenueber dem Original:
//   - die 4 kleinen Bohrungen im Rand (Stifte quer durch die Seilrille, Loecher 1 ... 4) entfallen;
//     an ihrer Stelle sitzt je eine kleine Ankoernung in der Stirnflaeche des vorderen Bords,
//     damit die Loecher von Hand gebohrt werden koennen (Bohrung im Original D5, im Druck D2)
//   - der Anschlag K (der Klotz, der hinten aus dem Ring heraussteht) ist ein eigenes Druckteil:
//     er traegt unten einen Zapfen, der Ring an seiner Stelle eine passende Tasche (mit etwas Spiel),
//     so dass er spaeter an der richtigen Stelle eingeklebt werden kann.  Der Zapfen folgt dem Umriss
//     von K und passt deshalb nur in einer Lage.
//   - alles wird am Ende um den Faktor 1/2,5 verkleinert
// Die Masse unten sind die des Originals (1:1, mm); Schalter fuer die Druckversion: massstab,
// teil, stiftloecher, d_marke, t_marke, zapfen_*, spiel_*.
//
// Sources:
//   [D] Blatt 192 "Gussteile zu den Signalhebeln nach Blatt 190 u. 194",
//       part 95 (Gusseisen), Koenigliches Eisenbahn-Zentralamt Berlin 1911,
//       reprint 1936 - the ORIGINAL part drawing (scan of 2026-12-29).
//       Since 2026-12-30 everything it dimensions is taken from it.
//   [B] Book figure "Bild 36. Seilscheibe des Signalhebels" (scan)
//   [P] Polish assembly drawing 2201 "Dzwignia sygnalowa" (p. 79)
//   [W] Rope disc of the point lever, 2260071 (sheet 226221)
//   [M] Measurements taken on an original disc
// The model was first reconstructed from [B], [P], [W] and [M], because the
// Polish part drawing (sheet 220211) is missing.  "dim [D]" marks values
// printed in [D]; "fitted" marks values scaled from the scan of [D]
// (9.85 px/mm, about +-0.5 mm).
//
// Orientation: seen from +Z you look at the FRONT = rope-groove side
// with the cam walls, exactly as the front view of Bild 36
// (X to the right, Y up).  Z = 0 is the back face of the rim
// (tooth side, towards the lever).
// =====================================================================

$fn = 180;
massstab     = 2.5;       // 1 : 2,5  (1 = Originalgroesse)
teil         = "scheibe"; // "scheibe"    = Scheibe ohne K, mit der Tasche fuer den Zapfen
                          // "anschlag_K" = K mit Zapfen, zum Drucken mit der Aussenflaeche unten (Zapfen nach oben), in den Ursprung gelegt
                          // "zusammen"   = beide Teile in ihrer Lage (zur Kontrolle)
                          // "ungeteilt"  = Scheibe mit angegossenem K, ohne Zapfen und Tasche
zapfen_rand  = 1.5;       // der Zapfen ist ringsum um so viel kleiner als der Umriss von K, DRUCKMASS in mm
zapfen_tiefe = 2.0;       // Hoehe des Zapfens, DRUCKMASS in mm
spiel_seite  = 0.15;      // Spiel zwischen Zapfen und Tasche ringsum, DRUCKMASS in mm
spiel_tiefe  = 0.3;       // die Tasche ist um so viel tiefer als der Zapfen hoch, DRUCKMASS in mm
stiftloecher = false;     // true: die 4 Stiftloecher wie im Original; false: nur Ankoernungen
d_marke      = 1.2;       // Ankoernung: Durchmesser an der Oberflaeche, DRUCKMASS in mm
t_marke      = 0.6;       // Ankoernung: Tiefe, DRUCKMASS in mm
part = "all";   // "all" | "section" (cut A-B) | "track" (2D, for checking)

// ---------------- main dimensions ------------------------------------
d_flange   = 335;             // dim [B] 335 h11  rope flange diameter
d_groove   = 318;             // dim [B][P] 318 h11  rope seat diameter
w_rim      = 43;              // dim [B] rim width
w_groove   = 20;              // dim [B] rope groove width, at the bottom (measured on the original)
s_groove   = 1;               // dim [D]: each groove wall leans outward by 1 up to its tip (flange tips 3 wide)
t_flange1  = 4;               // dim [D] front flange thickness at the rope seat
t_flange2  = 4;               // dim [D] middle flange thickness at the rope seat
r_rim_in   = 150;             // inner radius of the rim under the groove
t_web      = 8;               // dim [D] web thickness
z_web      = 13;              // dim [D]: back face of the web, 13 from the back face of the ring
                              // (22 track depth + 8 web + 13 = 43)

// back ring that carries the teeth
h_ring     = 15;              // dim [D] axial length of the back ring: 5 + 10 (measured on an original: 5.5 + 9.5)
r_ring_in  = 135;
r_ring_out = 153;             // tooth root radius
r_ring_end = 150;             // reduced radius at the very back
h_ring_end = 5;               // dim [D] width of the smaller-diameter step at the back

// teeth (Z), stops e1/e2 and closed band, all in the same plane
z_tooth    = h_ring_end;      // the toothed rim starts at that step
w_tooth    = h_ring - z_tooth;   // 10 (dim [D]): toothed rim and teeth, up to the groove wall
r_wall2    = 165;             // dim [D] 330: groove wall next to the teeth (measured on an original: 165.5)
r_stop     = 167;             // base of the teeth = lower level of the toothed rim (measured; [D] scales to 167)
r_tip      = 172.5;           // dim [D] r = 172.5: closed band and tooth tips (5 above the 335 flange)
pitch_mm   = 39;              // dim [D] 14 tooth + 25 gap
r_pitch    = 168.3;           // these lengths are measured on about this radius (fitted to [D]: tooth pitch 13.28 degrees)
a_tooth1   = 63.5;             // centre of the first (top) tooth, degrees (fitted to [D])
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
w_nose     = 18;              // dim [D]
r_nose_web = 49;              // dim [D]: 8 above the hub at the web
d_oil      = 7.94;            // dim [D]: thread 5/16 inch engl., modelled as plain bore, 12 deep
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
z_wall1    = w_rim - 2;       // dim [D]: walls 20 high, i.e. 2 below the front face
s_hub      = 2;               // dim [D]: the outside of the hub is slanted - 2 thicker in radius at the web (R43)
                              // than at its ends (R41), on the front and on the back (checked on an original)
r_hub_web  = d_hub / 2 + s_hub;   // 43
// radius of the hub on the front, at height z (straight cone from the web to the rounded front edge)
function r_hub_f(z) = d_hub / 2 + s_hub * (z_hub1 - r_hub_edge - z) / (z_hub1 - r_hub_edge - z_wall0);
r_hub_top  = r_hub_f(z_wall1);    // 41.6: at the level of the top of the walls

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
        [r_wall2, h_ring], [r_wall2, zg0 - s_groove],
        // rope seat: w_groove wide at the bottom, sharp corners, walls slightly slanted
        [rg, zg0], [rg, zg1],
        // front flange
        [rf, zg1 + s_groove], [rf, w_rim - 0.5], [rf - 0.5, w_rim],
        [r_rim_in, w_rim], [r_rim_in, z_wall0],
        // web, front face ... back face
        [r_hub_web + 2, z_wall0], [r_hub_f(z_wall0 + 2), z_wall0 + 2]],
        // (from here the slanted outside of the hub runs straight to the rounded front edge)
        // hub, front end: outer edge rounded
        [for (a = [0:10:90]) [d_hub / 2 - r_hub_edge + r_hub_edge * cos(a),
                              z_hub1 - r_hub_edge + r_hub_edge * sin(a)]],
        [[d_bore / 2, z_hub1], [d_bore / 2, z_hub0]],
        // hub, back end: outer edge rounded
        [for (a = [270:10:360]) [d_hub / 2 - r_hub_edge + r_hub_edge * cos(a),
                                 z_hub0 + r_hub_edge + r_hub_edge * sin(a)]],
        // slanted outside of the hub on the back, then the fillet to the web
        [[d_hub / 2 + s_hub * (z_web - 3 - z_hub0 - r_hub_edge) / (z_web - z_hub0 - r_hub_edge), z_web - 3], [r_hub_web + 3, z_web],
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
// Course of the centre line (front view), as constructed in [D]:
//   a   end pocket on the outer circle, 43 above the centre line
//   1   outer circle R_o, concentric, from a over the top and down the left
//   2   bend R_b1 about c1 (track edges r = 11 / r = 42)       -> "b"
//   3   straight, tangent to (2) and (4) - it drops by about 1.8 degrees
//   4   bend R_b3 about c3 (r = 11 / r = 42)
//   5   inner circle R_i, concentric, below the hub (r = 70 / 101) -> "c"
//   6   bend R_b2 about c2 (r = 6 / r = 37)                    -> "d"
//   7   straight, tangent to (6) and (8)
//   8   short arc R_e concentric with the hub (inner edge r = 46) up to
//   e   the end pocket, 44 right of and 43 above the axis
w_track = 31;                 // dim [D] 31: track width at the top of the walls (roller + play).
                              // [D] gives the track 0.5 draft per side (30 at the web); not modelled,
                              // the track is 31 wide over its whole depth.
t_wall_base = 10;             // dim [D]: wall 8 at the top, its back slanted by 2
t_wall_top  = 8;
R_o     = r_rim_in - w_track / 2;   // 134.5  outer circle (rim = outer edge, inner edge r = 119: dim [D])
R_i     = 85.5;               // dim [D] r = 70 + 31: inner circle, track edges R70 / R101
R_b1    = 26.5;               // dim [D] r = 11 / r = 42
R_b3    = 26.5;               // dim [D] r = 11 / r = 42
R_b2    = 21.5;               // dim [D] r = 6 / r = 37
R_e     = 46 + w_track / 2;   // 61.5  dim [D] r = 46: arc (8) round the hub
// centres of the bends as dimensioned in [D]; each is moved by less than 0.6 mm along its
// radius so that the bends are exactly tangent to the two concentric circles
function unit(v) = v / norm(v);
c1  = (R_o - R_b1) * unit([-99, -43]);               // dim [D] 99 / 43
c3  = (R_i + R_b3) * unit([-55, -97]);               // dim [D] 55 / 97
c2  = (R_i - R_b2) * unit([59, -26]);                // dim [D] 59 / 26
a_E = atan2(43, 44);                                 // dim [D] 44 / 43: end pocket "e" (lies on R_e)
p_E = R_e * [cos(a_E), sin(a_E)];
a_A = asin(43 / R_o);                                // dim [D]: end pocket "a" 43 above the centre line

// --- derived points (tangency conditions) ---
a1  = atan2(c1[1], c1[0]) + 360;                     // end of the outer circle
a_s = atan2(c3[1] - c1[1], c3[0] - c1[0]) + asin((R_b1 + R_b3) / norm(c3 - c1));   // direction of (3): -1.8
n_s = [-sin(a_s), cos(a_s)];                         // its left normal
p_1 = c1 - R_b1 * n_s;                               // start of the straight (3) ...
p_3 = c3 + R_b3 * n_s;                               // ... and its end
a3  = atan2(-c3[1], -c3[0]);                         // direction c3 -> axis
a2  = atan2(c2[1], c2[0]) + 360;                     // end of the inner circle
a_leg = atan2(c2[1], c2[0]) - asin((R_e - R_b2) / norm(c2)) + 180;   // direction of (7) towards "e": 117.5
u7  = [cos(a_leg), sin(a_leg)];                      // direction of (7)
n7  = [-sin(a_leg), cos(a_leg)];                     // its left normal (towards the hub)
p_T = c2 - R_b2 * n7;                                // start of the straight (7)
p_S = -R_e * n7;                                     // its end = start of the arc (8)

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
    band(c1, R_b1, a1, 270 + a_s + e);                                // 2
    translate(p_1) rotate(a_s) translate([-e, -w_track / 2])
        square([norm(p_3 - p_1) + 2 * e, w_track]);                   // 3
    band(c3, R_b3, a3 - e, 90 + a_s + e);                             // 4
    band([0, 0], R_i, a3 + 180 - e, a2 + e);                          // 5
    band(c2, R_b2, a2 - 360 - e, a_leg - 90 + e);                     // 6
    hull() { translate(p_T) circle(d = w_track);                      // 7
             translate(p_S) circle(d = w_track); }
    band([0, 0], R_e, a_leg - 90 - e, a_E + e);                       // 8
    translate(p_E) circle(d = w_track);                               // e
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
        // (at a tight bend the inner wall reaches the centre of the bend: cut it off there)
        if (inner) intersection() { translate([r - w_track / 2, 0]) wall_profile(-1); square([r, 100]); }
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
// End of the outer wall at "a" with the rope hook for slot D1 - ONE piece ([D]):
// under the end pocket "a" the back of the wall runs on as a straight tangent,
// then turns down round a circular bay and ends in a small hook.  The bay
// touches the inside of the rim.  The outer rounding of the hook (r = 22)
// touches the rope seat from inside, so the rope runs from the groove through
// slot D1 onto the hook without an edge.  The face towards the bay is slanted
// like the back of the walls (bay r = 16 at the web, r = 18 at the top: the
// double line in [D]); the slant runs out to nothing along the hook.
a_hook    = 1.05;             // where the hook rounding touches the rope seat (angle): its centre lies 2.5 above the centre line (fitted to [D])
r_hook_o  = 22;               // dim [D] r = 22: outer rounding of the hook
r_bay     = 16;               // dim [D] r = 16: the bay at the web
a_tip     = 264;              // the hook ends here (angle about p_bay; fitted)
p_hook_o  = (d_groove / 2 - r_hook_o) * [cos(a_hook), sin(a_hook)];
// centre of the bay: 134.5 from the axis ([D]: on the centre line of the track), and so high that its
// upper edge continues the back of the wall under the pocket "a" (1.5 above the centre line; [D]: about 1)
p_bay     = [R_o, R_o * sin(a_A) - w_track / 2 - t_wall_base - r_bay];
module hook_end() {
    pA = [R_o * cos(a_A), R_o * sin(a_A)];
    h  = z_wall1 - z_wall0;
    dt = t_wall_base - t_wall_top;
    yb = pA[1] - w_track / 2;                    // lowest point of pocket "a"
    ut = [cos(a_tip), sin(a_tip)];
    difference() {
        union() {
            // straight continuation of the wall under "a" (slanted back, as wall_profile)
            translate([pA[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(r_rim_in + 2 - pA[0])
                polygon([[yb - t_wall_base, 0], [yb + 6, 0], [yb + 6, h], [yb - t_wall_top, h]]);
            linear_extrude(h) {
                // filling between that wall, the bay and the rim
                translate([p_bay[0], p_bay[1]]) square([r_rim_in + 2 - p_bay[0], yb + 6 - p_bay[1]]);
                // hook: crescent between the outer rounding and the bay, with a rounded tip
                intersection() {
                    translate(p_hook_o) circle(r = r_hook_o);
                    translate(p_bay) polygon(concat([[0, 0]], arc(60, a_tip - 360, 60, 40)));
                }
                wt = r_hook_o + (p_hook_o - p_bay) * ut - r_bay;         // width at the tip
                translate(p_bay + (r_bay + wt / 2) * ut) circle(d = wt, $fn = 48);
            }
        }
        // the bay: r_bay at the web; at the top r_bay + dt on its upper half (slanted face),
        // unchanged along the hook
        translate([p_bay[0], p_bay[1], 0]) hull() {
            translate([0, 0, -0.02]) cylinder(r = r_bay, h = 0.01);
            translate([0, 0, h + 0.01]) linear_extrude(0.01) {
                circle(r = r_bay);
                intersection() { circle(r = r_bay + dt); translate([-40, 0]) square([80, 40]); }
            }
        }
    }
}
// ---- how the track walls join the hub ([D]) -----------------------------
// The outside of the hub is slanted (R43 at the web, R41.6 at the top of the
// walls).  Along the arc (8) the inner wall of the track (r = 46) lies
// directly against the hub.
//   "e": the wall round the end pocket runs into the hub beside the nose,
//        with a hollow fillet
//   "d": the wall of the straight (7) leaves the hub where (7) departs from
//        the arc (8); only at the very end it fuses into the hub with a
//        small hollow fillet
// The fillets follow the slanted faces from the web to the top.
r_fil_e   = 6;                // fillet where the wall round "e" runs into the hub (fitted)
r_fil_d   = 4;                // fillet where the wall of (7) leaves the hub (fitted)
// intersection of two circles; sgn = +1: on the left of the direction cA -> cB
function cc_x(cA, rA, cB, rB, sgn) =
    let (d = norm(cB - cA), x = (d * d + rA * rA - rB * rB) / (2 * d), y = sqrt(rA * rA - x * x), e = (cB - cA) / d)
    cA + x * e + sgn * y * [-e[1], e[0]];
// fillet centre at "e" for a wall thickness t: touches the back of the wall round "e" and the hub (radius rh at that level)
function c_fil_e(t, rh) = cc_x(p_E, w_track / 2 + t + r_fil_e, [0, 0], rh + r_fil_e, -1);
// fillet centre at "d" for a wall thickness t: touches the hub (radius rh) and the back of the wall of (7)
function c_fil_d(t, rh) = let (q = p_S + (w_track / 2 + t + r_fil_d) * n7, b = q * u7,
                           R = rh + r_fil_d)
    q + (-b - sqrt(b * b - q * q + R * R)) * u7;
module slab(z) { translate([0, 0, z]) linear_extrude(0.01) children(); }
// hollow fillet of radius r: fillet centres c0 (web) / c1 (top), feet on the two faces fa*, fb*
module fillet_blk(c0, c1, fa0, fa1, fb0, fb1, r) {
    h = z_wall1 - z_wall0;
    module quad(c, fa, fb) { polygon([c, fa, c + 1.7 * ((fa - c) + (fb - c)), fb]); }
    difference() {
        hull() { slab(0) quad(c0, fa0, fb0);  slab(h - 0.01) quad(c1, fa1, fb1); }
        hull() { slab(-0.02) translate(c0) circle(r = r, $fn = 96);
                 slab(h + 0.01) translate(c1) circle(r = r, $fn = 96); }
    }
}
module joint_e() {
    cb = c_fil_e(t_wall_base, r_hub_web);  ct = c_fil_e(t_wall_top, r_hub_top);
    fillet_blk(cb, ct, cb + r_fil_e * unit(p_E - cb), ct + r_fil_e * unit(p_E - ct),
               cb - r_fil_e * unit(cb), ct - r_fil_e * unit(ct), r_fil_e);
}
module joint_d() {
    h = z_wall1 - z_wall0;
    module block(t, rh) {         // between the hub and the wall of (7), above the fillet
        c = c_fil_d(t, rh);
        polygon([c * ((rh - 5) / norm(c)), c, c - (r_fil_d + 2) * n7,
                 p_S + (w_track / 2 + t - 2) * n7 - 6 * u7, -(rh - 8) * n7]);
    }
    difference() {
        hull() { slab(0) block(t_wall_base, r_hub_web);  slab(h - 0.01) block(t_wall_top, r_hub_top); }
        hull() { slab(-0.02) translate(c_fil_d(t_wall_base, r_hub_web)) circle(r = r_fil_d, $fn = 96);
                 slab(h + 0.01) translate(c_fil_d(t_wall_top, r_hub_top)) circle(r = r_fil_d, $fn = 96); }
    }
}

// ---- thick end of the lower wall at "b", next to rope slot D2 ([D]) -------
// Towards "b" the back of the lower wall of the straight (3) swells out as a
// circle r = 35 about c_b, which runs on through the rim out to the rope
// seat: that face is one side of rope slot D2 (hidden line in [D]).  The
// corner between it and the inside of the rim is rounded with r = 5.  All
// faces keep the slant of the walls (2 mm thicker at the web); built in
// thin layers because the outline is not convex.
c_b     = [-102.5, -68];      // dim [D] 68 below the centre line; 102.5 fitted
r_b     = 35;                 // dim [D] r = 35
r_fil_b = 5;                  // dim [D] r = 5
n_lay_b = 20;                 // number of layers
module land_b_2d(dt, r_clip, fillet) {      // outline with the faces moved out by dt
    module raw() {
        translate(c_b) circle(r = r_b + dt, $fn = 360);
        if (fillet) {
            // the normal wall along the straight (3) and the rim, for the roundings only
            translate(p_1) rotate(a_s) translate([-2, -w_track / 2 - t_wall_top - dt]) square([55, t_wall_top + dt + 0.3]);
            ring2d(r_rim_in + 12, r_rim_in);
        }
    }
    difference() {
        intersection() {
            if (fillet) offset(r = -r_fil_b, $fn = 96) offset(r = r_fil_b, $fn = 96) raw(); else raw();
            circle(r = r_clip, $fn = 360);
            translate(c_b) circle(r = r_b + 14);
        }
        // everything on the track side of the wall
        translate(c1) circle(r = R_b1 + w_track / 2 - 0.3, $fn = 180);
        translate(p_1) rotate(a_s) translate([0, -w_track / 2 + 0.3]) square([200, 200]);
    }
}
module land_b(r_clip = r_rim_in + 1, fillet = true) {
    h  = z_wall1 - z_wall0;
    dt = t_wall_base - t_wall_top;
    difference() {
        for (i = [0:n_lay_b - 1])
            translate([0, 0, i * h / n_lay_b]) linear_extrude(h / n_lay_b + 0.001)
                land_b_2d(dt * (1 - (i + 0.5) / n_lay_b), r_clip, fillet);
        translate([0, 0, -1]) linear_extrude(h + 3) track_2d();
    }
}

// ---- two supporting ribs between the track walls ----------------------
// [D] draws them as the solid strips between the hollows.  First taken from the Polish drawings 2201 (front view, rib 2 hidden
// behind the stand, dashed) and 220021 (rib 1 visible).  Like the walls they
// are slanted on both sides (w_rib_base at the web, w_rib_top at the top),
// as high as the walls, with small fillets where they run into the walls.
//   rib 1: from the wall of the straight (7) near "e" to the inner wall of
//          the outer circle (1)
//   rib 2: from the hub to the wall of bend (4), lower left of the hub
w_rib_base = 12;              // slanted by 2 on both sides, as the walls (fitted to [D]: 11.6 ... 12.1)
w_rib_top  = 8;
r_fil_rib  = 3;               // fillets at both ends (scaled, about R2 ... R3)
r_fil_r2L  = 8;               // rib 2: larger fillet towards the wall of the straight (3) (fitted to [D])
r_fil_r2R  = 5.5;             // rib 2: fillet in the corner of the hollow below the hub (fitted to [D])
p_rib1 = [89.7, 39.9];  a_rib1 = 21.5;  // a point on the centre line, and its direction (fitted to [D])
p_rib2 = [-23.9, -34.5]; a_rib2 = 235;  // (direction: from the hub towards the wall; fitted to [D])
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
module rib_fillet(fc0, fc1, foot0, foot1, nr0, nr1, r = r_fil_rib) {
    h = z_wall1 - z_wall0;
    module tri(c, f2, nr) {
        f1 = c + r * nr;
        polygon([c, f1, c + 1.6 * ((f1 - c) + (f2 - c)), f2]);
    }
    difference() {
        hull() { linear_extrude(0.01) tri(fc0, foot0, nr0);
                 translate([0, 0, h - 0.01]) linear_extrude(0.01) tri(fc1, foot1, nr1); }
        hull() { translate(concat(fc0, [-0.02])) cylinder(r = r, h = 0.01, $fn = 64);
                 translate(concat(fc1, [h + 0.01])) cylinder(r = r, h = 0.01, $fn = 64); }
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
function q_r2(s, k, r = r_fil_rib) = p_rib2 + s * (w_rk(k) + r) * n_r2;
// rib 1 at the wall of the straight (7): its back is the line (p - p_S) * n7 = -(w_track/2 + t)
function c_r1a(s, k) = q_r1(s, k)
    + hit_line(q_r1(s, k), u_r1, p_S, n7, -(w_track / 2 + t_wk(k) + r_fil_rib)) * u_r1;
// rib 1 at the inner wall of the outer circle: its back is the circle R_o - w_track/2 - t
function c_r1b(s, k) = q_r1(s, k)
    + hit_circ(q_r1(s, k), u_r1, [0, 0], R_o - w_track / 2 - t_wk(k) - r_fil_rib, 1) * u_r1;
// rib 2 at the hub (cylinder, not slanted); started 30 mm back so that the hub lies ahead
function c_r2a(s, k) = q_r2(s, k) - 30 * u_r2
    + hit_circ(q_r2(s, k) - 30 * u_r2, u_r2, [0, 0], r_hub_web + (r_hub_top - r_hub_web) * k + r_fil_rib, 1) * u_r2;
// rib 2, left side (s = -1), at the wall of bend (4): its back is the circle R_b3 + w_track/2 + t about c3
function c_r2L(k) = q_r2(-1, k, r_fil_r2L)
    + hit_circ(q_r2(-1, k, r_fil_r2L), u_r2, c3, R_b3 + w_track / 2 + t_wk(k) + r_fil_r2L, 1) * u_r2;
// rib 2, right side (s = +1), at the inner wall of the inner circle: its back is the circle R_i - w_track/2 - t
function c_r2R(k) = q_r2(1, k, r_fil_r2R)
    + hit_circ(q_r2(1, k, r_fil_r2R), u_r2, [0, 0], R_i - w_track / 2 - t_wk(k) - r_fil_r2R, 1) * u_r2;
module ribs() {
    rib_body(p_rib1, a_rib1, -28, 29.5);
    rib_body(p_rib2, a_rib2, -10, 34);
    for (s = [-1, 1]) {
        rib_fillet(c_r1a(s, 0), c_r1a(s, 1), c_r1a(s, 0) + r_fil_rib * n7, c_r1a(s, 1) + r_fil_rib * n7,
                   -s * n_r1, -s * n_r1);
        rib_fillet(c_r1b(s, 0), c_r1b(s, 1), c_r1b(s, 0) + r_fil_rib * unit(c_r1b(s, 0)),
                   c_r1b(s, 1) + r_fil_rib * unit(c_r1b(s, 1)), -s * n_r1, -s * n_r1);
        rib_fillet(c_r2a(s, 0), c_r2a(s, 1), c_r2a(s, 0) - r_fil_rib * unit(c_r2a(s, 0)),
                   c_r2a(s, 1) - r_fil_rib * unit(c_r2a(s, 1)), -s * n_r2, -s * n_r2);
    }
    rib_fillet(c_r2L(0), c_r2L(1), c_r2L(0) - r_fil_r2L * unit(c_r2L(0) - c3),
               c_r2L(1) - r_fil_r2L * unit(c_r2L(1) - c3), n_r2, n_r2, r_fil_r2L);
    rib_fillet(c_r2R(0), c_r2R(1), c_r2R(0) + r_fil_r2R * unit(c_r2R(0)),
               c_r2R(1) + r_fil_r2R * unit(c_r2R(1)), -n_r2, -n_r2, r_fil_r2R);
}

module walls() {
    pA = [R_o * cos(a_A), R_o * sin(a_A)];
    h  = z_wall1 - z_wall0;
    translate([0, 0, z_wall0 - 0.01]) difference() {
        intersection() {
            union() {
                wall_arc(pA, 0, a_A - 180, a_A, inner = false);       // round end "a"
                wall_arc([0, 0], R_o, a_A, a1, outer = false);         // 1 (outside = rim)
                wall_arc(c1, R_b1, a1, 270 + a_s);                     // 2
                wall_line(p_1, p_3);                                   // 3
                // 4 is a right turn: seen from its centre the sides swap, which
                // makes no difference because both sides get a wall
                wall_arc(c3, R_b3, a3, 90 + a_s);                      // 4
                wall_arc([0, 0], R_i, a3 + 180, a2);                   // 5
                wall_arc(c2, R_b2, a2 - 360, a_leg - 90);              // 6
                wall_line(p_T, p_S);                                   // 7
                wall_arc([0, 0], R_e, a_leg - 90, a_E);                // 8 (its inner wall, r = 46, lies against the hub)
                wall_arc(p_E, 0, a_E, a_E + 180, inner = false);       // round end "e", on to the hub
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

// Not modelled, although [D] shows them:
//   - the 0.5 draft of the track faces (see w_track)
//   - a machined facing 1 high on the back of the web ([D], section and top view), which
//     reduces the distance from the ring face to the web from 13 to 12 where the stop A'' sits
//   - the pointed outline along the rim below the hook, between about -3 and -30 degrees
//   - the ends of the recess for the stop A'' as drawn in [D] (see recess_A2)
// ---------------- other features on the front ------------------------
p_m10  = [80, -100];          // dim [D] 80 / 100: "5", boss D20 with thread M10
h_m10  = 10;                  // its height above the web: ASSUMED, not dimensioned in [D] and not yet measured
// Centre line of the Stellhebel ("Mitte Stellhebel" in [D]): 52 degrees above the horizontal, to the left.
// The lug K, the stop A'' and its holes are dimensioned from it.
a_st   = 180 - 52;            // dim [D]
u_st   = [cos(a_st), sin(a_st)];
n_st   = [-sin(a_st), cos(a_st)];     // to the left of it (seen from the axis): the side of K
// "6", "7": tapped holes M6 for the stop A'' (only fitted on coupled levers):
// 20 beside the lever centre line, 103 and 123 from the axis (dim [D])
d_h67  = 5;                   // core hole M6
p_h7   = 103 * u_st - 20 * n_st;
p_h6   = 123 * u_st - 20 * n_st;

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
    // dim [D]: ... 25 | Z 14 | 12 | Z1: ramp 11 + full 10 | 25 | e2
    dp  = mm2deg(pitch_mm, r_pitch);
    aZe = a_tooth1 - (n_teeth - 1) * dp - mm2deg(7, r_pitch);   // lower flank of the last regular tooth (Z)
    aR0 = aZe - mm2deg(12, r_pitch);                             // Z1: the ramp starts after a 12 mm gap ...
    aR1 = aR0 - mm2deg(11, r_pitch);                             // ... is 11 mm long ...
    aZ1 = aR1 - mm2deg(10, r_pitch);                             // ... then 10 mm at full height
    aE2 = aZ1 - mm2deg(25, r_pitch);                             // e2 starts 25 mm after Z1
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
// ---- gaps at both ends of the closed band ([D]) --------------------------
// At the top and at the bottom the toothed rim is cut down to the small ring
// by a hollow curve r = 45 whose centre lies 16 beside and 195 above / below
// the axis (hidden lines in [D]); it reaches down to R150.7.
//   top:    one curve from the band to the lower rim
//   bottom: the curve r = 45 runs from the band to the deepest point; from
//           there a rounding r = 9 leads to the stop e2, a machined face
//           5 long that starts on the lower rim 39 from the same centre
//           and stands at right angles to that radius
c_gap_t  = [-16, 195];        // dim [D]
c_gap_b  = [16, -195];        // dim [D]
r_gap    = 45;                // dim [D]
r_e2     = 39;                // dim [D] r = 39: the face e2 starts on the lower rim at this distance from c_gap_b
l_e2     = 5;                 // dim [D]: length of the face e2
r_fil_e2 = 9;                 // dim [D] r = 9
p_e2     = cc_x([0, 0], r_stop, c_gap_b, r_e2, 1);     // outer end of the face e2, on the lower rim
u_e2     = unit(p_e2 - c_gap_b);
p_e2i    = p_e2 + l_e2 * [-u_e2[1], u_e2[0]];           // its inner end
c_fil_e2 = cc_x(p_e2i, r_fil_e2, c_gap_b, r_gap - r_fil_e2, -1);   // centre of the rounding (touches the curve r = 45)
module rim_gaps_2d() {
    translate(c_gap_t) circle(r = r_gap, $fn = 360);
    d = unit(c_fil_e2 - c_gap_b);  l = [-d[1], d[0]];
    intersection() {                                   // the curve r = 45 up to the rounding
        translate(c_gap_b) circle(r = r_gap, $fn = 360);
        polygon([c_gap_b - 300 * d, c_gap_b + 300 * d, c_gap_b + 300 * d + 300 * l, c_gap_b - 300 * d + 300 * l]);
    }
    translate(c_fil_e2) circle(r = r_fil_e2, $fn = 96);
    polygon([c_gap_b, c_gap_b + r_gap * d, c_fil_e2, p_e2i, p_e2]);
}
module rim_gaps() {
    translate([0, 0, z_tooth]) linear_extrude(w_tooth) rim_gaps_2d();
}

// Coupling lug K on the back.  It stands only on the small ring (r_ring_in ... r_ring_end),
// about 14.5 mm proud of it.  Contour from the hidden lines in the scan of [B]: inner and
// outer side follow the ring, one end is a straight edge that does not point to the
// centre of the disc, the other end is a semicircle over the width of the ring.
h_K     = 15;                 // dim [D]
// dim [D]: the straight (machined) stop face of K lies 29 beside the lever centre line and
// parallel to it; K is 38 long (measured at right angles to that line), its far end is rounded
p_K     = 29 * n_st + sqrt(r_ring_end * r_ring_end - 29 * 29) * u_st;   // the stop face starts here on the outer edge of the ring ...
a_K     = a_st - 180;         // ... and runs in this direction
a_K_end = a_st + asin((29 + 38 - (r_ring_end - r_ring_in) / 2) / ((r_ring_in + r_ring_end) / 2));   // centre of the end rounding: 152.7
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

// ---------------- pins, rope slots and wedges --------------------------
// Pins across the rope groove (holes 1 ... 4), two behind each rope slot.  They hold the
// rope wedges, which [D] shows as a separate part (94, chain lines).
r_pin     = d_groove / 2 + 3.5;   // dim [D]: 3.5 above the rope seat
d_pin     = 4.95;                 // dim [D] r = 2.5; modelled 0.05 smaller so that the hole stays just inside the flange (R165)
a_pin_b   = 240.0;                // first pin behind D2 (fitted); the second 73 further (dim [D])
a_pin_a   = -51.6;                // last pin behind D1 (fitted); the other one 73 before it
// ---------------- rope slot D2 and the wedge behind it -----------------
// (measured on the original)
w_slot    = 8;                // width of the rope slots
z_d2      = 31;               // dim [D]: D2 lies against the front flange, 10 from the web (31 ... 39)
l_d2      = 60;               // length of D2 along the rope seat (measured on an original)
a_d2_end  = a_pin_b - mm2deg(10, d_groove / 2);        // dim [D]: D2 ends 10 before the pin: 236.4
a_d2_0    = a_d2_end - mm2deg(l_d2, d_groove / 2);     // 214.8; the wall end at "b" touches the seat at 213.3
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
z_d1      = w_rim - t_flange1 - w_groove;   // 19: against the flange next to the teeth ([D], side view)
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
// Recess in the back ring for the stop A'' (parts 96 / 97 in [D], "nur fuer Einsteller-Hebel"):
// 5 deep (as the plate of the stop, Bild 37).  Both ends are parallel to the centre line of
// the lever and fitted to the stop piece of Bild 37 (file Signalhebel_Anschlagstueck_2200011_
// Anschlagstueck) with 0.5 play on each side: that piece has its holes 20 beside the lever
// centre line, its block begins 11.5 further out and is 36.5 long (31.5 ... 68).
// ([D] itself draws the end near K 29 beside the lever centre line and the far end as a
// radial face at about 99.5 degrees; changed on 2026-12-30 after a look at an original.)
h_A2   = 5;
g_A2   = 0.5;                 // play on each side
s_A2_0 = 20 + 11.5 - g_A2;    // 31: end near K, distance from the lever centre line
s_A2_1 = 20 + 11.5 + 36.5 + g_A2;   // 68.5: far end
module recess_A2() {
    translate([0, 0, -1]) linear_extrude(h_A2 + 1) intersection() {
        ring2d(r_ring_end + 1, r_ring_in - 6);
        polygon([-s_A2_0 * n_st + 90 * u_st, -s_A2_0 * n_st + 200 * u_st,
                 -s_A2_1 * n_st + 200 * u_st, -s_A2_1 * n_st + 90 * u_st]);
    }
}

// Gap in the back ring between the lug K and the stop A'' ([D]: top view and hidden lines in the
// front view; Bild 36: "Ansicht von E").  Its ends are parallel to the centre line of the lever
// and it is not centred on that line:
//   in the ring (R135 ... R150) it reaches 20 towards K and 10 towards the stop A'';
//   beyond the ring it runs on for another 8 into the toothed rim (to R158), there it
//   reaches 20 towards K and 14 towards the stop A''; its outer corner on the side of K
//   is rounded.
// It goes down to 12 from the back face of the ring ([D], scaled), i.e. to 1 above the back
// face of the web.
s_gap_K  = 20;                // dim [D] 29 - 9: end towards K, distance from the lever centre line
s_gap_A  = 10;                // dim [D]: end towards the stop A'', in the ring
s_gap_A2 = 14;                // dim [D]: end towards the stop A'', beyond the ring
l_gap_o  = 8;                 // dim [D]: it runs on this far beyond the ring
r_gap_c  = 2;                 // rounding of the outer corner on the side of K (fitted)
h_gap_r  = 12;                // depth (fitted to [D])
module strip_st(s0, s1) {     // strip along the lever centre line, from s0 (towards K) to s1 (towards A'')
    polygon([s0 * n_st + 90 * u_st, s0 * n_st + 200 * u_st, -s1 * n_st + 200 * u_st, -s1 * n_st + 90 * u_st]);
}
module ring_gap_2d() {
    ro = r_ring_end + l_gap_o;
    intersection() { ring2d(r_ring_end, r_ring_in - 6); strip_st(s_gap_K, s_gap_A); }
    difference() {
        intersection() { ring2d(ro, r_ring_end - 0.01); strip_st(s_gap_K, s_gap_A2); }
        intersection() { ring2d(ro + 1, ro - r_gap_c); strip_st(s_gap_K + 1, -(s_gap_K - r_gap_c)); }
    }
    translate((s_gap_K - r_gap_c) * n_st + sqrt(pow(ro - r_gap_c, 2) - pow(s_gap_K - r_gap_c, 2)) * u_st)
        circle(r = r_gap_c, $fn = 48);
}
module ring_gap() {
    translate([0, 0, -1]) linear_extrude(h_gap_r + 1) ring_gap_2d();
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
    // holes 1..4: pins across the groove, 73 mm apart (dim [D])
    for (a = [a_pin_b, a_pin_b + mm2deg(73, r_pin), a_pin_a, a_pin_a + mm2deg(73, r_pin)])
        if (stiftloecher)
            rotate(a) translate([r_pin, 0, h_ring - 1]) cylinder(d = d_pin, h = 40, $fn = 24);
        else    // print version: a small conical mark in the front face of the front flange
            rotate(a) translate([r_pin, 0, w_rim - t_marke * massstab])
                cylinder(d1 = 0, d2 = d_marke * massstab * (1 + 0.02 / t_marke / massstab), h = t_marke * massstab + 0.02, $fn = 24);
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
    ring_gap();
}

// ---------------- assembly -------------------------------------------
// ---- print version: K as a separate part with a tab ----------------------
module zapfen_2d(extra) { offset(delta = -zapfen_rand * massstab + extra) lug_K_2d(); }
module anschlag_K() {         // K in its place: the lug behind the ring face (z < 0) and the tab in the ring (z > 0)
    translate([0, 0, -h_K]) linear_extrude(h_K) lug_K_2d();
    translate([0, 0, -0.01]) linear_extrude(zapfen_tiefe * massstab + 0.01) zapfen_2d(0);
}
module tasche_K() {           // pocket for the tab in the back face of the ring
    translate([0, 0, -0.01]) linear_extrude((zapfen_tiefe + spiel_tiefe) * massstab + 0.01) zapfen_2d(spiel_seite * massstab);
}
module seilscheibe(mit_K = true) {
    difference() {
        union() { body(); walls(); front_bosses(); tooth_plane(); if (mit_K) lug_K(); wedge(); }
        cuts();
        rim_gaps();
        if (!mit_K) tasche_K();
    }
}

if (part == "track") track_2d();
else if (part == "walls") walls();
else if (part == "back") difference() { union() { tooth_plane(); lug_K(); rotate_extrude() polygon([[r_ring_in, 0], [r_ring_end, 0], [r_ring_end, h_ring], [r_ring_in, h_ring]]); } rim_gaps(); recess_A2(); ring_gap(); }
else if (part == "section")
    scale(1 / massstab) difference() { seilscheibe(); translate([0, -250, -50]) cube([500, 500, 200]); }
else if (teil == "ungeteilt")
    scale(1 / massstab) seilscheibe();
else if (teil == "anschlag_K") {
    // for printing: the outer face of K (the one farthest from the disc) lies on the bed, the tab points up
    rm = (r_ring_in + r_ring_end) / 2;  am = (a_st + asin(29 / rm) + a_K_end) / 2;
    scale(1 / massstab) translate([-rm * cos(am), -rm * sin(am), h_K]) anschlag_K();
}
else if (teil == "zusammen")
    scale(1 / massstab) { seilscheibe(false); anschlag_K(); }
else
    scale(1 / massstab) seilscheibe(false);
