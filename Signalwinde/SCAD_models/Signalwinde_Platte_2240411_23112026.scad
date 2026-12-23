// Plytka (plate) 224041-1
// Source: Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego,
//         drawing 224051 "Czesci od Nr 224029-1 do Nr 224041-1"
// Stock:  bl. 3 x 34 x 46, St37, PN-57/H-92131
// Units:  millimetres, modelled 1:1
//
// Coordinate system: X along the 34 width, Y along the 46 height,
// origin at the lower left corner, underside at Z = 0.
// The countersink opens towards +Z.

/* [Plate] */
plate_w  = 34;    // width
plate_h  = 46;    // height
plate_t  = 3;     // thickness
corner_r = 2;     // corner radius

/* [Four dia 5.2 holes] */
hole_d   = 5.2;
hole_x0  = 5;     // left hole column from the left edge
hole_dx  = 24;    // column spacing (12 + 12)
hole_y0  = 9;     // lower hole row from the lower edge
hole_dy  = 31;    // row spacing - printed figure reads "37" but that would put the
                  // upper row on the plate edge (9 + 37 = 46); the drawing scales to 31

/* [Countersunk centre hole] */
cs_x     = 17;    // 5 + 12, mid-width
cs_y     = 9;     // on the lower hole row
cs_d     = 10.5;  // large diameter, at the +Z face
cs_ang   = 75;    // included cone angle
// the cone runs through the full thickness; small diameter at Z = 0:
cs_d_small = cs_d - 2 * plate_t * tan(cs_ang / 2);   // = 5.9

/* [Output] */
model_scale = 1;
$fa = 1;
$fs = 0.1;

module plytka_2240411() {
    eps = 0.01;
    k   = 2 * tan(cs_ang / 2);          // diameter change per unit height
    difference() {
        linear_extrude(height = plate_t)
            offset(r = corner_r)
                translate([corner_r, corner_r])
                    square([plate_w - 2 * corner_r, plate_h - 2 * corner_r]);

        // four dia 5.2 holes
        for (ix = [0, 1], iy = [0, 1])
            translate([hole_x0 + ix * hole_dx, hole_y0 + iy * hole_dy, -eps])
                cylinder(d = hole_d, h = plate_t + 2 * eps);

        // conical centre hole, dia 10.5 / 75 deg
        translate([cs_x, cs_y, -eps])
            cylinder(d1 = cs_d_small - k * eps, d2 = cs_d + k * eps, h = plate_t + 2 * eps);
    }
}

scale(model_scale) plytka_2240411();
