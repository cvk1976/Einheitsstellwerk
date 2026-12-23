// ============================================================================
//  Part 2240021  "Łożysko" (bearing bar)
//  Drawing: Warszawskie Biuro Studiów i Projektów Budownictwa Kolejowego,
//           sheet 224021 "Części od Nr 2240021 do Nr 2240071", 1960
//  Stock:   flat bar 70 x 12, length 512, St37 (PN-55/H-93202)
//
//  Modelled from the front view, section B-B and section A-A only.
//
//  COORDINATE SYSTEM (matches the drawing's front view)
//    X : across the bar width, 0 = left edge, 70 = right edge
//    Y : through the thickness, 0 = FRONT face (the face shown in the
//        front view; all countersinks/counterbore are on this face),
//        12 = back face
//    Z : along the bar, 0 = bottom edge, 512 = top edge (tongue end).
//        Drawing dimensions are given from the TOP edge, so the helper
//        Z(zd) = L - zd converts "distance from top" into model Z.
//
//  INTERPRETATION NOTES / ASSUMPTIONS (please check)
//    * Projection assumed to be European first-angle (standard for PN
//      drawings of 1960): section B-B is placed to the right of the front
//      view => the right-hand side of B-B is the FRONT face. Consequently
//      countersinks (Ø17, Ø25) and the Ø30 counterbore are on the front
//      face and the side grooves lie 1.5 mm below the BACK face.
//      Set mirror_faces = true if the opposite convention was used.
//    * Ø5 taper pin hole, taper 1:50: small end (Ø5) taken at the left
//      tongue face (X = 15), where Ø5 is dimensioned and the taper
//      symbol points. Set taper_small_end_left = false to reverse.
//    * Side-groove end: the break-out section shows a circular run-out
//      marked "46" => modelled as R46 (disc cutter radius) ending on the
//      side face 135 mm below the shoulder (z = 165 from top).
//    * Ø14/25-90° screw holes: section shows a short cylindrical Ø25 land
//      (~1 mm) before the 90° cone; modelled with cs_land (set to 0 for a
//      plain countersink).
//    * Each Ø14/25 hole has a 4 mm wide notch at the "6 o'clock" position
//      (front view) running from the Ø14 wall to the Ø25 edge. Section B-B
//      dimensions it "8" deep with a "15°" floor: floor depth 8 mm from the
//      front face at the outer end, deepening toward the hole at 15°.
//      This is the least certain feature of the model - see notch_* params.
//    * The Ø10 hole at (X=14, z=383) carries no tolerance label on the
//      sheet; modelled as plain Ø10.
//    * M6x1 set-screw hole modelled as a plain Ø5 (tap-drill) cylinder.
//    * No edge chamfers/radii are specified on the sheet; none modelled.
// ============================================================================

$fn = 96;

// ---------------------------------------------------------------- stock ---
L = 512;      // length
W = 70;       // width
T = 12;       // thickness
eps = 0.01;

mirror_faces = false;            // swap front/back face (see notes)

// --------------------------------------------------------------- tongue ---
tongue_len = 30;                 // z 0..30 from top
tongue_x0  = 15;                 // 20 either side of the Ø22 axis (X=35)
tongue_x1  = 55;

// ---------------------------------------------- holes through thickness ---
// [X, z-from-top, diameter]
hole_8_5   = [35, 10, 8.5];      // Ø8,5 with 90° countersink to Ø17 (front)
cs17_dia   = 17;
hole_22    = [35, 35, 22];       // Ø22H9  (axis = section line A-A)
hole_10_top= [35, 60, 10];       // Ø10H7
hole_24    = [35, 255, 24];      // Ø24H9 with Ø30 x 4 counterbore (front)
cb30_dia   = 30;
cb30_depth = 4;

// Ø14 / Ø25-90° countersunk screw holes  [X, z-from-top]
cs_holes   = [[14, 323], [56, 356], [14, 443], [56, 466]];
cs_thru    = 14;
cs_dia     = 25;
cs_land    = 1.0;                // cylindrical Ø25 land before the cone

