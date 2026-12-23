// =====================================================================
//  Zapadka (pawl) - part no. 2240221
//  Drawing 224041, Warszawskie Biuro Studiow i Projektow Budownictwa
//  Kolejowego, 1960.  Material: odkuwka St2 (steel forging).
//  Modelled 1:1, all dimensions in mm.
//
//  Coordinate system
//    X, Y : as in the drawing's main view (section A-A), origin on the
//           bore axis, seen from the hub end
//    Z    : along the bore axis, Z = 0 on the flat back face
//
//  Values marked [drawing] are dimensioned on the sheet.
//  Values marked [derived] follow from those by geometry.
//  Values marked [assumed] are not dimensioned and were scaled or chosen.
// =====================================================================

/* [Resolution] */
$fa = 1;
$fs = 0.25;

/* [Overall] */
plate_t   = 15;     // [drawing] thickness of the pawl plate
lug_t     = 27;     // [drawing] back face to top of the V lug
hub_len   = 35;     // [drawing] overall length along the bore

/* [Hub] */
bore_d    = 20;     // [drawing] 20H9
hub_d_big = 38;     // [drawing] 38, taken at the back face (Z = 0)
hub_d_end = 34;     // [drawing] dia 34 at the free end
hub_cham  = 1;      // [drawing] 1 x 45 deg

/* [Outline] */
r_out     = 45;     // [drawing] R45, head arc and nose arc
r_lobe    = 27;     // [drawing] R27, lobe opposite the nose
head_l    = 19;     // [drawing] head, left of centre
head_w    = 44;     // [drawing] head, overall width
y_low     = 13.5;   // [drawing] lower corners below the centre line

/* [V lug] */
lug_w     = 22;     // [drawing] width at the R45 arc
lug_ang   = 120;    // [drawing] included angle

/* [Nose / tooth] */
arm_ang   = 30;     // [derived] direction of the nose; stop face is square to it
face_dist = 27;     // [drawing] stop face to bore centre
tip_y     = 5;      // [drawing] tooth tip above the centre line
relief    = 4;      // [drawing] 4 deg relief of the tooth flank
crown_r   = 15;     // [drawing] r15 crowning of the flank (section B-B)
nose_y    = 12.5;   // [drawing] lower end of the nose arc, below centre
notch_x   = 28;     // [drawing] inner corner under the nose
notch_y   = 6.5;    // [drawing] same corner, below centre
notch_ang = 34;     // [drawing] flank from that corner, from vertical

/* [Holes] */
hole_z    = 22;     // [drawing] both cross holes, from the back face
pin_hole  = true;   // taper pin hole, "drilled at assembly"
pin_d     = 5;      // [drawing] taper pin dia 5 PN/M-85020 (modelled cylindrical)
m6_hole   = true;   // M6 tapped hole in the hub wall
m6_d      = 5.0;    // [assumed] tap drill for M6; set 6 for nominal size
m6_ang    = 210;    // [drawing] 30 deg below the centre line, lobe side

// ---------------------------------------------------------------------
//  Derived points of the outline
// ---------------------------------------------------------------------
function pol(r, a) = [r * cos(a), r * sin(a)];
function arc(r, a0, a1, n = 48) =
    [for (i = [0:n]) pol(r, a0 + (a1 - a0) * i / n)];

u  = [cos(arm_ang), sin(arm_ang)];           // along the nose
fl = arm_ang - relief;                       // tooth flank direction
f  = [cos(fl), sin(fl)];

// head arc, R45
A_ang = acos(-head_l / r_out);               // left end
E_ang = acos((head_w - head_l) / r_out);     // right end
E     = pol(r_out, E_ang);

// shoulder runs from E parallel to the nose until it meets the stop face
C1 = E - (E * u - face_dist) * u;

// tooth tip: on the stop face, tip_y above the centre line
T  = [(face_dist - tip_y * u[1]) / u[0], tip_y];

// tooth flank from T at (arm_ang - relief) out to the R45 nose arc
tb     = T * f;
tt     = -tb + sqrt(tb * tb + r_out * r_out - T * T);
P4     = T + tt * f;
P4_ang = atan2(P4[1], P4[0]);

