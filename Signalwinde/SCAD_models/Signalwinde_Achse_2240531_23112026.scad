// ============================================================================
// Signalwinde - Achse (Os) 2240531
// Drawing 224071 "Czesci od Nr 2240531 do Nr 2240601" (Page18.pdf)
// Stock: round bar d25 x 546, St4, PN-55/H-93200
//
// Units: mm, 1:1.  Shaft axis = X, x = 0 at the threaded end face.
// The drawing's viewing direction is -Z (keyways face the viewer, +Z).
// ============================================================================

/* [Overall] */
total_len      = 546;    // overall length
d_mid          = 24;     // d24 f8 main journal
d_end          = 20;     // d20 f8 right-hand journal
len_end        = 158;    // length of the d20 f8 journal
end_chamfer    = 1;      // 1 x 45 deg on the right-hand end

/* [Threaded end M22x1.5] */
thread_d       = 22;     // M22
thread_pitch   = 1.5;    // x1.5
thread_len     = 22;     // length up to the d24 shoulder (incl. relief groove)
relief_w       = 3;      // thread relief groove width
relief_d       = 20;     // thread relief groove diameter
show_thread    = true;   // false = plain d22 cylinder (fast preview)
thread_chamfer = 1;      // ASSUMED lead-in chamfer on the thread (not dimensioned)

/* [Slot in threaded end] */
slot_r         = 4;      // "4" = radius of the round-bottomed slot (8 wide)
slot_len       = 18.5;   // SCALED from drawing: slot runs from end face to here
slot_depth     = 4.5;    // SCALED from drawing: depth below the d22 surface

/* [Cross holes] */
hole6_d        = 6;      // d6 hole ...
hole6_x        = 82;     // ... 82 from the threaded end (axis along Y)
hole5_d        = 5;      // d5 taper-pin hole, drilled together with ring 2240331
hole5_from_end = 55.5;   // ... 55.5 from the right-hand end (axis along Y)
hole4_d        = 4;      // d4 hole ...
hole4_from_end = 7;      // ... 7 from the right-hand end (axis along Z)

/* [Keyways 6 N9] */
key_w          = 6;      // 6 N9
key_depth      = 3.5;    // from 16.5 dimension: 20 - 16.5 = 3.5
key1_offset    = 1.5;    // start of keyway 1 after the d24/d20 shoulder
                         //   (158 - 52 - 65.5 - 22 - 10 - 7 = 1.5)
key1_len       = 52;
key_gap        = 65.5;   // between keyway 1 and keyway 2
key2_len       = 22;
key2_to_hole4  = 10;     // keyway 2 end to d4 hole centre

/* [Resolution] */
$fn            = 96;
thread_fn      = 64;     // segments per turn of the modelled thread
thread_steps   = 16;     // axial samples per pitch

// ---------------------------------------------------------------------------
eps        = 0.01;
x_shoulder = total_len - len_end;                 // 388: d24 -> d20 step
x_key1     = x_shoulder + key1_offset;            // 389.5
x_key2     = x_key1 + key1_len + key_gap;         // 507
x_hole4    = total_len - hole4_from_end;          // 539
x_hole5    = total_len - hole5_from_end;          // 490.5
thr_end    = thread_len - relief_w;               // 19: end of thread proper

// ISO metric profile radius as a function of phase t (0..1 along one pitch)
function thread_r(t) =
    let (rmaj = thread_d/2,
         rmin = thread_d/2 - 0.5413*thread_pitch,   // d1 = d - 1.0825 P
         a = 4/16, b = 9/16, c = 11/16)             // root P/4, crest P/8
    t < a ? rmin :
    t < b ? rmin + (rmaj - rmin)*(t - a)/(b - a) :
    t < c ? rmaj :
            rmaj - (rmaj - rmin)*(t - c)/(1 - c);

function frac(x) = x - floor(x);