hole_10_mid= [14, 383, 10];      // Ø10 (no tolerance given)
hole_10_low= [56, 416, 10];      // Ø10H7

// Notch at each countersunk hole (6 o'clock in the front view)
notch_width       = 4;           // in X
notch_depth_outer = 8;           // depth from front face at the Ø25 edge
notch_floor_angle = 15;          // floor slope, deeper toward the hole

// ------------------------------------------------- holes along X (width) ---
pin_z      = 24;                 // Ø5 taper pin hole, from top
pin_y      = 5;                  // axis 5 mm from the front face
pin_d      = 5;
pin_taper  = 1/50;
taper_small_end_left = true;

m6_z       = 35;                 // M6x1 set-screw hole into the Ø22 bore
m6_y       = 4.5;                // axis 4.5 mm from the front face
m6_model_d = 5;                  // tap-drill diameter used for the model

// ------------------------------------------------------------ side grooves ---
groove_w     = 2;                // in Y
groove_from_back = 1.5;          // top of groove below the back face
groove_depth = 5;                // in X
groove_top_z = 30;               // open at the shoulder (from top)
groove_end_z = 165;              // run-out meets side face here (30 + 135)
groove_R     = 46;               // run-out radius

// ============================================================ helpers ===
function Z(zd) = L - zd;         // drawing "from top"  ->  model Z

// cylinder along +Y, base at y0
module ycyl(d, h, y0 = 0) {
    translate([0, y0, 0]) rotate([-90, 0, 0]) cylinder(d = d, h = h);
}
// cone along +Y, d1 at y0, d2 at y0+h
module ycone(d1, d2, h, y0 = 0) {
    translate([0, y0, 0]) rotate([-90, 0, 0]) cylinder(d1 = d1, d2 = d2, h = h);
}
// cylinder along +X from x0 to x1
module xcyl(d, x0, x1, d2 = undef) {
    translate([x0, 0, 0]) rotate([0, 90, 0])
        cylinder(d1 = d, d2 = (d2 == undef ? d : d2), h = x1 - x0);
}

// ============================================================== body ===
module stock_with_tongue() {
    difference() {
        cube([W, T, L]);
        // shoulders left and right of the tongue
        translate([-1, -1, Z(tongue_len)])
            cube([tongue_x0 + 1, T + 2, tongue_len + 2]);
        translate([tongue_x1, -1, Z(tongue_len)])
            cube([W - tongue_x1 + 1, T + 2, tongue_len + 2]);
    }
}

// ----------------------------------------------------------- Y-holes ---
module thru_hole(x, zd, d) {
    translate([x, 0, Z(zd)]) ycyl(d, T + 2, -1);
}

module hole_8_5_cs() {
    x = hole_8_5[0]; zd = hole_8_5[1]; d = hole_8_5[2];
    cs_h = (cs17_dia - d) / 2;                 // 90° => depth = Δr
    translate([x, 0, Z(zd)]) {
        ycyl(d, T + 2, -1);
        ycone(cs17_dia + 2 * eps, d, cs_h + eps, -eps);
    }
}

module hole_24_cb() {
    x = hole_24[0]; zd = hole_24[1]; d = hole_24[2];
    translate([x, 0, Z(zd)]) {
        ycyl(d, T + 2, -1);
        ycyl(cb30_dia, cb30_depth + 1, -1);
    }
}

module cs_hole(x, zd) {
    cone_h = (cs_dia - cs_thru) / 2;           // 90° countersink
    translate([x, 0, Z(zd)]) {
        ycyl(cs_thru, T + 2, -1);
        ycyl(cs_dia, cs_land + 1, -1);         // cylindrical land
        ycone(cs_dia, cs_thru, cone_h, cs_land - eps);
    }
    cs_notch(x, zd);
}

