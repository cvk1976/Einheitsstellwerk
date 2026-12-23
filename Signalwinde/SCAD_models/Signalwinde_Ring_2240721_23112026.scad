// Krazek slizgowy (sliding ring / roller) - part no. 2240721
// Drawing 224101 "Czesci od Nr 2240691 do Nr 2240731"
// Material: round bar dia. 30 x 14, St 5, PN-55/H-93200
// All dimensions in mm, scale 1:1

/* [Dimensions from drawing] */
d_outer_small = 28;  // outer diameter at the plain face
d_outer_large = 29;  // outer diameter at the chamfered face
d_bore        = 20;  // bore, 20 H9
width         = 14;  // ring width
chamfer       = 0.5; // 0.5 x 45 deg chamfer on the bore edge of the dia. 29 face

/* [Rendering] */
$fn = 180;

module ring_2240721() {
    // Revolve the cross-section; axis = Z
    // z = 0: dia. 28 face, z = width: dia. 29 face (with bore chamfer)
    rotate_extrude()
        polygon([
            [d_bore/2,           0],
            [d_outer_small/2,    0],
            [d_outer_large/2,    width],
            [d_bore/2 + chamfer, width],
            [d_bore/2,           width - chamfer]
        ]);
}

ring_2240721();
