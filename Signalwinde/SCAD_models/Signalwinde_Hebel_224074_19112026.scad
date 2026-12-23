// ---------------------------------------------------------------
// Dzwignia (lever) 224074  -  drawing 224111, forging St 2
// All dimensions in mm, taken from the drawing unless marked (est.)
//
// Modelling frame: X/Y = the plan view exactly as drawn (hub bore at
// the origin), Z = depth measured DOWN from the top face of the hub.
// The plan is a first-angle view from below, so this frame is
// right-handed. The last line flips the part so +Z is "up" as in the
// front view.
// ---------------------------------------------------------------
$fn = 96;
eps = 0.01;

// ---- hub -------------------------------------------------------
hub_bore   = 24;    // 24H9
hub_d_top  = 48;    // dia 48 collar
hub_d_low  = 42;    // dia 42 boss
hub_len    = 32;    // total hub length (section B-B)
collar_len = 14;    // dia 48 part: 2 + 8 + 4

// ---- web / plate -----------------------------------------------
web_top = 2;        // hub stands 2 proud of the web
web_t   = 8;        // web thickness
web_bot = web_top + web_t;

// ---- lobe with the dia 8 hole ----------------------------------
lobe_r   = 36;
lobe_bot = collar_len;      // flush with the dia 48 collar
pin8_pos = [-26, -12];
pin8_d   = 8;

// ---- left (cranked) arm and end eye ----------------------------
flat_len   = 52;    // flat run from hub centre to first bend
bend_len   = 40;    // horizontal length of the sloped run
eye_top    = 38;    // depth of eye-block top face
eye_axis   = 63;    // depth of the 20H9 bore axis
eye_r      = 19;
eye_bore   = 20;    // 20H9
eye_len    = 35;
eye_w      = 40;
eye_x1     = -107;  // (est., scaled) hub-side face of eye block
eye_x0     = eye_x1 - eye_len;
// bend radii (est., scaled from the front view - not dimensioned)
bend_r_hub_top = 1.5;   // bend next to hub, hub-top side (outside of bend)
bend_r_hub_bot = 6;     // bend next to hub, underside (inside of bend)
bend_r_eye_top = 4;     // bend next to eye, hub-top side (inside of bend)
bend_r_eye_bot = 6;     // bend next to eye, underside (outside of bend)

// ---- right (sector) arm ----------------------------------------
edge_ang   = 6.5;   // (est., scaled) flare of arm edges off the hub
r_out      = 146;   // outer radius of sector arm, up to the outer step
r_out_end  = 143;   // outer radius of the slimmer horn end
step_y     = 59;    // height of the 146 -> 143 step
r_in_end   = 117;   // inner radius of the slimmer horn end
r_in       = 114;   // (assumed: 117 - 3) inner radius below the inner step
step_in_y  = 46;    // height of the 114 -> 117 step
face_r     = 185;   // end face of horn: R185 ...
face_c     = [0, 220];  // ... centred 220 above the hub
hole_r     = 130;   // pitch radius of the dia 10.2 hole
hole_y     = 30;
hole_d     = 10.2;
csk_d      = 14;    // 10.2 / 14 x 90 deg countersink
tip_r      = 19;
fillet     = 8;     // R8 inside corners

hole_pos = [sqrt(hole_r*hole_r - hole_y*hole_y), hole_y];
hole_ang = atan2(hole_pos[1], hole_pos[0]);
tip_c    = (r_out - tip_r) * [cos(hole_ang), sin(hole_ang)];

// ---- cam pad under the web (section A-A) -----------------------
pad_r0   = 52;              // inner face radius
pad_r1   = 52 + 12.5;       // end of full-depth part
pad_r2   = pad_r1 + 6;      // end of ledge
pad_y    = [-17, 9];        // extent at the web
pad_y_b  = [-13.5, 5.5];    // extent at the bottom (forging draft)
pad_bot  = web_top + 39;    // 39 below the web top face
pad_step = 16;              // ledge is 16 above the pad bottom
pad_draft = 1/12;           // 1:12 on the inner face

// ================================================================
module sector2d(r0, r1, a0, a1) {
    n = 48;
    intersection() {
        difference() { circle(r1, $fn = 360); circle(r0, $fn = 360); }
        polygon(concat([[0, 0]],
            [for (i = [0:n]) let(a = a0 + (a1 - a0) * i / n) 2 * r1 * [cos(a), sin(a)]]));
    }
}

// upper / lower arm edges are tangent to the dia 48 collar
function edge_y(x, s) = s * (hub_d_top/2) / cos(edge_ang) + x * tan(edge_ang);

// plan outline of the right-hand sector arm
module right_arm_2d() {
    // corner where the upper edge meets R117 (solved numerically below)
    ex = 108.0; ey = edge_y(108.0, 1);
    notch = [pad_r2 + 2.5, -5.5];           // (est.) corner beside the pad
    a_in  = asin(step_in_y / r_in_end);   // inner step, radial
    a_out = asin(step_y / r_out);         // outer step, radial
    difference() {
        // R8 fillets on the two inside corners: morphological closing
        offset(r = -fillet) offset(r = fillet) union() {
            polygon([
                [-(hub_d_top/2) * sin(edge_ang),  (hub_d_top/2) * cos(edge_ang)],
                [ex, ey],
                tip_c,
                notch,
                [pad_r2, pad_y[0]],
                [ (hub_d_top/2) * sin(edge_ang), -(hub_d_top/2) * cos(edge_ang)],
            ]);
            hull() { translate(notch) circle(0.5); translate(tip_c) circle(tip_r); }
            horn_2d();
        }
        // slimmer horn end: 3 mm set back inside (114 -> 117) ...
        sector2d(r_in - 20, r_in_end, a_in, 70);
        // ... and outside (146 -> 143)
        sector2d(r_out_end, r_out + 5, a_out, 70);
    }
}

