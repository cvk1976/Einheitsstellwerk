// =====================================================================
//  Korba (crank) 2240541  -  odkuwka St2
//  Modelled from drawing 224071 "Czesci od Nr 2240531 do Nr 2240601"
//  with Widelki (fork) 2240391  -  flat 12 x 8 ... 33, St37
//  Modelled from drawing 224051 "Czesci od Nr 2240291 do Nr 2240411"
//  (Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego, 1960)
//
//  All dimensions in mm, nominal (fits 16H9 / 6H9 / 40f8 not applied).
//
//  Coordinate system
//    X : along the flat bar, origin at the 16H9 hub hole, arm towards -X
//    Y : width direction (part is symmetric about Y = 0)
//    Z : up; underside of the flat bar is Z = 0
// =====================================================================

/* [Widths - see note in WIDTHS below] */
head_w   = 40;     // hub width                      (A-A: 40f8)
bar_w    = 36;     // flat bar with fork lug         (A-A: 36)
arm_w    = 32;     // inclined arm at its end hole   (aux. view: 2 x R16; measured on part)
end_r    = 16;     // rounded arm end                (aux. view: "16")

/* [Side elevation] */
t          = 10;   // plate thickness
hub_d      = 16;   // 16H9 hub hole
hub_z      = 14;   // hub hole axis above bar underside
hub_r      = 16;   // hub outside radius
hub_fil_r  = 10;   // concave fillet, bar top -> hub
head_x0    = 18;   // 40 wide head starts 18 before the hub axis
bend_x     = 100;  // hub axis -> bend vertex (underside lines)
bend_ang   = 30;   // arm drops 30 deg below the bar
bend_ro    = 22;   // outer bend radius (inner = bend_ro - t)
arm_len    = 170;  // bend vertex -> arm tip, along arm underside

/* [Latch nose on the hub] */
nose_ang   = 30;   // inclined machined face, deg above horizontal
face_off   = 14;   // face distance from hub axis    (scaled from drawing)
nose_from  = 22;   // nose starts 22 from hub axis, along the face
nose_len   = 7;    // nose length
nose_h     = 4;    // nose height above the face
nose_r     = 20;   // back radius of the nose
nose_c_off = 14.7; // R20 centre distance below hub axis (scaled from drawing)

/* [Fork lug] */
lug_x      = 32;   // lug axis before hub axis
lug_dz     = 24;   // lug hole below hub axis
lug_d      = 6;    // 6H9 lug hole
lug_r      = 7;    // lug end radius
lug_taper  = 30;   // included angle of lug flanks
lug_slot   = 16.5; // fork slot width
lug_fil_r  = 1.5;  // root fillet (not dimensioned, scaled from drawing)

/* [Holes] */
h1_x   = 55;       // dia 6.2 hole before hub axis (32 + 23)
h1_d   = 6.2;      // through hole (countersink 12/90 deg on the top face removed)
h2_d   = 12.2;     // arm end hole
h2_cs  = 16;       // 90 deg countersink dia, on the UNDERSIDE of the arm

/* [Fork 2240391] */
fk_w      = 12;    // head width (along the bar, X)
fk_t      = 8;     // head thickness (along the bore axes, Y)
fk_r      = 6;     // rounded head end
fk_hole_h = 12;    // shoulder -> 5H9 hole axis
fk_hole_d = 5;     // 5H9 hole
fk_slot   = 2.5;   // slot width, central in the 8 thickness
fk_slot_d = 14;    // slot depth from the rounded end
fk_pin_d  = 6;     // shank diameter
fk_pin_l  = 15;    // shank length

/* [Assembly] */
part       = "assembly"; // [assembly, korba, fork]
pin_flush  = true;  // true: shank ends flush with the bar top face (riveted over);
                    // false: full 15 long shank, stands 5 proud of the top face

/* [Output scale / print version] */
out_scale  = 1;     // 1 = full size; 1/5 = 1:5 print
print_fork = false; // true: fork slot doubled in width and each fork side
                    // doubled in thickness (1:5 print convention)

/* [Resolution] */
$fa = 2;
$fs = 0.25;
bend_steps = 16;

