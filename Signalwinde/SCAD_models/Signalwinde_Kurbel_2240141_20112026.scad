// =====================================================================
//  Fork lever 2240141 (Dzwignia, forging, St2)  --  drawing 224031
//  (Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego, 1960)
//
//  Units: mm, scale 1:1.
//
//  Coordinate system (X/Y as in the drawing's front view)
//    Z  = shaft axis (bore axis). z = 0 is the plain face of the lever
//         (left face in the side view); the raised pad around the fork
//         eye is on the +Z side.
//    Y  = from the shaft bore centre (0,0) to the fork eye (0,37.5)
//    X  = to the right in the front view
// =====================================================================

/* [General] */
// overall scale factor, e.g. 1/87 for H0
scale_factor = 1;

/* [Outline] */
ctr_dist   = 37.5;   // centre distance shaft bore - fork eye
hub_r      = 17;     // R17 around the shaft bore
eye_r      = 13;     // fork end, 26 wide
hub_thk    = 21;     // thickness at the hub
total_thk  = 22.5;   // thickness over the pad at the fork eye
                     // (pad stands 1.5 proud of the hub face)

/* [Bores] */
bore_d     = 20;     // 20 H9, fits shaft 2240081
eye_d      = 13;     // 13 H9, for pin 2240151

/* [Fork slot] */
slot_w     = 10;     // slot width
slot_z0    = 5;      // plain-side prong thickness (22.5 - 7.5 - 10)
slot_floor = 15;     // slot floor, above the shaft bore centre

/* [Cross holes] */
// taper-pin hole 5 mm, taper 1:50, through hub and shaft, along X
pin_d      = 5;      // diameter at the small end
pin_taper  = 1/50;
pin_z      = 10.5;   // from the plain face (mid-thickness of the hub)
// 4 mm hole in the thick prong, drilled together with pin 2240151
lock_d     = 4;
lock_inset = 3.5;    // from the pad face

/* [Resolution] */
$fn = 120;

eps = 0.01;

module outline() {
    hull() {
        circle(r = hub_r);
        translate([0, ctr_dist]) circle(r = eye_r);
    }
}

module blank() {
    linear_extrude(hub_thk) outline();
    // raised circular pad around the fork eye
    translate([0, ctr_dist, 0]) cylinder(r = eye_r, h = total_thk);
}

module slot() {
    translate([-hub_r - 1, slot_floor, slot_z0])
        cube([2 * hub_r + 2, ctr_dist + eye_r, slot_w]);
}

// taper-pin hole across the hub; small end at -X
module pin_hole() {
    l = hub_r + 3;
    translate([0, 0, pin_z]) rotate([0, 90, 0])
        cylinder(d1 = pin_d - (l - hub_r) * pin_taper,
                 d2 = pin_d + (l + hub_r) * pin_taper,
                 h = 2 * l, center = true);
}

// 4 mm locking hole across the thick prong, through the eye bore
// (its edge is exactly level with the hub face under the pad; the eps
// offset keeps the two surfaces from touching along a line, which
// would make the mesh non-manifold)
module lock_hole() {
    translate([0, ctr_dist, total_thk - lock_inset - eps]) rotate([0, 90, 0])
        cylinder(d = lock_d, h = 2 * eye_r + 2, center = true);
}

module lever_2240141() {
    difference() {
        blank();
        translate([0, 0, -eps]) cylinder(d = bore_d, h = hub_thk + 2 * eps);
        translate([0, ctr_dist, -eps])
            cylinder(d = eye_d, h = total_thk + 2 * eps);
        slot();
        pin_hole();
        lock_hole();
    }
}

scale(scale_factor) lever_2240141();