// Right-hand external thread along +Z, from z0 to z1
module thread_rod(z0, z1) {
    dz = thread_pitch/thread_steps;
    nl = ceil((z1 - z0)/dz);
    n  = thread_fn;
    pts = concat(
        [for (i = [0:nl]) for (j = [0:n-1])
            let (z = z0 + i*dz, a = 360*j/n,
                 r = thread_r(frac(z/thread_pitch - j/n)))
            [r*cos(a), r*sin(a), z]],
        [[0, 0, z0], [0, 0, z0 + nl*dz]]);
    cb = (nl + 1)*n;      // bottom centre index
    ct = cb + 1;          // top centre index
    faces = concat(
        [for (i = [0:nl-1]) for (j = [0:n-1])
            let (p0 = i*n + j, p1 = i*n + (j+1)%n,
                 p2 = (i+1)*n + (j+1)%n, p3 = (i+1)*n + j)
            each [[p0, p2, p1], [p0, p3, p2]]],
        [for (j = [0:n-1]) [cb, j, (j+1)%n]],
        [for (j = [0:n-1]) [ct, nl*n + (j+1)%n, nl*n + j]]);
    polyhedron(points = pts, faces = faces, convexity = 10);
}

// Everything below is built along +Z, then laid down along +X.
// Local frame: local z -> world X, local x -> world Z (up), local y -> world Y.
module body() {
    // threaded section 0 .. thr_end, with lead-in chamfer
    intersection() {
        if (show_thread) thread_rod(-1, thr_end + 1);
        else             translate([0, 0, -1]) cylinder(d = thread_d, h = thr_end + 2);
        union() {
            cylinder(d1 = thread_d - 2*thread_chamfer, d2 = thread_d,
                     h = thread_chamfer);
            translate([0, 0, thread_chamfer - eps])
                cylinder(d = thread_d + 1, h = thr_end - thread_chamfer + eps);
        }
    }
    // thread relief groove d20 x 3
    translate([0, 0, thr_end - eps])
        cylinder(d = relief_d, h = relief_w + 2*eps);
    // d24 f8
    translate([0, 0, thread_len])
        cylinder(d = d_mid, h = x_shoulder - thread_len);
    // d20 f8 with 1 x 45 deg end chamfer
    translate([0, 0, x_shoulder - eps])
        cylinder(d = d_end, h = len_end - end_chamfer + eps);
    translate([0, 0, total_len - end_chamfer - eps])
        cylinder(d1 = d_end, d2 = d_end - 2*end_chamfer, h = end_chamfer + eps);
}

// round-bottomed slot (R4) in the threaded end, open to the end face
module end_slot() {
    xc = thread_d/2 - slot_depth + slot_r;   // height of the R4 centre line
    hull() for (dx = [0, thread_d])
        translate([xc + dx, 0, 0]) {
            translate([0, 0, -1]) cylinder(r = slot_r, h = slot_len - slot_r + 1);
            translate([0, 0, slot_len - slot_r]) sphere(r = slot_r);
        }
}

// parallel keyway with rounded ends, cut from the +x (world +Z) side
module keyway(z_start, len, shaft_d) {
    floor_x = shaft_d/2 - key_depth;
    translate([floor_x, 0, z_start])
        rotate([0, 90, 0])
            translate([0, 0, 0])
                linear_extrude(height = key_depth + 2)
                    hull() {
                        translate([-(key_w/2), 0]) circle(d = key_w);
                        translate([-(len - key_w/2), 0]) circle(d = key_w);
                    }
}

module achse_2240531() {
    rotate([180, 0, 0])             // ... turn so features cut at local +x face world +Z
    rotate([0, 90, 0])              // lay the shaft along +X (local x -> world -Z)
    difference() {
        body();
        end_slot();
        // d6 cross hole (axis Y)
        translate([0, 0, hole6_x]) rotate([90, 0, 0])
            cylinder(d = hole6_d, h = d_mid + 2, center = true);
        // d5 taper-pin hole (axis Y) - nominal, reamed 1:50 at assembly
        translate([0, 0, x_hole5]) rotate([90, 0, 0])
            cylinder(d = hole5_d, h = d_end + 2, center = true);
        // d4 hole (axis Z in world = local x)
        translate([0, 0, x_hole4]) rotate([0, 90, 0])
            cylinder(d = hole4_d, h = d_end + 2, center = true);
        // keyways 6 N9
        keyway(x_key1, key1_len, d_end);
        keyway(x_key2, key2_len, d_end);
    }
}

achse_2240531();

// Derived check values
echo(x_shoulder = x_shoulder, x_key1 = x_key1, x_key1_end = x_key1 + key1_len,
     x_hole5 = x_hole5, x_key2 = x_key2, x_key2_end = x_key2 + key2_len,
     x_hole4 = x_hole4,
     check_10 = x_hole4 - (x_key2 + key2_len));
