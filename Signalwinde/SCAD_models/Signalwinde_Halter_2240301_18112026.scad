// Part 2240301 "Ustalacz" (retainer / locating plate) - plate 7 x 70 x 85, St37
// Modelled from drawing sheet 224051 (Warszawskie Biuro Studiow i Projektow
// Budownictwa Kolejowego). All dimensions in mm, nominal sizes (fits ignored).
//
// Plate lies in the XY plane, thickness along Z. Seen from +Z it matches the
// front view: ear at the top (+Y), notch on the left (-X). The countersink is
// on the Z = 0 face (drawn dashed, i.e. on the far side, in the front view).

/* [Plate] */
thickness    = 7;      // plate thickness
disc_d       = 70;     // outer diameter
bore_d       = 37;     // 37H9 bore

/* [Ear] */
ear_offset   = 38.5;   // plate centre to ear hole centre
ear_r        = 11;     // ear radius
fillet_r     = 10;     // blend radius between ear and disc
hole_d       = 6.2;    // screw hole
csk_d        = 12;     // countersink diameter
csk_angle    = 90;     // countersink included angle

/* [Notch] */
notch_angle  = 65;     // included angle, radial flanks
notch_root_r = 27.5;   // radius at the bottom of the notch (29,5 chord)

/* [Quality] */
$fn = 180;

eps = 0.01;

// Circular sector, centred on the +X axis
module sector(r, angle, steps = 24) {
    polygon(concat(
        [[0, 0]],
        [for (i = [0 : steps])
            let (a = -angle / 2 + angle * i / steps)
            [r * cos(a), r * sin(a)]]
    ));
}

// Outer outline: disc + ear, blended by two concave fillets.
// Each fillet circle is tangent to the disc (externally) and to the ear circle.
module outline() {
    R  = disc_d / 2;
    d1 = R + fillet_r;                  // origin     -> fillet centre
    d2 = ear_r + fillet_r;              // ear centre -> fillet centre
    fy = (d1 * d1 - d2 * d2 + ear_offset * ear_offset) / (2 * ear_offset);
    fx = sqrt(d1 * d1 - fy * fy);
    td = [fx, fy] * (R / d1);                                   // tangent point on disc
    te = [0, ear_offset] + [fx, fy - ear_offset] * (ear_r / d2); // tangent point on ear

    difference() {
        union() {
            circle(r = R);
            translate([0, ear_offset]) circle(r = ear_r);
            polygon([
                [0, 0],
                td, [fx, fy], te,
                [0, ear_offset],
                [-te[0], te[1]], [-fx, fy], [-td[0], td[1]]
            ]);
        }
        for (s = [-1, 1])
            translate([s * fx, fy]) circle(r = fillet_r);
    }
}

module profile() {
    difference() {
        outline();
        circle(d = bore_d);
        // 65deg notch on the left, down to the root radius
        difference() {
            rotate(180) sector(disc_d, notch_angle);
            circle(r = notch_root_r);
        }
    }
}

module ustalacz_2240301() {
    csk_depth = (csk_d - hole_d) / 2 / tan(csk_angle / 2);
    difference() {
        linear_extrude(thickness) profile();
        translate([0, ear_offset, 0]) {
            translate([0, 0, -eps])
                cylinder(d = hole_d, h = thickness + 2 * eps);
            // countersink cone, extended slightly below the face for a clean cut
            translate([0, 0, -eps])
                cylinder(d1 = csk_d + 2 * eps * tan(csk_angle / 2),
                         d2 = hole_d,
                         h  = csk_depth + eps);
        }
    }
}

ustalacz_2240301();
