// Signalwinde - Podkladka (washer) 2240341
// Drawing 224051 (Page16), stock: dia 50 x 4, St37
// All dimensions in mm, scale 1:1

d_outer   = 50;    // dia 50 -0.5
d_bore    = 20;    // dia 20
thick     = 4;     // thickness
ch_outer  = 1.5;   // 1.5 x 45 deg, outer edge, one face only
ch_bore_a = 1.0;   // 1 x 45 deg, bore, face opposite the outer chamfer
ch_bore_b = 0.5;   // 0.5 x 45 deg, bore, same face as the outer chamfer

$fn = 180;

module podkladka_2240341() {
    // lathe profile: x = radius, y = axial position (y = thick is the chamfered face)
    rotate_extrude()
        polygon([
            [d_bore/2 + ch_bore_a, 0],
            [d_outer/2,            0],
            [d_outer/2,            thick - ch_outer],
            [d_outer/2 - ch_outer, thick],
            [d_bore/2 + ch_bore_b, thick],
            [d_bore/2,             thick - ch_bore_b],
            [d_bore/2,             ch_bore_a]
        ]);
}

podkladka_2240341();
