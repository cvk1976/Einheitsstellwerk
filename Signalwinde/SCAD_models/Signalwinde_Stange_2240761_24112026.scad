// ---------------------------------------------------------------
// Lacznik (link) 2240761  -  drawing 224111
// Flat bar 18 x 8, stock length 218, St37 (PN-55/H-93202)
//
// A flat bar with an eye at each end, bent 30 deg and twisted 90 deg.
//
// Coordinates (mm), matching the two views of the drawing:
//   upper view of the drawing = front view  (x to the right, z up)
//   lower view of the drawing = top view    (x to the right, y up on the sheet)
// Origin = centre of the left eye, on the mid-plane of the bar.
// ---------------------------------------------------------------

/* [Bar] */
bar_w      = 18;    // bar width
bar_t      = 8;     // bar thickness
hole_d     = 10;    // both holes, 10H9
eye_r      = 9;     // R9 around both holes

/* [Left arm - lies flat in the top view] */
plan_angle = 30;    // angle of the arm in the top view
arm_len    = 134;   // left hole -> twist point, as dimensioned in the top view
flat_len   = 30;    // hole axis -> bend, measured along x (front view)
rise_angle = 30;    // rise of the arm as seen in the front view
bend_r     = 8;     // bend radius on the neutral line (not dimensioned)

/* [Twist] */
twist_len  = 16;    // length of the 90 deg twist zone (not dimensioned)
twist_dir  = 1;     // 1 or -1: sense of the twist (not readable from the scan)
twist_steps = 32;

/* [Right arm - lies flat in the front view] */
right_len  = 65;    // twist point -> right hole axis
hook_r     = 18;    // R18 at the right end
hole_drop  = 2.5;   // right hole centre below the lower bar edge

$fn = 96;
eps = 0.01;

// ---------------- derived values --------------------------------
// The arm runs at plan_angle in the top view and is bent across its
// width.  For the bend to show as rise_angle in the front view the
// true bend angle is:
beta   = atan(tan(rise_angle) * cos(plan_angle));          // 26.57 deg
Xb     = flat_len / cos(plan_angle);                       // bend point along the arm
rise   = (arm_len - Xb) * tan(beta);                       // z of the right arm centre line
tl     = bend_r * tan(beta / 2);                           // tangent length of the bend
a2     = twist_len / 2;

// twist point (intersection of the centre lines), global
B  = [arm_len * cos(plan_angle), arm_len * sin(plan_angle), rise];
z0 = rise - bar_w / 2;                                     // lower edge of the right arm
xc = B[0] + right_len - eye_r;                             // centre of R18

// ---------------- small matrix helpers --------------------------
function Rx(a) = [[1, 0, 0], [0, cos(a), -sin(a)], [0, sin(a), cos(a)]];
function Ry(a) = [[cos(a), 0, sin(a)], [0, 1, 0], [-sin(a), 0, cos(a)]];
function Rz(a) = [[cos(a), -sin(a), 0], [sin(a), cos(a), 0], [0, 0, 1]];
function T3(m) = [for (i = [0:2]) [for (j = [0:2]) m[j][i]]];
function M4(m) = [concat(m[0], [0]), concat(m[1], [0]), concat(m[2], [0]), [0, 0, 0, 1]];
function smooth(s) = s * s * (3 - 2 * s);

// section frames: columns = bar direction, width direction, thickness direction
F0 = Rz(plan_angle) * Ry(-beta);      // end of the inclined left arm
F1 = Rx(90 * twist_dir);              // start of the right arm
Rrel = F1 * T3(F0);
tw_ang  = acos((Rrel[0][0] + Rrel[1][1] + Rrel[2][2] - 1) / 2);
tw_axis = [Rrel[2][1] - Rrel[1][2], Rrel[0][2] - Rrel[2][0], Rrel[1][0] - Rrel[0][1]];

t0 = F0 * [1, 0, 0];
P0 = B - a2 * t0;                     // twist starts here
P1 = B + [a2, 0, 0];                  // twist ends here
function bez(s) = (1 - s) * (1 - s) * P0 + 2 * s * (1 - s) * B + s * s * P1;

// ---------------- parts -----------------------------------------
// side profile of the left arm in its own plane (X along arm, Z up)
function arm_centre() = concat(
    [[0, 0, 0]],
    [for (i = [0:12]) let (a = beta * i / 12)
        [Xb - tl + bend_r * sin(a), bend_r * (1 - cos(a)), a]],
    [[arm_len - a2 * cos(beta), rise - a2 * sin(beta), beta]]
);

module arm_profile() {
    c = arm_centre();
    n = len(c);
    polygon(concat(
        [for (i = [0:n-1])    [c[i][0] + bar_t/2 * sin(c[i][2]), c[i][1] - bar_t/2 * cos(c[i][2])]],
        [for (i = [n-1:-1:0]) [c[i][0] - bar_t/2 * sin(c[i][2]), c[i][1] + bar_t/2 * cos(c[i][2])]]
    ));
}

module left_arm() {
    rotate([0, 0, plan_angle]) {
        translate([0, bar_w/2, 0]) rotate([90, 0, 0])
            linear_extrude(height = bar_w) arm_profile();
        cylinder(r = eye_r, h = bar_t, center = true);      // R9 end
    }
}

module twist_section(s) {
    translate(bez(s))
        rotate(a = tw_ang * smooth(s), v = tw_axis)
            multmatrix(M4(F0))
                cube([eps, bar_w, bar_t], center = true);
}

module twist() {
    for (i = [0:twist_steps-1])
        hull() {
            twist_section(i / twist_steps);
            twist_section((i + 1) / twist_steps);
        }
}

// outline of the right arm as seen in the front view (x, z)
module right_outline() {
    translate([P1[0], z0]) square([xc - P1[0], bar_w]);
    translate([xc, z0]) intersection() {                    // R18 quarter round
        circle(r = hook_r);
        square([hook_r, hook_r]);
    }
    hull() {                                                // R9 eye, dropped 2.5
        translate([xc + eye_r, z0]) circle(r = eye_r);
        translate([xc + eye_r, z0 - hole_drop]) circle(r = eye_r);
    }
}

module right_arm() {
    translate([0, B[1] + bar_t/2, 0]) rotate([90, 0, 0])
        linear_extrude(height = bar_t) right_outline();
}

module lacznik_2240761() {
    difference() {
        union() {
            left_arm();
            twist();
            right_arm();
        }
        // left hole, axis along z
        cylinder(d = hole_d, h = bar_t + 2, center = true);
        // right hole, axis along y
        translate([xc + eye_r, B[1], z0 - hole_drop]) rotate([90, 0, 0])
            cylinder(d = hole_d, h = bar_t + 2, center = true);
    }
}

lacznik_2240761();

echo(bend_angle = beta, rise = rise, twist_point = B,
     right_hole = [xc + eye_r, B[1], z0 - hole_drop]);
echo(developed_length = eye_r + (Xb - tl) + bend_r * beta * PI / 180
     + (arm_len - Xb) / cos(beta) - tl + right_len + eye_r);