// ---------------------------------------------------------------------
//  WIDTHS
//    * section A-A is cut through the flat bar at the lug: bar 36, hub 40
//    * the auxiliary view shows the arm end: R16, i.e. 32 wide at the hole
//    * measured on the physical part: the bar is still 36 wide at the bend
//      and the arm tapers evenly from there down to 32 at the end hole
// ---------------------------------------------------------------------

eps = 0.01;
BIG = 500;

// ---------- derived ----------
// fork head as built: drawing size, or the thickened print version
fk_side   = (fk_t - fk_slot) / 2;                      // one fork side
fk_slot_e = print_fork ? 2 * fk_slot : fk_slot;
fk_t_e    = print_fork ? fk_slot_e + 4 * fk_side : fk_t;
bend_ri  = bend_ro - t;
bend_tan = bend_ri * tan(bend_ang / 2);     // vertex -> tangent point
bend_cx  = -bend_x + bend_tan;              // bend centre (x)
bend_cz  = -bend_ri;                        // bend centre (z)
hole2_u  = arm_len - end_r;                 // vertex -> arm hole, along arm

H   = [0, hub_z];                           // hub axis in the XZ profile
// hub fillet: circle r=hub_fil_r tangent to bar top and to the hub circle
fil_c  = [-sqrt(pow(hub_r + hub_fil_r, 2) - pow(t + hub_fil_r - hub_z, 2)),
          t + hub_fil_r];
fil_t  = H + (fil_c - H) * hub_r / (hub_r + hub_fil_r);   // tangent pt on hub
// nose back radius: centre placed so the arc ends exactly at the nose tip
nose_ca = nose_from + nose_len
          - sqrt(pow(nose_r, 2) - pow(face_off + nose_h - nose_c_off, 2));
// lug: half width at the bar underside so the flanks are tangent to lug_r
lug_cz  = hub_z - lug_dz;
lug_hw  = lug_r / cos(lug_taper / 2) - lug_cz * tan(lug_taper / 2);

// ---------- helpers ----------
// extrude an XZ side profile symmetrically along Y
module side(w) { rotate([90, 0, 0]) linear_extrude(height = w, center = true) children(); }
// 2D frame along / perpendicular to the inclined face, origin on hub axis
module face_frame() { translate(H) rotate(nose_ang) children(); }

// ---------- 2D side profiles (X right, Z up) ----------
module hub_fillet_2d() {
    difference() {
        polygon([[fil_c[0], t], [fil_t[0], t], fil_t]);
        translate(fil_c) circle(r = hub_fil_r);
    }
}

module head_2d() {
    intersection() {
        difference() {
            union() {
                hull() {
                    translate(H) circle(r = hub_r);
                    face_frame() translate([nose_ca, -nose_c_off]) circle(r = nose_r);
                }
                translate([-head_x0, 0]) square([head_x0, hub_z]);
                hub_fillet_2d();
            }
            // everything below the inclined face, up to where the nose starts
            face_frame() translate([-BIG, -BIG]) square([BIG + nose_from, BIG - face_off]);
        }
        // underside of the nose
        face_frame() translate([-BIG, -(face_off + nose_h)]) square([2 * BIG, BIG]);
        // 40 wide head exists only for x >= -head_x0, z >= 0
        translate([-head_x0, 0]) square([BIG, BIG]);
    }
}

module bar_2d() {
    translate([bend_cx, 0]) square([-bend_cx - head_x0 + 5, t]);
    hub_fillet_2d();
}

module lug_2d() {
    // closing (offset out, then in) puts lug_fil_r fillets in the root corners
    offset(r = -lug_fil_r) offset(r = lug_fil_r) {
        hull() {
            translate([-lug_x, lug_cz]) circle(r = lug_r);
            translate([-lug_x - lug_hw, -eps]) square([2 * lug_hw, eps]);
        }
        translate([-lug_x - lug_hw - 4 * lug_fil_r, 0])
            square([2 * lug_hw + 8 * lug_fil_r, t / 2]);
    }
}

// ---------- solids ----------
module bend() {
    // bend_ang sweep at constant bar_w
    for (i = [0 : bend_steps - 1]) hull() {
        for (k = [i, i + 1]) {
            f = k / bend_steps;
            w = bar_w;
            translate([bend_cx, 0, bend_cz]) rotate([0, -(90 + bend_ang * f), 0])
                translate([bend_ri, -w / 2, -eps]) cube([t, w, 2 * eps]);
        }
    }
}