// nose arc ends nose_y below the centre line
P3_ang = -asin(nose_y / r_out);
P3     = pol(r_out, P3_ang);

// corner under the nose and the 34 deg flank down to the lower corner
P2  = [notch_x, -notch_y];
P1  = [notch_x - (y_low - notch_y) * tan(notch_ang), -y_low];

// lobe: R27 from the lower corner up to the tangent from the head
L_ang = 180 + asin(y_low / r_lobe);
P1L   = pol(r_lobe, L_ang);
TL_ang = A_ang + acos(r_lobe / r_out);

// V lug
lug_top  = sqrt(r_out * r_out - lug_w * lug_w / 4);
lug_apex = lug_top - (lug_w / 2) / tan(lug_ang / 2);

function hub_r(z) = hub_d_big / 2 - (hub_d_big - hub_d_end) / 2 * z / hub_len;

// ---------------------------------------------------------------------
//  2D outlines
// ---------------------------------------------------------------------
module plate_2d() {
    polygon(concat(
        arc(r_out, A_ang, E_ang),          // head
        [C1, T],                           // shoulder, stop face
        arc(r_out, P4_ang, P3_ang, 24),    // tooth flank end, nose arc
        [P2, P1, [0, -y_low + 2], P1L],    // under the nose, lower corners
        arc(r_lobe, L_ang, TL_ang, 24)     // lobe, then tangent back to head
    ));
}

// Lower edges of the plate: they run from the two lower corners tangent
// onto the tapered hub at every height, so plate and hub blend without a
// step where the hub forms the bottom of the outline.
module plate_blend() {
    hull() {
        cylinder(r1 = hub_r(0), r2 = hub_r(plate_t), h = plate_t);
        translate(P1)  cylinder(r = 0.001, h = plate_t);
        translate(P1L) cylinder(r = 0.001, h = plate_t);
    }
}

module lug_2d() {
    k = 1 / tan(lug_ang / 2);
    intersection() {
        circle(r = r_out);
        polygon([[0, lug_apex], [30, lug_apex + 30 * k], [30, r_out + 5],
                 [-30, r_out + 5], [-30, lug_apex + 30 * k]]);
    }
}

// ---------------------------------------------------------------------
//  Solids
// ---------------------------------------------------------------------
// Material removed to crown the tooth flank with r15 across the thickness.
// The crest of the crown is the dimensioned flank line through T.
module crown_cut() {
    intersection() {
        translate(T) rotate(fl)
            difference() {
                translate([-8, -5, -1]) cube([40, 6, plate_t + 2]);
                translate([-9, -crown_r, plate_t / 2])
                    rotate([0, 90, 0]) cylinder(r = crown_r, h = 42);
            }
        // only on the nose side of the stop face
        rotate(arm_ang) translate([face_dist, -60, -2]) cube([60, 120, plate_t + 4]);
    }
}

module hub() {
    zc = hub_len - hub_cham;
    cylinder(r1 = hub_r(0), r2 = hub_r(zc), h = zc);
    translate([0, 0, zc])
        cylinder(r1 = hub_r(zc), r2 = hub_r(hub_len) - hub_cham, h = hub_cham);
}

module zapadka() {
    difference() {
        union() {
            difference() {
                union() {
                    linear_extrude(plate_t) plate_2d();
                    plate_blend();
                }
                crown_cut();
            }
            linear_extrude(lug_t) lug_2d();
            hub();
        }
        // bore 20H9
        translate([0, 0, -1]) cylinder(d = bore_d, h = hub_len + 2);
        // taper pin hole, across the hub on the centre line
        if (pin_hole)
            translate([0, 0, hole_z]) rotate([0, 90, 0])
                cylinder(d = pin_d, h = hub_d_big + 4, center = true);
        // M6 hole through the hub wall
        if (m6_hole)
            translate([0, 0, hole_z]) rotate([0, 0, m6_ang]) rotate([0, 90, 0])
                cylinder(d = m6_d, h = hub_d_big / 2 + 2);
    }
}

scale(1/5) zapadka();   // 1:5 print scale
