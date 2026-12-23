// ---------------------------------------------------------------
// Kolo zebate stozkowe (bevel gear) 224082  -  drawing 224111
// zs = 8, mc = 8 (module at the large end), alpha0 = 20 deg,
// shaft angle 90 deg. All dimensions in mm, from the drawing.
//
// The tooth outline is NOT a computed involute: the large-end
// profile is traced from the tooth drawn in the axial view
// (see tooth_trace below) and tapered straight to the cone apex.
//
// Z = gear axis, Z = 0 at the small-end face, Z = 54 at the back
// face. One tooth and the keyway are at +Y (12 o'clock), as drawn.
// ---------------------------------------------------------------
$fn = 120;

// ---- gear data -------------------------------------------------
z_teeth    = 8;
d_pitch    = 64;                 // Dps, large end
d_tip      = 76;                 // Dgs, large end
cone_dist  = 139.8;              // apex to large end, along the pitch cone
face_w     = 50;                 // tooth length along the pitch cone
whole_dep  = 15;                 // tooth depth at the large end, along the back cone
pitch_ang  = asin((d_pitch/2) / cone_dist);   // = 13 deg 14' (drawing: 26 deg 28' included)

// ---- body ------------------------------------------------------
length     = 54;
d_back     = 38;                 // dia where the back cone meets the back face
d_nose     = 28.5;               // dia at the small-end face
bore_d     = 20;                 // 20H9
key_w      = 6;                  // 6N9 keyway
key_top    = 22.5;               // far side of bore to keyway bottom

// ---- derived cone geometry (z measured from the apex) ----------
sa = sin(pitch_ang);  ca = cos(pitch_ang);
k_small   = (cone_dist - face_w) / cone_dist;       // small end / large end
z_pitch   = cone_dist * ca;                          // pitch point, large end
addendum  = (d_tip - d_pitch) / 2 / ca;              // along the back cone
dedendum  = whole_dep - addendum;
r_root    = d_pitch/2 - dedendum * ca;               // root radius, large end
z_root    = z_pitch + dedendum * sa;
z_back    = z_pitch + (d_pitch/2 - d_back/2) / ca * sa;   // back face
z_front   = z_back - length;                         // small-end face
// back cone: axial position (from apex) of a point at radius r
function z_bc(r) = z_pitch - (r - d_pitch/2) * sa / ca;

// ---- tooth outline traced from the drawing ---------------------
// Large-end profile as seen in the axial view: [half-width, radial
// height above the axis] in mm, measured on the scan (line centres,
// left/right flank averaged), from the large-end root up to the tip.
tooth_trace = [
    [5.70, 23.40],   // large-end root
    [5.69, 24.33],
    [6.00, 25.57],
    [6.16, 26.81],
    [6.16, 29.92],
    [6.06, 31.16],
    [5.90, 31.78],   // about the pitch circle
    [5.69, 32.40],
    [5.43, 33.02],
    [5.33, 33.64],
    [5.05, 34.27],
    [4.89, 34.89],
    [4.50, 35.51],
    [4.24, 36.13],
    [3.78, 36.75],
    [3.20, 38.00],   // tip corner
];
base_h = 19;         // the tooth is run this deep into the body for a clean union

// The raw trace is quantised to scan pixels (about 0.1 mm), which
// shows up as small steps on the flanks. The model therefore uses a
// smooth 4th-order least-squares curve through the traced points,
// half-width as a function of height; it stays within 0.10 mm of
// every traced point.
flank_fit = [1.50120851e-04, -1.88175842e-02, 8.44838535e-01, -1.61901623e+01, 1.18000591e+02];
function fit_w(h) = (((flank_fit[0] * h + flank_fit[1]) * h + flank_fit[2]) * h + flank_fit[3]) * h + flank_fit[4];
flank_steps = 48;    // facets along one flank
h_root_tr = tooth_trace[0][1];
h_tip_tr  = tooth_trace[len(tooth_trace) - 1][1];
flank = [for (i = [0:flank_steps])
    let(h = h_root_tr + (h_tip_tr - h_root_tr) * i / flank_steps) [fit_w(h), h]];

// full closed loop of the large-end profile, in the axial view
half  = concat([[flank[0][0], base_h]], flank);
n_h   = len(half);
loop2 = concat(half, [for (i = [n_h-1:-1:0]) [-half[i][0], half[i][1]]]);
n     = len(loop2);

// 3D point on the back cone for an axial-view point p (z from apex);
// points below the root are pulled 1 mm into the body
function on_back(p) = let(r = norm(p))
    [p[0], p[1], z_bc(max(r, r_root)) - (p[1] < r_root - 0.01 ? 1 : 0)];

large = [for (p = loop2) on_back(p)];
small = [for (q = large) k_small * q];          // straight taper to the apex
cl = [0, base_h + 5, z_bc(base_h + 5) - 1];     // cap fan centres
cs = k_small * [0, base_h + 5, z_bc(base_h + 5)];

module tooth() {
    polyhedron(
        points = concat(large, small, [cl, cs]),
        faces  = concat(
            [for (i = [0:n-1]) each [[i, (i+1) % n, n + (i+1) % n], [i, n + (i+1) % n, n + i]]],   // flanks, tip, base
            [for (i = [0:n-1]) [2*n, (i+1) % n, i]],                    // large-end cap
            [for (i = [0:n-1]) [2*n + 1, n + i, n + (i+1) % n]]         // small-end cap
        ),
        convexity = 4
    );
}

// root-cone body, revolved: [radius, z from apex]
module body() {
    rs = k_small * r_root;  zs = k_small * z_root;       // small-end root point
    z_n = zs + (rs - d_nose/2) * sa / ca;                // front cone reaches the nose dia
    rotate_extrude($fn = 240) polygon([
        [0, z_front], [d_nose/2, z_front], [d_nose/2, z_n],
        [rs, zs], [r_root, z_root], [d_back/2, z_back], [0, z_back]
    ]);
}

module gear_224082() {
    translate([0, 0, -z_front]) difference() {
        union() {
            body();
            for (i = [0:z_teeth-1]) rotate(i * 360 / z_teeth) tooth();
        }
        translate([0, 0, z_front - 1]) {
            cylinder(d = bore_d, h = length + 2);
            // keyway toward the 12 o'clock tooth
            translate([-key_w/2, 0, 0]) cube([key_w, key_top - bore_d/2, length + 2]);
        }
    }
}

gear_224082();
