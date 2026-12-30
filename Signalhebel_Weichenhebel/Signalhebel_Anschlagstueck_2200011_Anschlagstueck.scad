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
t_block  = 15;                 // dim  radial thickness of the block
t_strip  = 3;                  // dim  the plate reaches this much beyond the block
r_out    = 150;                // top edge of the block = outer radius of the disc's back ring (the ring that carries K)
s_holes  = 20;                 // Blatt 192: the holes 6 and 7 of the disc lie 20 beside the centre line of the lever ...
r_hole1  = 103;                // ... and 103 / 123 from the axis of the disc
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
// Centre of the three arcs = axis of the disc (centre of the hub bore) when the part is mounted
// with its holes on the holes 6 and 7: the long edges of the part are parallel to the centre
// line of the lever, so the axis lies 20 to the left of the holes and 103 below the lower hole.
c_arc = [x_holes - s_holes, y_hole1 - r_hole1];      // [-11, -94]
function y_arc(r, x) = c_arc[1] + sqrt(r * r - pow(x - c_arc[0], 2));
p_tip = [l_total, y_arc(r_pl, l_total)];             // the tip                     (y = 19.1)
h_pad_l = y_arc(r_pl, 0);                            // height of the pad at its left edge: 37.5 (scan 37.5 ... 38)
h_total = y_arc(r_out, xl);                          // total height in the main view: 52.7 (dim in Bild 37: 53)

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
// The disc is now modelled after its original drawing (Blatt 192, part 95).  In the plane the
// part is placed with its two holes on the holes 6 and 7 of the disc, which lie 20 beside the
// centre line of the lever, 103 and 123 from the axis; the long edges of the part are then
// parallel to that centre line (128 degrees).
// Along the axis: as the counterpart of K the block stands out of the BACK of the disc like K,
// i.e. block z = -15 ... 0, plate z = 0 ... 5 (in the 5 deep recess of the back ring),
// pad z = 5 ... 12, pad towards the web (web at 13; Blatt 192 shows a 1 mm facing there).
// The recess in the disc model is fitted to this part: both its ends are parallel to the ends
// of the plate, with 0.5 play on each side (Blatt 192 itself draws the recess differently:
// near end 29 beside the lever centre line, far end radial).
a_on_disc = 38;
t_on_disc = [-49.204, 80.845];
z_on_disc = 0;                 // back face of the disc's ring
module on_disc() { translate([t_on_disc[0], t_on_disc[1], z_on_disc]) rotate(a_on_disc) children(); }

if (show_on_disc) {
    color("silver") import("Signalhebel_Seilscheibe_2200011.stl", convexity = 10);
    color("orange") on_disc() anschlagstueck();
} else
    anschlagstueck();