// 4 wide notch below the countersunk hole (toward the bottom of the bar,
// i.e. -Z in the model). Profile in the (Y, Zrel) plane, extruded in X.
module cs_notch(x, zd) {
    r_in  = cs_thru / 2;                       // 7
    r_out = cs_dia / 2;                        // 12.5
    t     = tan(notch_floor_angle);
    y_out = notch_depth_outer;                 // floor at the outer end
    y_in  = y_out + (r_out - r_in + 1) * t;    // floor 1 mm into the hole
    pts = [
        [-1,     -(r_out)],                    // outer end wall, outside face
        [-1,     -(r_in - 1)],                 // inside the Ø14 hole
        [ y_in,  -(r_in - 1)],
        [ y_out, -(r_out)]
    ];
    translate([x - notch_width / 2, 0, Z(zd)])
        rotate([90, 0, 90]) linear_extrude(notch_width) polygon(pts);
}

// ----------------------------------------------------------- X-holes ---
module taper_pin_hole() {
    len  = tongue_x1 - tongue_x0;
    d_small = pin_d;
    d_big   = pin_d + len * pin_taper;
    x0 = tongue_x0 - 1;  x1 = tongue_x1 + 1;
    dd = pin_taper;                            // diameter change per mm
    translate([0, pin_y, Z(pin_z)])
        if (taper_small_end_left)
            xcyl(d_small - dd, x0, x1, d_big + dd);
        else
            xcyl(d_big + dd, x0, x1, d_small - dd);
}

module m6_hole() {
    translate([0, m6_y, Z(m6_z)])
        xcyl(m6_model_d, hole_22[0], W + 1);   // from bore axis to right face
}

// -------------------------------------------------------- side grooves ---
// 2D outline (X,Z) of one groove as seen in the front view: a straight
// slot from the shoulder down to the cutter-centre height, plus the R46
// cutter circle giving the run-out that reaches the side face at
// groove_end_z.
module groove_outline(right = true) {
    x_face   = right ? W : 0;
    x_bottom = right ? W - groove_depth : groove_depth;
    x_center = right ? x_bottom + groove_R : x_bottom - groove_R;
    dz = sqrt(groove_R * groove_R - (groove_R - groove_depth) * (groove_R - groove_depth));
    z_c = Z(groove_end_z) + dz;                // cutter centre height
    union() {
        // straight part, open at the shoulder (1 mm overshoot outside the bar)
        translate([min(x_bottom, x_face) - (right ? 0 : 1), z_c])
            square([groove_depth + 1, Z(groove_top_z) - z_c + 1]);
        // run-out circle (cutter radius); only the part inside the bar cuts
        translate([x_center, z_c]) circle(r = groove_R, $fn = 360);
    }
}

module side_groove(right = true) {
    y_top = T - groove_from_back;              // 10.5
    translate([0, y_top, 0]) rotate([90, 0, 0])
        linear_extrude(groove_w) groove_outline(right);
}

// ============================================================== part ===
module part_2240021() {
    difference() {
        stock_with_tongue();

        // through holes on the Ø22 axis (X = 35)
        hole_8_5_cs();
        thru_hole(hole_22[0],     hole_22[1],     hole_22[2]);
        thru_hole(hole_10_top[0], hole_10_top[1], hole_10_top[2]);
        hole_24_cb();

        // lower hole pattern
        for (h = cs_holes) cs_hole(h[0], h[1]);
        thru_hole(hole_10_mid[0], hole_10_mid[1], hole_10_mid[2]);
        thru_hole(hole_10_low[0], hole_10_low[1], hole_10_low[2]);

        // cross holes
        taper_pin_hole();
        m6_hole();

        // longitudinal side grooves
        side_groove(true);
        side_groove(false);
    }
}

// Set render_part = false in a file that `include`s this one to use the
// modules without instantiating the part (e.g. for section checks).
render_part = true;

if (render_part) {
    if (mirror_faces)
        translate([0, T, 0]) mirror([0, 1, 0]) part_2240021();
    else
        part_2240021();
}
