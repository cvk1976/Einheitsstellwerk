// ============================================================================
//  Kolo zebate (spur gear)  -  part no. 2240681
//  Source: drawing 224091 "Czesci od Nr 2240671 do Nr 2240681",
//          Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego
//          (sheet "Page20.pdf", lower-left detail: top view + section)
//
//  Values read from the drawing
//    z3  = 11            number of teeth  (only one tooth is drawn)
//    m   = 6             module
//    a0  = 20 deg        pressure angle
//    Dg3 = 75.9          tip (addendum) diameter   "Dg3 = 75,9"
//    Dp3 = 66            pitch diameter            "Dp3 = 66"
//    Ds3 = 53.1          root diameter             "Ds3 = 53,1"
//    square bore 16 H9   (flats parallel to the drawing axes)
//    recess  d31 x 1.5   shallow counterbore on one face
//    thickness 10
//    stock: d80 x 10, steel St4, PN-55/H-93200
//    meshes with internal gear Z4 (Z4 = 31, m = 6) of part 2240671
//
//  Tooth profile options  (set `profile` below, or  -D 'profile="drawing"')
//    "involute"  20 deg involute, tooth thickness pi*m/2 on the pitch circle,
//                root fillet. The only option that actually meshes with the
//                involute internal gear Z4. Knobs: alpha, x (profile shift).
//                Note: x = -0.175 reproduces Dg3 = 75.9 exactly and gives the
//                ~8.7 mm pitch-circle thickness measured on the scan.
//    "drawing"   piecewise-straight flank traced from the scanned tooth:
//                flat tip land ~6 mm with rounded corners, steeper chamfer
//                zone under the tip, ~13 deg flank, near-radial stem, sharp
//                root corners. Closest look to the sheet; not a meshing form.
//    "straight"  plain trapezoid: straight flanks from a 6 mm tip land to a
//                10.4 mm root width, rounded tip corners, sharp root. The
//                classic drafting-shorthand tooth.
//    "cycloid"   historical cycloidal tooth: epicycloid face above the pitch
//                circle, hypocycloid flank below. With the rolling-circle
//                radius = Dp3/4 the dedendum flank is exactly radial, giving
//                the old "clock pinion" look (round head, straight stem).
//                Meshes only with a cycloidal mate.
//
//  Common modelling notes
//    * The three diameters from the drawing are used as-is for every profile.
//    * Orientation: gear axis = Z, one tooth centred on +Y (as drawn),
//      bottom face on z = 0, recess on the top face (z = thickness).
//    * All dimensions in millimetres.
// ============================================================================

profile = "drawing";    // ["involute", "drawing", "straight", "cycloid"]  -- "drawing" = tooth as drawn on the sheet

// ---- gear data (from drawing) ---------------------------------------------
z         = 11;      // teeth
m         = 6;       // module
d_tip     = 75.9;    // Dg3
d_pitch   = 66;      // Dp3  (= m*z)
d_root    = 53.1;    // Ds3

// ---- body -------------------------------------------------------------------
thickness   = 10;    // face width
bore_square = 16;    // square hole, 16 H9 (nominal)
recess_d    = 31;    // counterbore diameter on top face
recess_h    = 1.5;   // counterbore depth

// ---- "involute" parameters ----------------------------------------------------
alpha       = 20;    // pressure angle [deg]  (14.5 gives a more upright, older look)
x           = 0;     // profile shift coefficient (not stated on drawing; try -0.175)
inv_fillet  = 1.5;   // root fillet radius [mm]

// ---- "drawing" parameters: [radius, half tooth width] knots, tip -> root -----
//      measured on the scan (approx. +-0.3 mm); straight segments between knots
drw_knots   = [ [37.95, 2.95],    // tip land  (~5.9 mm wide)
                [35.5,  3.70],    // end of the chamfer zone under the tip
                [30.0,  5.00],    // end of the ~13 deg flank
                [26.55, 5.15] ];  // root, near-radial stem (~10.3 mm wide)
drw_tip_round = 1.0;              // tip corner radius
drw_fillet    = 0;                // root fillet (0 = sharp corner, as drawn)

// ---- "straight" parameters -----------------------------------------------------
st_tip_w      = 6.0;              // tip land width
st_root_w     = 10.4;             // tooth width at the root circle
st_tip_round  = 1.0;              // tip corner radius
st_fillet     = 0;                // root fillet (0 = sharp)

