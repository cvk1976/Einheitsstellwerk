// Pret (rod) 2240641 - drawing 224081, signal winch (Signalwinde)
// Forging (odkuwka) St2: fork (clevis) + round rod dia 20 + flat eye. Dimensions in mm.
// X = along the rod, Z = up in the upper drawing view, Y = depth (away from viewer).
// Origin = centre of the fork hole.
$fn = 96;

rod_d    = 20;     // rod diameter
L        = 334;    // fork hole centre to eye hole centre
rod_z    = 14;     // rod axis above fork hole centre

// fork
f_hole   = 16;     // 16H9, axis along Y
f_r      = 15;     // round end radius (fork height 30)
f_slot   = 28;     // slot depth from hole centre
f_base   = 10;     // solid base behind slot
f_w      = 36;     // overall width
f_gap    = 20;     // slot width (cheeks 8 each)
f_top_x  = 38;     // where the fork's top edge runs into the rod's top line
neck_r   = 13;     // fillet under the rod at the fork base
x_kink   = 57;     // rod leaves the fork centre line here (plan view)

// eye
e_hole   = 16;     // 16H9, axis along Z
e_r      = 15;     // outer radius
e_thk    = 15;     // flat thickness
e_flat   = 42;     // flat length measured from the far end
e_taper  = 22;     // round -> flat taper length
arc_r    = 115;    // inner radius of the curved end (plan view)
arc_gap  = 6;      // inner edge of the bow above the fork/eye centre line

eps = 0.01;

// ---- derived geometry -------------------------------------------------
f_len = f_slot + f_base;                                   // 38
// fork tilt: top edge is tangent to R15 and meets the rod top at (f_top_x, rod_z + rod_d/2)
f_ang = atan2(rod_z + rod_d/2, f_top_x) - asin(f_r / norm([f_top_x, rod_z + rod_d/2]));   // ~12.8 deg
function fk(u, v) = [u*cos(f_ang) - v*sin(f_ang), u*sin(f_ang) + v*cos(f_ang)];           // fork frame -> XZ
face_bot = fk(f_len, -f_r);
neck_cz  = rod_z - rod_d/2 - neck_r;
neck_cx  = face_bot[0] + sqrt(neck_r*neck_r - pow(face_bot[1] - neck_cz, 2));

// plan view: bow centre C; inner edge R115 touches the eye circle and peaks arc_gap above the centre line
C_y   = arc_gap - arc_r;                                   // -109
C_x   = L - sqrt(pow(arc_r + e_r, 2) - C_y*C_y);           // ~263.2
ax_r  = arc_r + rod_d/2;                                   // rod axis radius in the bow (125)
dPC   = norm([C_x - x_kink, C_y]);
th    = atan2(C_y, C_x - x_kink) + asin(ax_r / dPC);       // plan angle of the straight rod (~4.5 deg)
t_len = sqrt(dPC*dPC - ax_r*ax_r);                         // straight length from kink to bow
phi0  = 90 + th;                                           // bow start angle about C
x_flat  = L + e_r - e_flat;                                // 307: flat begins
x_taper = x_flat - e_taper;                                // 285: taper begins
phi1  = acos((x_taper - C_x) / ax_r);                      // bow angle where taper begins
phiE  = atan2(-C_y, L - C_x);                              // direction C -> eye centre

// ---- fork -------------------------------------------------------------
module fork() {
    difference() {
        rotate([90, 0, 0]) linear_extrude(f_w, center = true)
            rotate(f_ang) hull() { circle(r = f_r); translate([f_len - eps, -f_r]) square([eps, 2*f_r]); }
        // slot
        rotate([0, -f_ang, 0]) translate([-f_r - 1, -f_gap/2, -f_r - 5]) cube([f_r + 1 + f_slot, f_gap, 2*f_r + 10]);
        // hole
        rotate([90, 0, 0]) cylinder(d = f_hole, h = f_w + 2, center = true);
    }
}

// neck: fork base (width 20, full height) blending into the round rod, R13 fillet underneath
module neck() {
    difference() {
        hull() {
            rotate([0, -f_ang, 0]) translate([f_len - 1, -rod_d/2, -f_r]) cube([1, rod_d, 2*f_r]);
            translate([neck_cx, 0, rod_z]) rotate([0, 90, 0]) cylinder(d = rod_d, h = eps);
        }
        translate([neck_cx, 0, neck_cz]) rotate([90, 0, 0]) cylinder(r = neck_r, h = rod_d + 2, center = true);
    }
}

// ---- rod --------------------------------------------------------------
module rod() {
    translate([0, 0, rod_z]) {
        translate([neck_cx - eps, 0, 0]) rotate([0, 90, 0]) cylinder(d = rod_d, h = x_kink - neck_cx + eps);
        translate([x_kink, 0, 0]) sphere(d = rod_d);
        translate([x_kink, 0, 0]) rotate([0, 0, th]) rotate([0, 90, 0]) cylinder(d = rod_d, h = t_len);
        // bow, rod axis on R125 about C
        translate([C_x, C_y, 0]) rotate([0, 0, phi1 - 0.2]) rotate_extrude(angle = phi0 - phi1 + 0.4, $fn = 360)   // 0.2 deg overlap at each end
            translate([ax_r, 0]) circle(d = rod_d);
    }
}

// ---- eye --------------------------------------------------------------
module plan_end() {            // plan outline of the curved end + eye
    union() {
        intersection() {
            difference() {
                hull() { translate([C_x, C_y]) circle(r = arc_r + rod_d, $fn = 720); translate([L, 0]) circle(r = e_r); }
                translate([C_x, C_y]) circle(r = arc_r, $fn = 720);
            }
            translate([C_x, C_y]) polygon([[0, 0], 400*[cos(phi0), sin(phi0)], 400*[cos((phi0+phiE)/2), sin((phi0+phiE)/2)], 400*[cos(phiE), sin(phiE)]]);
        }
        translate([L, 0]) circle(r = e_r + 0.02);   // +0.02: avoid a zero-width tangent contact
    }
}
module eye() {
    translate([0, 0, rod_z]) difference() {
        union() {
            linear_extrude(e_thk, center = true) intersection() {
                plan_end(); translate([x_flat, -200]) square([200, 400]);
            }
            // taper round -> flat
            hull() {
                linear_extrude(e_thk, center = true) intersection() {
                    plan_end(); translate([x_flat, -200]) square([eps, 400]);
                }
                translate([C_x, C_y, 0]) rotate([0, 0, phi1]) translate([ax_r, 0, 0]) rotate([90, 0, 0]) cylinder(d = rod_d, h = eps);
            }
        }
        translate([L, 0, 0]) cylinder(d = e_hole, h = e_thk + 2, center = true);
    }
}

union() { fork(); neck(); rod(); eye(); }
