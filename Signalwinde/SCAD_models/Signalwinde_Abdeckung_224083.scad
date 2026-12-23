// Pokrywa (cover) 224083-1  --  drawing sheet 224121
// Material: sheet 2 x 312 x 547, St37S, PN-57/H-92131
// Units: mm.  Origin: bottom edge, on the centre line, back face of sheet.
// X = across, Y = up (as in the front view), Z = sheet thickness / louvre side.

/* [Sheet] */
t        = 2;      // sheet thickness
W_top    = 312;    // width of upper section
W_bot    = 184;    // width of lower section
H_total  = 547;    // overall height
H_upper  = 256;    // height of the full-width upper section
H_taper  = 106;    // height of the tapered transition

/* [Holes: 13 x dia 5.3] */
hole_d   = 5.3;
edge     = 8;      // top row / bottom row distance from the edge

/* [Slot at top centre (covered by 224084-1)] */
slot_w   = 17;
slot_h   = 47;

/* [Rectangular window (covered by 224085-1)] */
win_x    = 102;    // centre line to near edge of window
win_w    = 36;
win_top  = 33;     // top edge of sheet to top of window
win_h    = 50;

/* [Pressed louvre, section A-A] */
louv_x   = 142;    // centre line to the slit (straight edge)
louv_len = 36;     // length of the pressed tongue
louv_w   = 44;     // width at the slit
louv_y   = 202;    // top hole row down to louvre axis
louv_R   = 86.5;   // forming radius (outer face); gives ~10 mm total rise

$fn = 48;
eps = 0.01;

// ---------------------------------------------------------------- outline
module outline() {
    yb = H_total - H_upper - H_taper;          // top of the narrow section
    polygon([
        [-W_bot/2, 0], [ W_bot/2, 0],
        [ W_bot/2, yb],
        [ W_top/2, yb + H_taper],
        [ W_top/2, H_total], [-W_top/2, H_total],
        [-W_top/2, yb + H_taper],
        [-W_bot/2, yb]
    ]);
}

// hole rows, measured downwards from the top edge: 8 / 130 / 118 / 126 / 157
function hole_pts() =
    let (y1 = H_total - edge,
         y2 = y1 - 130,
         y3 = y2 - 118,
         y4 = y3 - 126,
         y5 = y4 - 157)
    [ [-146, y1], [-40, y1], [40, y1], [146, y1],
      [-146, y2], [146, y2],
      [-146, y3], [146, y3],
      [ -84, y4], [ 84, y4],
      [ -84, y5], [  0, y5], [84, y5] ];

// ---------------------------------------------------------------- louvre
louv_cy = H_total - edge - louv_y;             // louvre axis height

// half-width of the tongue at distance s from its tip (half ellipse)
function louv_hw(s) = (louv_w/2) * sqrt(max(0, 1 - pow(1 - s/louv_len, 2)));
// rise of the centre line: arc of radius louv_R, tangent to the sheet at the tip
function louv_rise(s) = louv_R - sqrt(louv_R*louv_R - s*s);

module louvre_footprint() {
    n = 40;
    polygon(concat(
        [ for (i = [0:n]) let (s = louv_len*i/n) [louv_x - louv_len + s,  louv_hw(s)] ],
        [ for (i = [n:-1:0]) let (s = louv_len*i/n) [louv_x - louv_len + s, -louv_hw(s)] ]
    ));
}

// one thin cross-section slice of the pressed bulge (solid from z=0 up to the form)
module louvre_slice(s, extra = 0) {
    hw = louv_hw(s);
    h  = louv_rise(s);
    m  = 16;
    translate([louv_x - louv_len + s, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = eps + extra)
                polygon(concat(
                    [ for (j = [0:m]) let (v = -1 + 2*j/m) [v*hw, h*(1 - v*v) + eps] ],
                    [ [hw, -eps], [-hw, -eps] ]
                ));
}

// solid bulge: hull of consecutive slices
module louvre_bulge(extra = 0) {
    n = 24;
    s0 = 0.4;                                   // avoid the degenerate tip
    for (i = [0:n-1]) {
        a = s0 + (louv_len - s0)*i/n;
        b = s0 + (louv_len - s0)*(i+1)/n;
        hull() {
            louvre_slice(a);
            louvre_slice(b, (i == n-1) ? extra : 0);
        }
    }
}

// sheet-thick shell of the pressed tongue, open at the slit
module louvre_shell() {
    difference() {
        union() {
            linear_extrude(height = t) louvre_footprint();
            translate([0, 0, t]) louvre_bulge();
        }
        translate([0, 0, -eps]) louvre_bulge(extra = 1);   // hollow underneath
    }
}

// ---------------------------------------------------------------- part
module pokrywa() {
    union() {
        difference() {
            linear_extrude(height = t) outline();

            // 13 holes dia 5.3
            for (p = hole_pts())
                translate([p[0], p[1], -1]) cylinder(d = hole_d, h = t + 2);

            // slot, open to the top edge
            translate([-slot_w/2, H_total - slot_h, -1])
                cube([slot_w, slot_h + 1, t + 2]);

            // rectangular window
            translate([win_x, H_total - win_top - win_h, -1])
                cube([win_w, win_h, t + 2]);

            // opening under the louvre
            translate([0, louv_cy, -1])
                linear_extrude(height = t + 2) louvre_footprint();
        }
        translate([0, louv_cy, 0]) louvre_shell();
    }
}

pokrywa();
