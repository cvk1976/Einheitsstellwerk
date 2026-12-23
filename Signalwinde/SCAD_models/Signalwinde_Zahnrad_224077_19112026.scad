// ---------------------------------------------------------------
// Kolo zebate (gear) 224077  -  drawing 224111
// z1 = 8, m = 5, alpha0 = 20 deg, meshes with gear 224079 (z2 = 16)
// All dimensions in mm, from the drawing.
//
// The tooth outline is NOT a computed involute: it is traced from
// the single tooth drawn in the top view (see tooth_trace below).
// Z = gear axis, Z = 0 at the toothed end face.
// ---------------------------------------------------------------
$fn = 120;

// ---- gear data -------------------------------------------------
z_teeth = 8;
d_tip   = 47.2;     // Dg1
d_pitch = 40;       // Dp1
d_root  = 30.3;     // Ds1

// ---- axial steps (section view) --------------------------------
face_w     = 10;    // tooth width
shoulder_l = 1;     // shoulder at root diameter behind the teeth
journal_d  = 22;    // 22f8
journal_l  = 21.3;
square_af  = 16;    // square 16h8 across flats
square_dc  = 20;    // corners of the square turned to dia 20
square_l   = 8.7;
pin_d      = 7;     // dia 7 end spigot
total_l    = 46;
pin_l      = total_l - face_w - shoulder_l - journal_l - square_l;   // = 5

// ---- tooth outline traced from the drawing ---------------------
// [half-width, height above the gear axis] of the flank, in mm, as
// measured on the scan (line centres, left/right flank averaged).
tooth_trace = [
    [3.65, 16.96],
    [3.62, 18.45],
    [3.49, 19.93],   // at the pitch circle
    [3.33, 20.56],
    [3.17, 21.41],
    [2.88, 22.25],
    [2.59, 23.10],
    [2.35, 23.52],
    [2.01, 24.11],
    [1.48, 24.41],   // rounded corner into the tip
];
trace_pitch_h = 19.93;   // height of the pitch-circle crossing on the scan
trace_tip_h   = 24.43;   // height of the tooth tip on the scan

// The scan is slightly off scale (tip drawn at R24.4, dimensioned
// R23.6), so heights are rescaled to make the pitch crossing and the
// tip land on the dimensioned Dp and Dg. Widths are kept as traced.
pitch_w = 3.49;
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
        circle(d = d_tip, $fn = 240);                        // tip circle
    }
}

module gear_2d() {
    circle(d = d_root, $fn = 240);
    // one tooth sits at 12 o'clock, as drawn, aligned with a flat of the square
    for (i = [0:z_teeth-1]) rotate(i * 360 / z_teeth) tooth_2d();
}

module square_2d() {
    intersection() {
        square(square_af, center = true);
        circle(d = square_dc);
    }
}

module gear_224077() {
    z1 = face_w;
    z2 = z1 + shoulder_l;
    z3 = z2 + journal_l;
    z4 = z3 + square_l;
    linear_extrude(face_w) gear_2d();
    cylinder(d = d_root, h = z2, $fn = 240);
    translate([0, 0, z2]) cylinder(d = journal_d, h = journal_l);
    translate([0, 0, z3]) linear_extrude(square_l) square_2d();
    translate([0, 0, z4]) cylinder(d = pin_d, h = pin_l);
}

gear_224077();
