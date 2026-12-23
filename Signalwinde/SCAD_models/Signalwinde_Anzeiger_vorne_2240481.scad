// Signalwinde - Anzeiger vorne (Wskaznik przedni) 2240481
// Drawing 224061 (Page17.pdf), material: sheet 1.5 x 60 St37, scale 1:1, units mm
// Origin = centre of the R26 / R68 arcs, plate in the XY plane, viewer of the
// drawing's main view looks from +Z. Plate occupies z = 0 .. t.

t        = 1.5;    // sheet thickness
r_in     = 26;     // inner arc radius
r_len    = 42;     // radial length of the sector
r_out    = r_in + r_len;   // = 68
w_out    = 88;     // chord across outer corners
w_in     = 36;     // chord across inner corners
// window (trapezoid)
win_top  = 20;     // width at top
win_bot  = 10;     // width at bottom
win_h    = 30;     // height
win_off  = 8;      // bottom of window above top of inner arc
// mounting lugs (two, bent 90 deg out of the plate at the inner arc)
lug_w    = 14;     // lug width
lug_ang  = 30;     // lug position, degrees either side of the centre line
hole_sp  = 24;     // spacing of the two holes
hole_d   = 4.2;    // hole diameter
lug_len  = 17;   // lug length, measured from the far plate face
hole_pos = 11.5;  // hole centre, measured from the far plate face
lug_dir  = 1;   // +1 = lugs towards the viewer, -1 = away from viewer

$fn = 180;
eps = 0.01;

// corner points of the sector (the side edges meet ~4 mm below the arc centre)
yi = sqrt(r_in*r_in  - w_in*w_in/4);
yo = sqrt(r_out*r_out - w_out*w_out/4);
apex_y = yi - (w_in/2) * (yo - yi) / (w_out/2 - w_in/2);   // = -4.15
// radius of the lug mid-surface so that the holes sit at +-hole_sp/2
lug_r = (hole_sp/2) / sin(lug_ang);                        // = 24

module wedge() {
    k = 2;  // extend beyond the outer arc
    polygon([[0, apex_y],
             [ k*w_out/2, apex_y + k*(yo - apex_y)],
             [-k*w_out/2, apex_y + k*(yo - apex_y)]]);
}

module plate_2d() {
    difference() {
        union() {
            intersection() {
                difference() { circle(r = r_out); circle(r = r_in); }
                wedge();
            }
            // material between the straight bend line of each lug and the arc
            for (s = [-1, 1]) rotate(-s*lug_ang)
                translate([-lug_w/2, lug_r - t/2]) square([lug_w, r_in - lug_r + t/2 + 0.5]);
        }
        // window
        yb = r_in + win_off;
        polygon([[-win_bot/2, yb], [win_bot/2, yb],
                 [win_top/2, yb + win_h], [-win_top/2, yb + win_h]]);
    }
}

module lug() {
    // local: x tangential, y radial, z along lug
    z0 = lug_dir > 0 ? 0 : t - lug_len;
    hz = lug_dir > 0 ? hole_pos : t - hole_pos;
    difference() {
        translate([-lug_w/2, lug_r - t/2, z0]) cube([lug_w, t, lug_len]);
        translate([0, lug_r, hz]) rotate([-90, 0, 0])
            cylinder(d = hole_d, h = t + 2, center = true);
    }
}

module part() {
    linear_extrude(height = t) plate_2d();
    for (s = [-1, 1]) rotate(-s*lug_ang) lug();
}

part();