// ---- "cycloid" parameters --------------------------------------------------------
cyc_rc_add    = d_pitch / 4;      // rolling circle for the epicycloid face (addendum)
cyc_rc_ded    = d_pitch / 4;      // rolling circle for the hypocycloid flank; = Dp/4 -> radial
cyc_s_pitch   = PI * m / 2;       // tooth thickness on the pitch circle
cyc_fillet    = 0.5;              // small root fillet

// ---- modelling parameters ----------------------------------------------------------
flank_steps   = 24;   // points per curved flank
tip_steps     = 6;    // points along the tip land
$fn           = 360;  // resolution of circles / cylinders

// ---- derived values ----------------------------------------------------------------
r_tip   = d_tip / 2;
r_pitch = d_pitch / 2;
r_root  = d_root / 2;
overlap = 0.5;        // teeth dip this far below the root circle for a clean union

// polar -> cartesian, tooth centred on +Y (angle measured from +Y, clockwise +)
function pt(r, a) = [r * sin(a), r * cos(a)];

// ============================================================================
//  Profile 1: involute
// ============================================================================
r_base    = r_pitch * cos(alpha);
function inv(a) = tan(a) - a * PI / 180;                 // involute function (deg in, rad out)
function alpha_at(r) = acos(r_base / r);                 // pressure angle at radius r >= r_base
psi_pitch = (m * (PI / 2 + 2 * x * tan(alpha))) / (2 * r_pitch) * 180 / PI;   // half thickness angle on pitch circle
function psi_inv(r) = psi_pitch + (inv(alpha) - inv(alpha_at(r))) * 180 / PI;  // half angle at r >= r_base
psi_base  = psi_pitch + inv(alpha) * 180 / PI;           // half angle on the base circle

module tooth_involute() {
    r_lo = max(r_base, r_root);
    r_in = r_root - overlap;
    right = [ for (i = [0 : flank_steps]) let (r = r_lo + (r_tip - r_lo) * i / flank_steps) pt(r,  psi_inv(r)) ];
    tip   = [ for (i = [1 : tip_steps - 1]) let (a = psi_inv(r_tip) * (1 - 2 * i / tip_steps)) pt(r_tip, a) ];
    left  = [ for (i = [flank_steps : -1 : 0]) let (r = r_lo + (r_tip - r_lo) * i / flank_steps) pt(r, -psi_inv(r)) ];
    a_foot = (r_base > r_root) ? psi_base : psi_inv(r_root);   // radial flank below the base circle
    polygon(concat([pt(r_in, a_foot)], right, tip, left, [pt(r_in, -a_foot)]));
}

// ============================================================================
//  Profiles 2 + 3: straight-segment flanks from [radius, half width] knots
// ============================================================================
function knot_pt(k, sgn) = [sgn * k[1], sqrt(k[0] * k[0] - k[1] * k[1])];

module tooth_from_knots(knots, tip_round) {
    n   = len(knots);
    bot = knots[n - 1];
    y_foot = sqrt(bot[0] * bot[0] - bot[1] * bot[1]) - overlap;
    right = [ for (i = [n - 1 : -1 : 0]) knot_pt(knots[i],  1) ];
    left  = [ for (i = [0 : n - 1])      knot_pt(knots[i], -1) ];
    // tip land follows the tip circle (not a straight chord)
    top   = knots[0];
    a_tip = asin(top[1] / top[0]);
    land  = [ for (i = [1 : tip_steps - 1]) pt(top[0], a_tip * (1 - 2 * i / tip_steps)) ];
    poly  = concat([[ bot[1], y_foot]], right, land, left, [[-bot[1], y_foot]]);
    if (tip_round > 0)
        offset(r = tip_round) offset(delta = -tip_round) polygon(poly);   // rounds convex corners only
    else
        polygon(poly);
}

st_knots = [ [r_tip, st_tip_w / 2], [r_root, st_root_w / 2] ];

// ============================================================================
//  Profile 4: cycloid
// ============================================================================
// epicycloid traced by a point of a circle (radius rc) rolling outside a circle of radius R,
// hypocycloid for a circle rolling inside; u = angle of the rolling-circle centre [deg].
function epi_pt (R, rc, u) = [(R + rc) * cos(u) - rc * cos((R + rc) / rc * u),
                              (R + rc) * sin(u) - rc * sin((R + rc) / rc * u)];
function hypo_pt(R, rc, u) = [(R - rc) * cos(u) + rc * cos((R - rc) / rc * u),
                              (R - rc) * sin(u) - rc * sin((R - rc) / rc * u)];
