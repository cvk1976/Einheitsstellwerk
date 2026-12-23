// Pierscien (ring) 224033-1
// Source: Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego,
//         drawing 224051 "Czesci od Nr 224029-1 do Nr 224041-1"
// Stock:  dia 40 x 13, St37, PN-55/H-93200
// Units:  millimetres, modelled 1:1 (set model_scale = 1/87 for H0)

/* [Drawing dimensions] */
outer_d   = 40;    // dia 40 -0.5
bore_d    = 20;    // dia 20 H9
width     = 13;    // ring width
pin_pos   = 6.5;   // pin hole axis from the face (mid-width)
pin_d     = 5;     // taper pin dia 5 PN/M-85020 (nominal = small end)

/* [Interpretation] */
pin_taper   = 1/50;  // taper pin 1:50 on diameter; 0 = plain cylindrical hole
pin_through = true;  // true = across both walls, false = one wall only

/* [Output] */
model_scale = 1;     // 1/87 for H0
$fa = 1;
$fs = 0.2;

module ring_2240331() {
    eps  = 0.01;
    len  = pin_through ? outer_d : outer_d / 2;
    // small end sits at the far outer surface, hole widens toward entry side
    d_small = pin_d;
    d_large = pin_d + pin_taper * len;

    difference() {
        cylinder(d = outer_d, h = width);

        // bore dia 20 H9
        translate([0, 0, -eps])
            cylinder(d = bore_d, h = width + 2 * eps);

        // radial taper-pin hole, drilled together with part 224053-1
        translate([0, 0, pin_pos])
            rotate([0, 90, 0])
                translate([0, 0, pin_through ? -outer_d / 2 - eps : 0])
                    cylinder(d1 = pin_through ? d_small : d_large - pin_taper * len,
                             d2 = d_large,
                             h  = len + 2 * eps);
    }
}

scale(model_scale) ring_2240331();