// arm frame: origin at the bend vertex, arm runs along local -X,
// local Z = 0 is the arm underside, local Z = t its top face
module arm_frame() { translate([-bend_x, 0, 0]) rotate([0, -bend_ang, 0]) children(); }

module arm() {
    // straight taper: bar_w at the end of the bend -> arm_w at the hole.
    // The first 0.1 mm stays at bar_w so the last slab of the bend sits fully
    // inside the arm (otherwise a 0.00015 mm step is left at the joint, which
    // collapses into zero-area triangles in the STL).
    arm_frame() linear_extrude(height = t) {
        polygon([[-bend_tan,  bar_w / 2], [-bend_tan - 0.1,  bar_w / 2],
                 [-hole2_u,  arm_w / 2], [-hole2_u, -arm_w / 2],
                 [-bend_tan - 0.1, -bar_w / 2], [-bend_tan, -bar_w / 2]]);
        translate([-hole2_u, 0]) circle(r = end_r);
    }
}

module body() {
    side(head_w) head_2d();
    side(bar_w)  bar_2d();
    bend();
    arm();
    difference() {                                   // fork lug
        side(bar_w) lug_2d();
        translate([-lug_x - BIG / 2, -lug_slot / 2, -BIG]) cube([BIG, lug_slot, BIG]);
    }
}

module holes(shank_hole = true) {
    // 16H9 hub hole
    translate([0, 0, hub_z]) rotate([90, 0, 0])
        cylinder(d = hub_d, h = head_w + 2, center = true);
    // 6H9 hole through both fork ears
    translate([-lug_x, 0, lug_cz]) rotate([90, 0, 0])
        cylinder(d = lug_d, h = bar_w + 2, center = true);
    // dia 6.2 plain through hole for the shank of fork 2240391
    if (shank_hole) translate([-h1_x, 0, -1]) cylinder(d = h1_d, h = t + 2);
    // dia 12.2 / 16 - 90 deg, countersunk from the arm underside
    arm_frame() translate([-hole2_u, 0, 0]) {
        translate([0, 0, -1]) cylinder(d = h2_d, h = t + 2);
        translate([0, 0, -eps])
            cylinder(d1 = h2_cs + 2 * eps, d2 = h2_d, h = (h2_cs - h2_d) / 2 + eps);
    }
}

module korba_2240541(shank_hole = true) {
    difference() {
        body();
        holes(shank_hole);
    }
}

// ---------- fork 2240391 ----------
// own frame: origin on the shank axis at the shoulder, shank along +Z,
// head along -Z, 5H9 hole axis along Y, slot plane normal to Y
// sink > 0 lets the head run up into the part it is fused with
module widelki_2240391(pin_l = fk_pin_l, pin_d = fk_pin_d, sink = 0) {
    difference() {
        union() {
            rotate([90, 0, 0]) linear_extrude(height = fk_t_e, center = true) hull() {
                translate([0, -fk_hole_h]) circle(r = fk_r);
                translate([-fk_w / 2, -eps]) square([fk_w, eps + sink]);
            }
            if (pin_l > 0) translate([0, 0, -1]) cylinder(d = pin_d, h = pin_l + 1);
        }
        // 5H9 hole through both ears
        translate([0, 0, -fk_hole_h]) rotate([90, 0, 0])
            cylinder(d = fk_hole_d, h = fk_t_e + 2, center = true);
        // 2.5 slot, 14 deep from the rounded end
        translate([-fk_w, -fk_slot_e / 2, -(fk_hole_h + fk_r) - 1])
            cube([2 * fk_w, fk_slot_e, fk_slot_d + 1]);
    }
}

// fork seated against the bar underside, shank up through the dia 6.2 hole.
// In the fused assembly the dia 6.2 hole is simply not cut, and the fork head
// runs 1 mm up into the solid bar. (Earlier versions cut the hole and plugged
// it with a shank of exactly the hole diameter: the two coincident cylinder
// walls left zero-thickness seams = non-manifold edges in the STL.)
module assembly() {
    union() {
        korba_2240541(shank_hole = false);
        translate([-h1_x, 0, 0])
            widelki_2240391(pin_l = pin_flush ? 0 : fk_pin_l, sink = 1);
    }
}

scale(out_scale) {
    if (part == "korba")      korba_2240541();
    else if (part == "fork")  widelki_2240391();
    else                      assembly();
}
