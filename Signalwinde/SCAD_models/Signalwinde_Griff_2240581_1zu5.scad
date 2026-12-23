// ============================================================================
// Signalwinde - Griff (Rekojesc) 2240581
// Drawing 224071 "Czesci od Nr 2240531 do Nr 2240601" (Page18.pdf)
// Stock: d40 x 177, wood (drewno)
//
// 1:5 PRINT VERSION: all dimensions below are full size (1:1) and the whole
// part is scaled by print_scale.  The counterbores at both bore ends are
// omitted (counterbores = false), leaving a straight d14.5 through bore
// (d2.9 at 1:5).
//
// Units: mm.  Turned part, axis = X, x = 0 at the spigot (ring) end.
// ============================================================================

/* [Print version] */
print_scale   = 1/5;    // 1:5
counterbores  = false;  // true = d20.5 x 7 and d18.5 x 2.5 as on the drawing

/* [Overall] */
total_len     = 177;    // overall length
d_max         = 40;     // d40 - collar and largest grip diameter

/* [Spigot for ring 2240601] */
spigot_d      = 28;     // d28 (fits ring 2240601, tube 30 x 1)
spigot_len    = 7;      // 7

/* [Bore] */
bore_d        = 14.5;   // d14.5 through bore (for liner tube 2240591, d14)
cbore1_d      = 20.5;   // d20.5 counterbore at the spigot end
cbore1_depth  = 7;      // 7
cbore2_d      = 18.5;   // d18.5 counterbore at the far end
cbore2_depth  = 2.5;    // 2.5

/* [Outer contour] */
waist_d       = 26;     // d26 at the narrowest point
r_waist       = 70;     // R70 concave arc through the waist
r_collar      = 5;      // R5 blend from the d40 collar into the R70 arc
r_grip        = 250;    // R250 convex arcs either side of the d40 grip
r_end         = 13;     // R13 rounding at the far end

// The following are not dimensioned on the drawing - SCALED from the scan
waist_x       = 44;     // position of the d26 waist (= centre of R70)
grip_flat_end = 130;    // d40 runs cylindrical up to here, then R250 falls away
r_face        = 1.5;    // small corner radius between collar face and d40

/* [Resolution] */
$fn           = 180;    // segments around the axis
arc_step      = 1.5;    // max. angular step (deg) on small contour arcs

// ---------------------------------------------------------------------------
R  = d_max/2;
rw = waist_d/2;

// centres of the contour arcs, [x, r]
c70  = [waist_x, rw + r_waist];
//  R5: tangent to the d40 line from inside and (externally) to the R70 arc
c5   = [waist_x - sqrt(pow(r_waist + r_collar, 2) - pow(c70[1] - (R - r_collar), 2)),
        R - r_collar];
//  left R250: peak at d40, (externally) tangent to the R70 arc
c250a = [waist_x + sqrt(pow(r_grip + r_waist, 2) - pow(c70[1] - (R - r_grip), 2)),
         R - r_grip];
//  right R250: peak at d40 at grip_flat_end
c250b = [grip_flat_end, R - r_grip];
//  R13: internally tangent to the right R250 arc, passing through the end
//  point (total_len, cbore2_d/2)  -> intersection of two circles
p_end = [total_len, cbore2_d/2];
function circ_isect(a, ra, b, rb) =     // returns the intersection with smaller x
    let (d = norm(b - a),
         l = (ra*ra - rb*rb + d*d)/(2*d),
         h = sqrt(ra*ra - l*l),
         m = a + l*(b - a)/d,
         n = [-(b - a)[1], (b - a)[0]]/d,
         p1 = m + h*n, p2 = m - h*n)
    p1[0] < p2[0] ? p1 : p2;
c13 = circ_isect(c250b, r_grip - r_end, p_end, r_end);

function ang(c, p) = atan2(p[1] - c[1], p[0] - c[0]);
function arc(c, r, a0, a1, step = arc_step) =
    let (n = max(2, ceil(abs(a1 - a0)/step)))
    [for (i = [0:n]) c + r*[cos(a0 + (a1 - a0)*i/n), sin(a0 + (a1 - a0)*i/n)]];

// tangent points between consecutive arcs
t_5_70    = c5    + r_collar*(c70 - c5)/norm(c70 - c5);
t_70_250  = c70   + r_waist*(c250a - c70)/norm(c250a - c70);
t_250_13  = c250b + r_grip*(c13 - c250b)/norm(c13 - c250b);

contour = concat(
    counterbores ? [[0, cbore1_d/2]] : [],
    [[0, spigot_d/2], [spigot_len, spigot_d/2]],
    arc([spigot_len + r_face, R - r_face], r_face, 180, 90, 10),      // face corner
    arc(c5,    r_collar, 90, ang(c5, t_5_70), 5),                     // R5
    arc(c70,   r_waist,  ang(c70, t_5_70), ang(c70, t_70_250)),       // R70 (concave)
    arc(c250a, r_grip,   ang(c250a, t_70_250), 90, 0.5),              // R250
    arc(c250b, r_grip,   90, ang(c250b, t_250_13), 0.5),              // R250
    arc(c13,   r_end,    ang(c13, t_250_13), ang(c13, p_end), 4),     // R13
    counterbores
      ? [[total_len - cbore2_depth, cbore2_d/2],
         [total_len - cbore2_depth, bore_d/2],
         [cbore1_depth, bore_d/2],
         [cbore1_depth, cbore1_d/2]]
      : [[total_len, bore_d/2],          // plain end face down to the bore
         [0, bore_d/2]]);

module griff_2240581() {
    scale(print_scale)
    rotate([0, 90, 0])
        rotate_extrude(convexity = 6)
            // polygon is given as [x along axis, radius]; rotate_extrude wants
            // [radius, height], and height (local z) becomes world X
            polygon([for (p = contour) [p[1], p[0]]]);
}

griff_2240581();

echo(R5_centre = c5, R70_centre = c70, R250_left_centre = c250a,
     R250_right_centre = c250b, R13_centre = c13);
echo(tangent_R5_R70 = t_5_70, tangent_R70_R250 = t_70_250,
     tangent_R250_R13 = t_250_13);
