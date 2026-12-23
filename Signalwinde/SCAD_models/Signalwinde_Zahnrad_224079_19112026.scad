// ---------------------------------------------------------------
// Kolo zebate (gear) 224079  -  drawing 224111
// z2 = 16, m = 5, alpha0 = 20 deg, meshes with gear 224077 (z1 = 8)
// All dimensions in mm, from the drawing.
//
// The tooth outline is NOT a computed involute: it is traced from
// the single tooth drawn in the top view (see tooth_trace below).
// Z = gear axis; X/Y as in the top view (traced tooth and M8 hole
// at 12 o'clock, dia 10H7 hole at 6 o'clock).
// ---------------------------------------------------------------
$fn = 120;

// ---- gear data -------------------------------------------------
z_teeth = 16;
d_tip   = 87.2;     // Dg2
d_pitch = 80;       // Dp2
d_root  = 70.3;     // Ds2
face_w  = 11;       // gear width

// ---- holes -----------------------------------------------------
bore_d    = 22;     // 22H9
hole_off  = 25;     // both small holes sit 25 from the centre
m8_drill  = 6.8;    // M8 threaded hole, modelled as its tap drill (thread not modelled)
pin_d     = 10;     // dia 10H7

// ---- tooth outline traced from the drawing ---------------------
// [half-width, height above the gear axis] of the flank, in mm, as
// measured on the scan (line centres, left/right flank averaged).
tooth_trace = [
    [3.99, 36.72],
    [3.99, 38.37],
    [3.86, 39.20],
    [3.73, 40.03],   // at the pitch circle
    [3.58, 40.86],
    [3.45, 41.27],
    [3.39, 41.69],
    [3.32, 42.10],
    [3.21, 42.52],
    [2.95, 42.93],
    [2.82, 43.35],
    [2.69, 43.55],   // corner into the flat tip
];
trace_pitch_h = 40.03;   // height of the pitch-circle crossing on the scan
trace_tip_h   = 43.55;   // height of the tooth tip on the scan

// Heights are rescaled so the pitch crossing and the tip land exactly
// on the dimensioned Dp and Dg (the correction here is < 0.2 mm).
// Widths are kept as traced.
pitch_w = 3.73;
pitch_h = sqrt(pow(d_pitch/2, 2) - pow(pitch_w, 2));
function fit_h(h) = h <= trace_pitch_h
    ? h * pitch_h / trace_pitch_h
    : pitch_h + (h - trace_pitch_h) * (d_tip/2 - pitch_h) / (trace_tip_h - trace_pitch_h);

flank = [for (p = tooth_trace) [p[0], fit_h(p[1])]];
n_fl  = len(flank);

module tooth_2d() {
    intersection() {
        polygon(concat(
            [[tooth_trace[0][0], d_root/2 - 2]],            // parallel flank down into the root
            flank,
            [[0, d_tip/2 + 1]],
            [for (i = [n_fl-1:-1:0]) [-flank[i][0], flank[i][1]]],
            [[-tooth_trace[0][0], d_root/2 - 2]]
        ));
        circle(d = d_tip, $fn = 360);                        // tip circle
    }
}

module gear_2d() {
    circle(d = d_root, $fn = 360);
    for (i = [0:z_teeth-1]) rotate(i * 360 / z_teeth) tooth_2d();
}

module gear_224079() {
    difference() {
        linear_extrude(face_w) gear_2d();
        translate([0, 0, -1]) {
            cylinder(d = bore_d, h = face_w + 2);
            translate([0,  hole_off, 0]) cylinder(d = m8_drill, h = face_w + 2);
            translate([0, -hole_off, 0]) cylinder(d = pin_d,    h = face_w + 2);
        }
    }
}

gear_224079();
