// Rygiel (latch bar) - part 2240551
// Source: drawing 224071, "Czesci od Nr 2240531 do Nr 2240601",
//         Warszawskie Biuro Studiow i Projektow Budownictwa Kolejowego
// Stock:  square bar 16 x ~130, steel St6, PN-55/H-93201
// Units:  millimetres, modelled 1:1
//
// Axes: X = length, Y = thickness, Z = height. Origin at the lower left
// corner of the side view, centred on the thickness.

/* [Overall] */
length      = 106;   // overall length
height      = 24;    // height of the upright leg
thickness   = 15.5;  // thickness (plan view)

/* [Upright leg and arm] */
leg_width   = 12;    // width of the upright leg
arm_height  = 12;    // height of the horizontal arm
heel_radius = 6;     // radius on the lower left outside corner
end_radius  = 4;     // plan-view corner radius at the free end

/* [Slot 6H9 in the upright leg] */
slot_width  = 6;     // 6H9
slot_length = 15;    // overall length, round ends
slot_top    = 3;     // from top of leg to top of slot
slot_x      = 6;     // slot centreline from the left face

/* [Notch in the underside of the arm] */
notch_start = 6 + 65;  // from the left face
notch_width = 20;
notch_depth = 6;

/* [Output] */
scale_factor = 1;    // e.g. 1/87 for H0
$fn = 96;

eps = 0.01;

// Side-view outline (X-Z plane)
module side_profile() {
    difference() {
        union() {
            // upright leg, with the heel radius
            hull() {
                translate([heel_radius, heel_radius]) circle(r = heel_radius);
                translate([leg_width - eps, 0]) square([eps, eps]);
                translate([0, height - eps]) square([leg_width, eps]);
            }
            // horizontal arm (starts clear of the heel radius)
            translate([heel_radius, 0])
                square([length - heel_radius, arm_height]);
        }
        // notch in the underside
        translate([notch_start, -eps])
            square([notch_width, notch_depth + eps]);
        // obround slot
        hull() {
            translate([slot_x, height - slot_top - slot_width / 2])
                circle(d = slot_width);
            translate([slot_x, height - slot_top - slot_length + slot_width / 2])
                circle(d = slot_width);
        }
    }
}

// Plan-view outline (X-Y plane): square at the leg end, R4 corners at the free end
module plan_profile() {
    hull() {
        translate([0, -thickness / 2]) square([eps, thickness]);
        for (s = [-1, 1])
            translate([length - end_radius, s * (thickness / 2 - end_radius)])
                circle(r = end_radius);
    }
}

module rygiel() {
    intersection() {
        // side profile extruded through the thickness
        translate([0, thickness / 2, 0])
            rotate([90, 0, 0])
                linear_extrude(height = thickness)
                    side_profile();
        // plan profile extruded through the height
        linear_extrude(height = height)
            plan_profile();
    }
}

scale(scale_factor) rygiel();