// curved horn at its full (base) section R114..R146, closed by the R185 face
module horn_2d() {
    difference() {
        sector2d(r_in, r_out, hole_ang, 60);
        translate(face_c) circle(face_r, $fn = 360);
    }
}

// plan outline of the left arm (40 wide at the eye, tangent at hub)
module left_arm_2d() {
    polygon([[eye_x0,  eye_w/2], [0,  hub_d_top/2],
             [0, -hub_d_top/2], [eye_x0, -eye_w/2]]);
}

// polygon with a fillet radius per vertex: pts = [[x, y, r], ...]
function _unit(v) = v / norm(v);
function _corner(A, P, B, r, n = 12) =
    r <= 0 ? [P] :
    let(u = _unit(A - P), v = _unit(B - P),
        h = acos(u * v) / 2,
        C = P + _unit(u + v) * r / sin(h),
        T1 = P + u * r / tan(h), T2 = P + v * r / tan(h),
        a1 = atan2(T1[1] - C[1], T1[0] - C[0]),
        a2 = atan2(T2[1] - C[1], T2[0] - C[0]),
        d0 = a2 - a1,
        d = d0 > 180 ? d0 - 360 : (d0 < -180 ? d0 + 360 : d0))
    [for (i = [0:n]) C + r * [cos(a1 + d * i / n), sin(a1 + d * i / n)]];
function rounded_poly(pts) = let(n = len(pts)) [
    for (i = [0:n-1]) each _corner(
        [pts[(i + n - 1) % n][0], pts[(i + n - 1) % n][1]],
        [pts[i][0], pts[i][1]],
        [pts[(i + 1) % n][0], pts[(i + 1) % n][1]],
        pts[i][2])
];

// side profile (X, depth) of the cranked left arm, 8 thick throughout
module left_arm_profile() {
    slope = atan2(eye_top - web_top, bend_len);
    dx = web_t * tan(slope / 2);    // shift of the far-side corners
    x1 = -flat_len;                 // bend next to the hub
    x2 = -flat_len - bend_len;      // bend next to the eye
    polygon(rounded_poly([
        [0, web_top, 0],
        [x1, web_top, bend_r_hub_top],
        [x2, eye_top, bend_r_eye_top],
        [eye_x1, eye_top, 0],
        [eye_x1, eye_top + web_t, 0],
        [x2 + dx, eye_top + web_t, bend_r_eye_bot],
        [x1 + dx, web_bot, bend_r_hub_bot],
        [0, web_bot, 0]
    ]));
}

module left_arm() {
    intersection() {
        // profile is drawn in (X, depth); stand it up and sweep along Y
        rotate([90, 0, 0])
            linear_extrude(60, center = true) left_arm_profile();
        translate([0, 0, -1]) linear_extrude(100) left_arm_2d();
    }
}

module eye_block() {
    // section drawn in (Y, depth), swept along X
    translate([eye_x0, 0, 0]) rotate([90, 0, 90])
    linear_extrude(eye_len) hull() {
        translate([-eye_w/2, eye_top]) square([eye_w, eye_axis - eye_top]);
        translate([0, eye_axis]) circle(eye_r);
    }
}

module lobe() {
    translate([0, 0, web_top]) linear_extrude(lobe_bot - web_top)
        intersection() {
            circle(lobe_r);
            left_arm_2d();
        }
}

module pad_plan(y) {
    intersection() {
        sector2d(pad_r0, pad_r2, -40, 40);
        translate([0, y[0]]) square([200, y[1] - y[0]]);
    }
}

module pad() {
    difference() {
        hull() {
            translate([0, 0, web_bot - eps]) linear_extrude(eps) pad_plan(pad_y);
            translate([0, 0, pad_bot - eps]) linear_extrude(eps) pad_plan(pad_y_b);
        }
        // ledge: outer 6 mm stops 16 above the bottom
        translate([0, 0, pad_bot - pad_step]) linear_extrude(pad_step + 1)
            sector2d(pad_r1, pad_r2 + 5, -40, 40);
        // 1:12 draft on the inner (R52) face, widening toward the web
        h = pad_bot - web_bot;
        translate([0, 0, web_bot])
            cylinder(h = h + eps, r1 = pad_r0 - h * pad_draft, r2 = pad_r0, $fn = 360);
    }
}

module hub() {
    cylinder(d = hub_d_top, h = collar_len);
    cylinder(d = hub_d_low, h = hub_len);
}

module lever() {
    difference() {
        union() {
            hub();
            translate([0, 0, web_top]) linear_extrude(web_t) right_arm_2d();
            left_arm();
            eye_block();
            lobe();
            pad();
        }
        // hub bore 24H9
        translate([0, 0, -1]) cylinder(d = hub_bore, h = hub_len + 2);
        // dia 8 hole in the lobe
        translate([pin8_pos[0], pin8_pos[1], -1]) cylinder(d = pin8_d, h = 30);
        // eye bore 20H9, axis along the arm
        translate([eye_x0 - 1, 0, eye_axis]) rotate([0, 90, 0])
            cylinder(d = eye_bore, h = eye_len + 2);
        // dia 10.2 hole, countersunk 14 x 90 deg on the underside
        translate([hole_pos[0], hole_pos[1], 0]) {
            cylinder(d = hole_d, h = 30);
            translate([0, 0, web_bot - (csk_d - hole_d)/2])
                cylinder(d1 = hole_d, d2 = csk_d + 2*eps, h = (csk_d - hole_d)/2 + eps);
        }
    }
}

// flip so the hub top face is up, as in the front view
rotate([180, 0, 0]) lever();
