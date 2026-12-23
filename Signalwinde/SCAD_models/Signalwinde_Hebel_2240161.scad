// Signalwinde - Hebel (Dzwignia) 2240161
// Drawing 224031 (Page14.pdf), forging St2.  Scale 1:1, dimensions in mm.
//
// Orientation: shaft bore along Z.  Z = 0 is the flat face that is common
// to lever plate and hub (the side the pin 2240171 sticks out of);
// the hub projects to +Z.  The lever eye points to +Y.

/* [Hub] */
hub_d       = 36;     // outer diameter of the hub
hub_len     = 17.5;   // length of the hub
bore_d      = 20;     // 20H9, fits shaft 2240081
hub_chamfer = 1;      // 1 x 45 deg on the free end of the hub

/* [Lever plate] */
plate_t   = 8;        // thickness of the lever plate
eye_r     = 10;       // R10 around the eye
eye_dist  = 27;       // bore axis -> eye hole
eye_d     = 6.2;      // hole for pin 2240171
csk_d     = 10.5;     // countersink diameter
csk_angle = 75;       // countersink, included angle

/* [Taper pin hole, drilled together with shaft 2240081] */
pin_d     = 5;        // nominal (small end) diameter
pin_taper = 1/50;     // taper 1:50, set to 0 for a plain 5 mm hole
pin_z     = 10;       // distance from the flat face

$fn = 96;
eps = 0.01;

csk_depth = (csk_d - eye_d) / 2 / tan(csk_angle / 2);

module lever_2240161() {
    difference() {
        union() {
            // lever plate: eye R10 joined tangentially to the hub circle
            linear_extrude(plate_t)
                hull() {
                    circle(d = hub_d);
                    translate([0, eye_dist]) circle(r = eye_r);
                }
            // hub with chamfer on the free end
            cylinder(d = hub_d, h = hub_len - hub_chamfer);
            translate([0, 0, hub_len - hub_chamfer])
                cylinder(d1 = hub_d, d2 = hub_d - 2*hub_chamfer,
                         h = hub_chamfer);
        }

        // shaft bore
        translate([0, 0, -eps])
            cylinder(d = bore_d, h = hub_len + 2*eps);

        // eye hole with countersink on the hub side
        translate([0, eye_dist, -eps])
            cylinder(d = eye_d, h = plate_t + 2*eps);
        translate([0, eye_dist, plate_t - csk_depth])
            cylinder(d1 = eye_d, d2 = csk_d + 2*eps*tan(csk_angle/2),
                     h = csk_depth + eps);

        // taper pin hole across the hub, through the bore axis
        translate([-hub_d/2 - 1, 0, pin_z])
            rotate([0, 90, 0])
                cylinder(d1 = pin_d - pin_taper,
                         d2 = pin_d + (hub_d + 1) * pin_taper,
                         h = hub_d + 2);
    }
}

lever_2240161();