// centre angle u at which the traced point reaches radius r
function epi_u_at (R, rc, r) = (rc / R) * acos(((R + rc) * (R + rc) + rc * rc - r * r) / (2 * rc * (R + rc)));
function hypo_u_at(R, rc, r) = (rc / R) * acos((r * r - (R - rc) * (R - rc) - rc * rc) / (2 * rc * (R - rc)));
function ang(p) = atan2(p[1], p[0]);

psi_cyc_pitch = cyc_s_pitch / (2 * r_pitch) * 180 / PI;
// half tooth angle at radius r
function psi_cyc(r) = (r >= r_pitch)
    ? psi_cyc_pitch - ang(epi_pt (r_pitch, cyc_rc_add, epi_u_at (r_pitch, cyc_rc_add, r)))
    : psi_cyc_pitch - ang(hypo_pt(r_pitch, cyc_rc_ded, hypo_u_at(r_pitch, cyc_rc_ded, r)));

module tooth_cycloid() {
    r_in = r_root - overlap;
    ded   = [ for (i = [0 : flank_steps]) let (r = r_root  + (r_pitch - r_root) * i / flank_steps) pt(r,  psi_cyc(r)) ];
    add   = [ for (i = [1 : flank_steps]) let (r = r_pitch + (r_tip - r_pitch)  * i / flank_steps) pt(r,  psi_cyc(r)) ];
    tip   = [ for (i = [1 : tip_steps - 1]) let (a = psi_cyc(r_tip) * (1 - 2 * i / tip_steps)) pt(r_tip, a) ];
    addl  = [ for (i = [flank_steps : -1 : 1]) let (r = r_pitch + (r_tip - r_pitch)  * i / flank_steps) pt(r, -psi_cyc(r)) ];
    dedl  = [ for (i = [flank_steps : -1 : 0]) let (r = r_root  + (r_pitch - r_root) * i / flank_steps) pt(r, -psi_cyc(r)) ];
    polygon(concat([pt(r_in, psi_cyc(r_root))], ded, add, tip, addl, dedl, [pt(r_in, -psi_cyc(r_root))]));
}

// ============================================================================
//  Assembly
// ============================================================================
module tooth2d() {
    if (profile == "involute")      tooth_involute();
    else if (profile == "drawing")  tooth_from_knots(drw_knots, drw_tip_round);
    else if (profile == "straight") tooth_from_knots(st_knots, st_tip_round);
    else if (profile == "cycloid")  tooth_cycloid();
    else assert(false, str("unknown profile: ", profile));
}

root_fillet = (profile == "involute") ? inv_fillet
            : (profile == "drawing")  ? drw_fillet
            : (profile == "straight") ? st_fillet
            : cyc_fillet;

module gear2d() {
    // "closing" offset fills concave corners -> root fillets; convex corners come back sharp
    offset(r = -root_fillet) offset(r = root_fillet)
    union() {
        circle(r = r_root);
        for (i = [0 : z - 1]) rotate(-i * 360 / z) tooth2d();
    }
}

module kolo_zebate_2240681() {
    difference() {
        linear_extrude(height = thickness) gear2d();

        // square bore 16 H9, through
        translate([0, 0, -1])
            linear_extrude(height = thickness + 2)
                square(bore_square, center = true);

        // shallow recess d31 x 1.5 on the top face
        translate([0, 0, thickness - recess_h])
            cylinder(d = recess_d, h = recess_h + 1);
    }
}

kolo_zebate_2240681();

// ---- sanity output --------------------------------------------------------------
echo(str("2240681 profile=", profile, "  z=", z, " m=", m,
         "  d_tip=", d_tip, " d_pitch=", d_pitch, " d_root=", d_root,
         (profile == "involute")
            ? str("  alpha=", alpha, " x=", x, " d_base=", 2 * r_base,
                  "  s_pitch=", 2 * r_pitch * psi_pitch * PI / 180,
                  "  tip land=", 2 * r_tip * psi_inv(r_tip) * PI / 180)
            : (profile == "cycloid")
            ? str("  rc_add=", cyc_rc_add, " rc_ded=", cyc_rc_ded,
                  "  s_pitch=", cyc_s_pitch,
                  "  tip land=", 2 * r_tip * psi_cyc(r_tip) * PI / 180,
                  "  root width=", 2 * r_root * psi_cyc(r_root) * PI / 180)
            : ""));
