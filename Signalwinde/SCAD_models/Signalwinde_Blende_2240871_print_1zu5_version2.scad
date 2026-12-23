// Signalwinde - Zaslona (Blende / shield) 2240871  --  PRINT VERSION, scale 1:5
//
// Differences to the 1:1 model Signalwinde_Blende_2240871.scad:
//   * scaled 1:5 (scale_factor)
//   * the lip at the top edge of the notch is bent to the INSIDE (back, same side
//     as the rim) instead of to the front, and is only 1.5 mm long, measured
//     beyond the back face of the sheet (before scaling); no bend radius on it
//   * rim wall thickness doubled (rim_t = 2 x sheet thickness), thickened to the
//     inside, outer contour unchanged
//   * flat sheet 2 mm thick instead of 1.5 (plate_t), thickened to the back;
//     front face stays at z = 0, the lip is as thick as the sheet
//   All dimensions below are 1:1 values (before scaling).
//
// Drawing 224121 (Page23), scale 1:2, blank: sheet 1.5 x 228 x 248, St37
// Model at 1:1, all dimensions in mm.
//
// Orientation as in the front view of the drawing:
//   X to the right, Y up, origin on the intersection of axes C-C and D.
//   Front face of the sheet at z = 0, sheet body in z = [-t, 0].
//   Rim (flange) points to the back (-z), tab at the notch points to the front (+z).

/* [Sheet] */
t        = 1.5;    // sheet thickness
r_in     = 1;      // inner bend radius (section C-C: "1")

/* [Outline] */
R        = 110;    // outline radius (overall width 220)
h_left   = 104;    // straight left edge below axis C-C
plate_t  = 2;      // thickness of the flat sheet (print version; drawing: 1.5)
rim_t    = 2 * t;  // rim wall thickness (print version: doubled)
rim_h    = 15;     // rim height over all, incl. sheet (section C-C)
rim_end  = 53;     // rim on the lower right arc ends 53 from axis D (section C-C)

/* [Reduced rim, lower left edge] */
low_h    = 4.5;    // reduced rim height over all (view D-C)
low_len  = 55;     // length of reduced rim, measured from the bottom edge (view D-C)

/* [Slot] */
slot_w   = 66;     // wide slot
notch_w  = 42;     // narrow notch
notch_top= 35;     // top of notch above axis C-C
notch_h  = 30;     // height of narrow notch  -> shoulder 5 above axis C-C
corner_r = 2;      // rounded shoulder corner of the slot (drawn, not dimensioned; 0 = sharp)

/* [Tab] */
tab_inside = true; // true: lip bent to the back (print version), false: to the front as drawn
tab_len  = tab_inside ? 1.5 : 9;   // lip length: inside -> beyond the back face, outside -> in front of the front face

/* [Output] */
scale_factor = 1/5;

$fa = 1;
$fs = 0.4;

r_out    = r_in + t;                    // outer bend radius
a_end    = -acos(rim_end / R);          // angle where the rim ends on the lower right arc
a_slot   = -acos((slot_w / 2) / R);     // angle where the arc meets the slot edge
shoulder = notch_top - notch_h;         // y of slot shoulder
big      = 4 * R;

// ---------- 2D helpers ----------

// wedge between two angles (a1 < a2, span < 180)
module wedge(a1, a2, r = big) {
    polygon([[0, 0], [r * cos(a1), r * sin(a1)], [r * cos(a2), r * sin(a2)]]);
}

// slot: 66 wide up to the shoulder, 42 wide notch above it
module slot_2d() {
    difference() {
        union() {
            translate([-slot_w / 2, -big]) square([slot_w, big + shoulder]);
            translate([-notch_w / 2, shoulder - 1]) square([notch_w, notch_h + 1]);
        }
        // rounded outer shoulder corners (material stays in the corner)
        if (corner_r > 0)
            for (s = [-1, 1]) scale([s, 1])
                translate([slot_w / 2 - corner_r, shoulder - corner_r])
                    difference() {
                        square([corner_r + 1, corner_r + 1]);
                        circle(r = corner_r);
                    }
    }
}

// flat part of the sheet (everything inside the bend lines)
module plate_2d() {
    difference() {
        union() {
            circle(r = R - r_out);                              // inside the rim
            intersection() {                                    // lower right arc without rim
                circle(r = R);
                wedge(a_slot - 5, a_end);
            }
            translate([-(R - r_out), -h_left])                  // lower left rectangle
                square([R - r_out - slot_w / 2 + 1, h_left]);
        }
        slot_2d();
        // straight bottom edge on the left of the slot
        translate([-big, -big - h_left]) square([big, big]);
    }
}

// rim cross section: x = distance from centre, y = z of the model
// outer corner rounded with r_out, wall rim_t thick, solid inside corner
module rim_profile(h) {
    // rounded outer corner
    translate([R - r_out, -r_out])
        intersection() {
            circle(r = r_out);
            square([r_out + 1, r_out + 1]);
        }
    // fill between corner and inner wall face
    if (rim_t > r_out)
        translate([R - rim_t, -r_out]) square([rim_t - r_out, r_out]);
    // straight wall
    if (h > r_out)
        translate([R - rim_t, -h]) square([rim_t, h - r_out]);
}

// ---------- 3D parts ----------

module plate() {
    translate([0, 0, -plate_t]) linear_extrude(plate_t) plate_2d();
}

// rim along the arc: from the end on the lower right, over the top, to the left end of axis C-C
module rim_arc() {
    rotate([0, 0, a_end])
        rotate_extrude(angle = 180 - a_end)
            rim_profile(rim_h);
}

// rim along the straight left edge; reduced to low_h over the lowest low_len
module rim_left() {
    // full height
    translate([0, 0, 0]) rotate([90, 0, 0])
        linear_extrude(h_left - low_len) scale([-1, 1]) rim_profile(rim_h);
    // reduced height
    translate([0, -(h_left - low_len), 0]) rotate([90, 0, 0])
        linear_extrude(low_len) scale([-1, 1]) rim_profile(low_h);
}

// tab bent to the front at the top edge of the notch
module tab() {
    translate([-notch_w / 2, 0, 0])
        rotate([90, 0, 90])            // profile: x -> model y, y -> model z
            linear_extrude(notch_w) {
                // bend, quarter ring, centre above the tab / in front of the sheet
                translate([notch_top + r_out, r_in])
                    intersection() {
                        difference() {
                            circle(r = r_out);
                            circle(r = r_in);
                        }
                        translate([-r_out - 1, -r_out - 1]) square([r_out + 1, r_out + 1]);
                    }
                // straight part of the tab
                translate([notch_top, r_in]) square([t, tab_len - r_in]);
            }
}

// sheet above the notch has to end at the bend line of the tab
module tab_relief() {
    translate([-notch_w / 2, notch_top - 1, -t - 1])
        cube([notch_w, r_out + 1, t + 2]);
}

// short straight lip to the back at the top edge of the notch (print version)
module tab_in() {
    translate([-notch_w / 2, notch_top, -plate_t - tab_len])
        cube([notch_w, plate_t, tab_len + plate_t / 2]);
}

module zaslona_2240871() {
    if (tab_inside) {
        plate();
        tab_in();
    } else {
        difference() {
            plate();
            tab_relief();
        }
        tab();
    }
    rim_arc();
    rim_left();
}

scale(scale_factor) zaslona_2240871();
