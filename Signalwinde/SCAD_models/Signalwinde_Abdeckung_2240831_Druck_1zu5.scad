// Signalwinde - Pokrywa (cover) 2240831 - 3D-PRINT VARIANT, scale 1:5
//
// Differences to the 1:1 model (Signalwinde_Pokrywa_2240831.scad):
//   - whole part scaled to 1:5 (print_scale)
//   - the 13 holes dia 5.3 are left out (holes = false)
//   - sheet thickness doubled (t = 4 -> 0.8 mm printed)
//   - the bulge is a SEPARATE piece to glue on: the plate has a hole exactly
//     where the bulge is, the bulge piece sits on the front face, its opening
//     matches that hole and it has a 0.8 mm (printed) glue rim all round; its
//     rounded outside runs out flush to the outer edge of that rim.
//     Both pieces print flat without supports (plate front face down, bulge
//     rim down).  Choose what to render with `part`.
//   - press-fit tabs on the back, which plug into the open back of the printed
//     body 2240011 (Signalwinde_Rahmen_224001.scad, also printed 1:5) instead
//     of the cover screws
// All dimensions below are still full-size mm; scaling is applied at the end.
//
// Drawing 224121, sheet "Czesci od Nr 2240831 do Nr 2240871"
// Stock: bl. 2 x 312 x 547 - St37S - PN-57/H-92131
//
// Only part 2240831 is modelled. The spot-welded shields 2240841 (over the
// slot) and 2240851 (over the window) and their spot-weld marks are left off.
//
// Origin: bottom edge, on the centre line. X = width, Y = height, Z = thickness.
// Back face of the sheet is z = 0, front (outer) face is z = t.
// All dimensions in mm.

/* [Print] */
print_scale = 1/5;
part = "plate";    // "plate", "bulge" (separate piece, laid flat) or "assembly"

/* [Press-fit tabs] */
// The cover lies on the flat back face of the body, its top edge level with
// the body's top face (cover y = body height - 135).  The tabs stand on the
// back of the cover and sit against the inside faces of the body's rims:
//   2 under the 8 mm top rim, 2 inside the frame side rims,
//   2 inside the column rims, 2 on top of the short horizontal ribs.
tabs            = true;
tab_clear_print = 0.15;  // gap between tab and rim, in PRINTED mm (0 = line to line; lower = tighter)
tab_w           = 8;     // tab thickness (1.6 mm printed)
tab_depth       = 20;    // how far the tabs reach into the body (4 mm printed)
tab_lead        = 1.5;   // lead-in taper at the tab ends

// body 2240011 dimensions the tabs refer to (full size, from its model)
body_cover_z0   = 135;   // body height of the cover's bottom edge (682 - 547)
body_top_rim_z  = 674;   // underside of the top rim (682 - 8)
body_frame_x    = 143;   // inside face of the frame side rims (156 - 13)
body_col_x      = 79;    // inside face of the column rims (92 - 13)
body_hrib_z     = 305;   // top face of the short horizontal ribs (295 + 10)

/* [Sheet] */
t        = 4;      // sheet thickness (doubled for printing; drawing: 2)
w_top    = 312;    // width of upper part
w_bot    = 184;    // width of lower part
h_total  = 547;    // overall height
h_top    = 256;    // straight height of the upper (wide) part
h_taper  = 106;    // height of the tapered transition

/* [Holes: 13 x dia 5.3] */
holes    = false;  // left out in the print variant
d_hole   = 5.3;
edge_top = 8;      // top hole row below top edge
row1     = 130;    // row spacing top -> 2nd
row2     = 118;    // 2nd -> 3rd
row3     = 126;    // 3rd -> 4th
row4     = 157;    // 4th -> bottom row
x_outer  = 146;    // outer holes of the wide part (106 + 40)
x_inner  = 40;     // inner holes of the top row
x_low    = 84;     // holes of the narrow part

/* [Slot in top edge] */
slot_w   = 17;     // width, on the centre line
slot_d   = 47;     // depth from top edge

/* [Window] */
win_x    = 102;    // centre line -> left edge of window
win_w    = 36;
win_h    = 50;
win_top  = 33;     // top edge of sheet -> top edge of window

/* [Pressed bulge, section A-A] */
// On the real part the bulge is closed (no slit as in the drawing): the sheet
// rises from the tip to a crest, is bent there and runs back down to the
// sheet, which it meets on the straight line where the drawing shows the slit.
// The crest (bend line) is an arc through both ends of that line, bowed
// towards the tip.
bulge      = true;
bulge_wall     = 4;     // wall of the separate bulge piece (0.8 mm printed)
glue_rim_print = 0.8;   // width of the glue rim round the opening, in PRINTED mm
lv_slit_x  = 142;   // centre line -> straight end line of the bulge (drawn slit)
lv_len     = 60;    // length from tip to the end line (measured; drawing: 36)
lv_w       = 50;    // width at the end line (measured; drawing: 44)
lv_y       = 202;   // top edge of sheet -> bulge axis
lv_crest   = 8;     // crest arc apex in front of the end line, towards the tip (measured)
lv_h       = 8 + t; // overall height at the crest apex, incl. sheet thickness (drawing: 10 with 2 mm sheet)
lv_side    = 1;     // 1 = pressed out to the front (z = t side), -1 = to the back

