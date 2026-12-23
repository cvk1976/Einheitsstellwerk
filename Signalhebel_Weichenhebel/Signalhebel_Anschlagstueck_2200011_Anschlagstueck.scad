// =====================================================================
// Signalhebel - Anschlagstueck fuer Einsteller-Signalhebel
// Part number used here: 2200011_Anschlagstueck          --  1:1, mm
// ---------------------------------------------------------------------
// Source: book figure "Bild 37. Anschlagstueck fuer Einsteller-
// Signalhebel" (300 dpi scan, same page as Bild 36).  It is the optional
// part A'' of Bild 36 and is screwed to the rope disc 2200011 through
// the holes 6 and 7 (file Signalhebel_Seilscheibe_2200011).
//
// Coordinates: X / Y as in the main view of Bild 37 (origin = lower left
// corner of the pad), seen from +Z.  Z = 0 is the underside of the plate.
//
// Build-up (reading of the three views):
//   pad    7 thick (dim 7 -0.2), outline = the area with the two holes,
//          on the side facing the viewer                 z =   5 ... 12
//   plate  5 thick (dim), everything right of the block's left edge
//          (triangle under the pad + ring segment)       z =   0 ...  5
//   block  15 high (dim), 15 thick (dim), under the plate along its top
//          edge, round at the right end (hidden lines)   z = -15 ...  0
// Dimensions marked "dim" are printed in Bild 37, the rest is scaled.
//
// The part is the optional counterpart of the lug K of the disc.  Its
// curved edges are arcs around the disc's axis: the block is a piece of
// the ring R135 ... R150 (as K), and the upper edge of the pad runs on
// as the lower edge of the plate in ONE arc, 3 mm (dim) further in (R132).
// =====================================================================

$fn = 96;
show_on_disc = false;          // true: place the part on the rope disc (needs the disc's STL next to this file)

l_total  = 57;                 // dim  total length
w_block  = 36.5;               // dim  36.5 h9: length of the block
h_total  = 53;                 // dim  total height in the main view
a_slope  = 20;                 // slope of the chord of the block's top edge (scaled: 18.4 ... 20.5)
t_block  = 15;                 // dim  radial thickness of the block
t_strip  = 3;                  // dim  the plate reaches this much beyond the block
r_out    = 150;                // top edge of the block = outer radius of the disc's back ring
x_holes  = l_total - 48;       // dim  48 +-0.2 from the right end: 9
y_hole1  = 9;                  // dim
d_holes  = 20;                 // dim  hole distance
d_hole   = 6.4;                // dim
t_pad    = 7;                  // dim  7 -0.2
t_plate  = 5;                  // dim
h_block  = 15;                 // dim

xl   = l_total - w_block;                            // 20.5  left edge of the block
r_in = r_out - t_block;                              // 135   lower edge of the block
r_pl = r_in - t_strip;                               // 132   lower edge of plate and upper edge of pad
p_tl = [xl, h_total];                                // top edge of the block, on r_out
p_tr = [l_total, h_total - w_block * tan(a_slope)];
// centre of the arcs (= axis of the disc) in the coordinates of the part: [-12.12, -93.41]
c_arc = (p_tl + p_tr) / 2
      + sqrt(r_out * r_out - pow(norm(p_tr - p_tl) / 2, 2)) * [-sin(a_slope), -cos(a_slope)];
function y_arc(r, x) = c_arc[1] + sqrt(r * r - pow(x - c_arc[0], 2));
p_tip = [l_total, y_arc(r_pl, l_total)];             // the tip                     (y = 19.05)
h_pad_l = y_arc(r_pl, 0);                            // height of the pad at its left edge: 38.0 (scan 37.5 ... 38)

module disc_at_c(r) { translate(c_arc) circle(r = r, $fn = 720); }
module pad_2d() {              // upper edge: one arc r_pl from the left edge to the tip
    intersection() {
        polygon([[0, 0], [xl, 0], p_tip, [l_total, 100], [0, 100]]);
        disc_at_c(r_pl);
    }
}
module seg_2d(ra, ri) {        // ring segment between the block's left edge and the right end
    intersection() {
        difference() { disc_at_c(ra); disc_at_c(ri); }
        translate([xl, -50]) square([w_block, 200]);
    }
}
module plate_2d() { union() { seg_2d(r_out, r_pl); intersection() { pad_2d(); translate([xl, -1]) square([l_total, 100]); } } }
module block_2d() {            // ring r_in ... r_out, straight left edge, semicircle at the right end (as K)
    rm = (r_in + r_out) / 2;
    xe = l_total - t_block / 2;                       // centre of the end rounding: touches the right face
    pe = [xe, y_arc(rm, xe)];
    d  = (pe - c_arc) / rm;                           // radial direction through that centre
    intersection() {
        seg_2d(r_out, r_in);
        translate(c_arc) polygon([[0, 0], 300 * d, 300 * d + 300 * [-d[1], d[0]], 300 * [-d[1], d[0]]]);
    }
    translate(pe) circle(d = t_block);
}
module anschlagstueck() {
    difference() {
        union() {
            translate([0, 0, t_plate - 0.01]) linear_extrude(t_pad + 0.01) pad_2d();
            linear_extrude(t_plate) plate_2d();
            translate([0, 0, -h_block]) linear_extrude(h_block + 0.01) block_2d();
        }
        for (y = [y_hole1, y_hole1 + d_holes])
            translate([x_holes, y, -1]) cylinder(d = d_hole, h = t_plate + t_pad + 2, $fn = 48);
    }
}

// ---- position on the rope disc 2200011 --------------------------------
// In the plane: the two holes on the holes 6 and 7 of the disc; the block then lies on the
// back ring (R135 ... R150) of the disc, within 0.3 mm.
// Along the axis: as the counterpart of K the block must stand out of the BACK of the disc
// like K (K: z = -14.5 ... 0), i.e. block z = -15 ... 0, plate z = 0 ... 5, pad z = 5 ... 12,
// pad towards the web.  The plate lies in the recess of the disc's back ring (36.5 wide,
// 5 deep).  The web of the disc is modelled 14 below the back face, so 2 mm remain between
// pad and web (open point).
a_on_disc = 38.865;
t_on_disc = [-49.078, 80.051];
z_on_disc = 0;                 // back face of the disc's ring
module on_disc() { translate([t_on_disc[0], t_on_disc[1], z_on_disc]) rotate(a_on_disc) children(); }

if (show_on_disc) {
    color("silver") import("Signalhebel_Seilscheibe_2200011.stl", convexity = 10);
    color("orange") on_disc() anschlagstueck();
} else
    anschlagstueck();
