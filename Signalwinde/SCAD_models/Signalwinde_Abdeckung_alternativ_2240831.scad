// Signalwinde - Pokrywa (cover) 2240831
// Drawing 224121, sheet "Czesci od Nr 2240831 do Nr 2240871"
// Stock: bl. 2 x 312 x 547 - St37S - PN-57/H-92131
//
// Only part 2240831 is modelled. The spot-welded shields 2240841 (over the
// slot) and 2240851 (over the window) and their spot-weld marks are left off.
//
// Origin: bottom edge, on the centre line. X = width, Y = height, Z = thickness.
// Back face of the sheet is z = 0, front (outer) face is z = t.
// All dimensions in mm.

/* [Sheet] */
t        = 2;      // sheet thickness
w_top    = 312;    // width of upper part
w_bot    = 184;    // width of lower part
h_total  = 547;    // overall height
h_top    = 256;    // straight height of the upper (wide) part
h_taper  = 106;    // height of the tapered transition

/* [Holes: 13 x dia 5.3] */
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
lv_slit_x  = 142;   // centre line -> straight end line of the bulge (drawn slit)
lv_len     = 60;    // length from tip to the end line (measured; drawing: 36)
lv_w       = 50;    // width at the end line (measured; drawing: 44)
lv_y       = 202;   // top edge of sheet -> bulge axis
lv_crest   = 8;     // crest arc apex in front of the end line, towards the tip (measured)
lv_h       = 10;    // overall height at the crest apex, incl. sheet thickness (drawing)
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
// u = 0 at the tip, u = lv_len at the straight end line; v is across.
// Plan outline: half ellipse, closed by the straight end line.
lv_top = lv_len - lv_crest;                            // u of the crest apex
// radius of the bulge back along A-A (tangent to the sheet at the tip)
lv_R   = (lv_top*lv_top + pow(lv_h - t, 2)) / (2*(lv_h - t));
// crest arc in plan: chord lv_w on the end line, sagitta lv_crest
lv_Rc  = (pow(lv_w/2, 2) + lv_crest*lv_crest) / (2*lv_crest);

function lv_ell(u)   = (lv_w/2) * sqrt(max(1 - pow((lv_len - u)/lv_len, 2), 0)); // half width at u
function lv_edge(v)  = lv_len * (1 - sqrt(max(1 - pow(2*v/lv_w, 2), 0)));       // outline u at v
function lv_crestu(v) = lv_top + lv_Rc - sqrt(lv_Rc*lv_Rc - v*v);               // crest u at v
function lv_sag(u)   = lv_R - sqrt(lv_R*lv_R - u*u);                            // rise on the axis
// rise of the back (tip side of the crest)
function lv_back(u, v) =
    let (w = lv_ell(u), s = lv_sag(u))
    s < 1e-9 ? 0 :
    let (r = (w*w + s*s)/(2*s)) max(sqrt(max(r*r - v*v, 0)) - (r - s), 0);
// rise of the whole bulge: back up to the crest, then a straight ramp down
// to the end line
function lv_z(u, v) =
    let (uc = lv_crestu(v))
    u <= uc ? lv_back(u, v)
    : u >= lv_len ? 0
    : lv_back(uc, v) * (lv_len - u) / (lv_len - uc);

// Solid under the bulge surface, flat bottom at zb, top at lv_z + dz.
// k > 0 moves the end ramp towards the tip by k (used for the hollow, so the
// ramp keeps about the sheet thickness).
module bulge_solid(zb, dz, k = 0) {
    na = lv_n;                                 // stations tip -> crest
    nb = ceil(lv_n/3);                         // stations crest -> end line
    ni = na + nb;
    vmax = lv_w/2 - 0.001;                     // avoid the degenerate corners
    function V(j) = -vmax * cos(180*j/lv_m);
    function U(i, j) =
        let (ue = lv_edge(V(j)), uc = lv_crestu(V(j)))
        i <= na ? ue + (uc - ue) * pow(i/na, 2)
                : uc + (lv_len - uc) * (i - na)/nb;
    function Z(u, v) = k > 0 ? min(lv_z(u, v), lv_z(u + k, v)) : lv_z(u, v);
    nm = lv_m + 1;
    bot = [for (i = [0:ni], j = [0:lv_m]) [U(i,j), V(j), zb]];
    top = [for (i = [0:ni], j = [0:lv_m]) [U(i,j), V(j), Z(U(i,j), V(j)) + dz]];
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

// places children so that u runs towards +x, tip at (lv_slit_x - lv_len)
module bulge_place() {
    translate([lv_slit_x - lv_len, h_total - lv_y, 0])
        if (lv_side > 0) children();
        else translate([0, 0, t]) mirror([0, 0, 1]) children();
}

// ---------------------------------------------------------------- part
module cutouts() {
    union() {
        // 13 holes dia 5.3
        for (p = hole_positions())
            translate([p[0], p[1], -1]) cylinder(d = d_hole, h = t + 2);

        // slot in the top edge
        translate([-slot_w/2, h_total - slot_d, -1])
            cube([slot_w, slot_d + 1, t + 2]);

        // window
        translate([win_x, h_total - win_top - win_h, -1])
            cube([win_w, win_h, t + 2]);

        // hollow under the bulge (open to the back of the sheet)
        if (bulge) bulge_place() bulge_solid(-1, 0, t/2);
    }
}

module pokrywa_2240831() {
    difference() {
        union() {
            linear_extrude(t) outline();
            if (bulge) bulge_place() bulge_solid(t/2, t);
        }
        cutouts();
    }
}

pokrywa_2240831();