/* [Resolution] */
$fn  = 48;
lv_n = 60;          // stations along the bulge
lv_m = 48;          // points across the bulge

eps = 0.01;

// ---------------------------------------------------------------- outline
module outline() {
    y1 = h_total - h_top;            // lower end of wide part
    y0 = y1 - h_taper;               // upper end of narrow part
    polygon([
        [-w_bot/2, 0], [ w_bot/2, 0],
        [ w_bot/2, y0], [ w_top/2, y1],
        [ w_top/2, h_total], [-w_top/2, h_total],
        [-w_top/2, y1], [-w_bot/2, y0]
    ]);
}

// ---------------------------------------------------------------- holes
function hole_positions() =
    let (ya = h_total - edge_top,
         yb = ya - row1,
         yc = yb - row2,
         yd = yc - row3,
         ye = yd - row4)
    [
        [-x_outer, ya], [-x_inner, ya], [x_inner, ya], [x_outer, ya],
        [-x_outer, yb], [x_outer, yb],
        [-x_outer, yc], [x_outer, yc],
        [-x_low,   yd], [x_low,   yd],
        [-x_low,   ye], [0, ye], [x_low, ye]
    ];

// ---------------------------------------------------------------- bulge
// A bulge shape is described by P = [length, width, crest, rise]:
//   length  tip -> straight end line        width  at the end line
//   crest   crest apex in front of the end line      rise  height at the crest apex
// u = 0 at the tip, u = length at the end line; v is across.
// Plan outline: half ellipse, closed by the straight end line.
function b_top(P) = P[0] - P[2];                                    // u of the crest apex
function b_R(P)   = (pow(b_top(P), 2) + P[3]*P[3]) / (2*P[3]);      // back radius along A-A
function b_Rc(P)  = (pow(P[1]/2, 2) + P[2]*P[2]) / (2*P[2]);        // crest arc radius in plan
function b_ell(P, u)    = (P[1]/2) * sqrt(max(1 - pow((P[0] - u)/P[0], 2), 0)); // half width at u
function b_edge(P, v)   = P[0] * (1 - sqrt(max(1 - pow(2*v/P[1], 2), 0)));      // outline u at v
function b_crestu(P, v) = b_top(P) + b_Rc(P) - sqrt(pow(b_Rc(P), 2) - v*v);     // crest u at v
function b_sag(P, u)    = b_R(P) - sqrt(pow(b_R(P), 2) - u*u);                  // rise on the axis
// rise of the back (tip side of the crest)
function b_back(P, u, v) =
    let (w = b_ell(P, u), s = b_sag(P, u))
    s < 1e-9 ? 0 :
    let (r = (w*w + s*s)/(2*s)) max(sqrt(max(r*r - v*v, 0)) - (r - s), 0);
// rise of the whole bulge: back up to the crest, then a straight ramp down to the end line
function b_z(P, u, v) =
    let (uc = b_crestu(P, v))
    u <= uc ? b_back(P, u, v)
    : u >= P[0] ? 0
    : b_back(P, uc, v) * (P[0] - u) / (P[0] - uc);

// Solid under the bulge surface P: flat bottom at zb, top at b_z + dz.
module bulge_solid(P, zb, dz) {
    na = lv_n;                                 // stations tip -> crest
    nb = ceil(lv_n/3);                         // stations crest -> end line
    ni = na + nb;
    vmax = P[1]/2 - 0.001;                     // avoid the degenerate corners
    function V(j) = -vmax * cos(180*j/lv_m);
    function U(i, j) =
        let (ue = b_edge(P, V(j)), uc = b_crestu(P, V(j)))
        i <= na ? ue + (uc - ue) * pow(i/na, 2)
                : uc + (P[0] - uc) * (i - na)/nb;
    nm = lv_m + 1;
    bot = [for (i = [0:ni], j = [0:lv_m]) [U(i,j), V(j), zb]];
    top = [for (i = [0:ni], j = [0:lv_m]) [U(i,j), V(j), b_z(P, U(i,j), V(j)) + dz]];
    off = (ni + 1) * nm;
    function I(i, j) = i*nm + j;
    function O(i, j) = off + i*nm + j;
    quads = concat(
        [for (i = [0:ni-1], j = [0:lv_m-1]) [O(i,j), O(i,j+1), O(i+1,j+1), O(i+1,j)]],
        [for (i = [0:ni-1], j = [0:lv_m-1]) [I(i,j), I(i+1,j), I(i+1,j+1), I(i,j+1)]],
        [for (j = [0:lv_m-1]) [I(ni,j), O(ni,j), O(ni,j+1), I(ni,j+1)]],
        [for (j = [0:lv_m-1]) [I(0,j), I(0,j+1), O(0,j+1), O(0,j)]],
        [for (i = [0:ni-1]) [I(i,0), O(i,0), O(i+1,0), I(i+1,0)]],
        [for (i = [0:ni-1]) [I(i,lv_m), I(i+1,lv_m), O(i+1,lv_m), O(i,lv_m)]]
    );
    faces = [for (q = quads) each [[q[0], q[1], q[2]], [q[0], q[2], q[3]]]];
    polyhedron(points = concat(bot, top), faces = faces, convexity = 4);
}

// plan outline of a bulge (u, v)
module bulge_outline_2d(P) {
    n = 2*lv_m;
    polygon([for (j = [0:n]) let (v = -(P[1]/2) * cos(180*j/n)) [b_edge(P, v), v]]);
}

// places children so that u runs towards +x, tip at (lv_slit_x - lv_len)
module bulge_place() {
    translate([lv_slit_x - lv_len, h_total - lv_y, 0])
        if (lv_side > 0) children();
        else translate([0, 0, t]) mirror([0, 0, 1]) children();
}

// the bulge as measured: this is the hole in the plate and the inside of the piece
P_IN  = [lv_len, lv_w, lv_crest, lv_h - t];

// Separate bulge piece in its own coordinates (u, v), underside at z = 0.
// Inside: P_IN, so its opening is exactly the hole in the plate.
// Outside: the same shape grown by the glue rim on all sides, standing on a
// vertical edge of height bulge_wall - so the rounded surface runs out to the
// outer edge of the rim (no ledge) and the underside is a flat rim of
// glue_rim round the opening.
glue_rim = glue_rim_print / print_scale;       // rim width at full size
P_OUT = [lv_len + 2*glue_rim, lv_w + 2*glue_rim, lv_crest + glue_rim, lv_h - t];
module bulge_piece() {
    difference() {
        translate([-glue_rim, 0, 0]) union() {
            linear_extrude(bulge_wall) bulge_outline_2d(P_OUT);
            bulge_solid(P_OUT, bulge_wall/2, bulge_wall);
        }
        bulge_solid(P_IN, -1, 0);
    }
}

// ---------------------------------------------------------------- tabs
tab_c = tab_clear_print / print_scale;         // clearance at full size

// one tab on the back face; x0..x1, z0..z1 in BODY coordinates (z = height)
module tab(x0, x1, z0, z1) {
    y0 = z0 - body_cover_z0;  y1 = z1 - body_cover_z0;
    hull() {
        translate([x0, y0, -(tab_depth - tab_lead)])
            cube([x1 - x0, y1 - y0, tab_depth - tab_lead + t/2]);
        translate([x0 + tab_lead, y0 + tab_lead, -tab_depth])
            cube([x1 - x0 - 2*tab_lead, y1 - y0 - 2*tab_lead, tab_lead]);
    }
}

module tabs_all() {
    for (s = [-1, 1]) {
        m = s < 0 ? 1 : 0;
        mirror([m, 0, 0]) {
            // under the top rim (between the screw bosses at 40 and 146)
            tab(70, 110, body_top_rim_z - tab_c - tab_w, body_top_rim_z - tab_c);
            // inside the frame side rim, above the screw boss at 544.  On the +x side
            // (below the cover window) it is shorter, to stay clear of the dia 14
            // cross hole in the body's rim (height 588, i.e. 581..595).
            tab(body_frame_x - tab_c - tab_w, body_frame_x - tab_c, 556, s > 0 ? 577 : 592);
            // inside the column rim
            tab(body_col_x - tab_c - tab_w, body_col_x - tab_c, 215, 265);
            // on top of the short horizontal rib (stops the cover sliding down)
            tab(58, 75, body_hrib_z + tab_c, body_hrib_z + tab_c + tab_w);
        }
    }
}

// ---------------------------------------------------------------- part
module cutouts() {
    union() {
        // 13 holes dia 5.3
        if (holes) for (p = hole_positions())
            translate([p[0], p[1], -1]) cylinder(d = d_hole, h = t + 2);

        // slot in the top edge
        translate([-slot_w/2, h_total - slot_d, -1])
            cube([slot_w, slot_d + 1, t + 2]);

        // window
        translate([win_x, h_total - win_top - win_h, -1])
            cube([win_w, win_h, t + 2]);

        // hole exactly where the bulge is (the bulge is a separate piece)
        if (bulge) bulge_place() translate([0, 0, -1])
            linear_extrude(t + 2) bulge_outline_2d(P_IN);
    }
}

module pokrywa_2240831() {
    difference() {
        union() {
            linear_extrude(t) outline();
        }
        cutouts();
    }
    if (tabs) tabs_all();
}

scale(print_scale) {
    if (part == "plate" || part == "assembly") pokrywa_2240831();
    if (part == "assembly")
        color("orange") bulge_place() translate([0, 0, t]) bulge_piece();
    if (part == "bulge") bulge_piece();
}
