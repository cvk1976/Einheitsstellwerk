// Korpus 2240421  (drawing 224061, "Czesci od Nr 2240421 do Nr 2240521")
// Forging St4 - body with spring bore, claw-clutch face, mounting foot and clevis.
// Units: mm, scale 1:1.
//
// Coordinate system
//   X : along the bore axis, X = 0 at the clutch face (left end of the section view)
//   Y : across (left/right in the front view)
//   Z : up; Z = 0 is the bore axis, the foot points to -Z
//
// Values marked (drawing) are dimensioned on the sheet; values marked (derived)
// are not dimensioned and were taken from the geometry of the three views.

/* [Resolution] */
$fn = 120;

/* [Options] */
with_tapped_holes = true;   // M4 holes (modelled as plain tap-drill holes)
m4_drill          = 3.3;    // M4 tap drill

/* [Nose / clutch face] */
nose_d        = 52;    // (drawing) dia 52
nose_len      = 9;     // (drawing) 9
wall_t        = 10;    // (drawing) 10  end wall thickness
hole_d        = 24;    // (drawing) dia 24H9 through the end wall
claw_inner_d  = 32;    // (drawing) dia 32
claw_h        = 5;     // (drawing) 5
claw_ang_tip  = 68;    // (drawing) 68 deg - gap between the claws at the face
claw_ang_root = 48;    // (drawing) 48 deg - gap between the claws at their root

/* [Body] */
body_len   = 74;       // (drawing) 74
bore_d     = 39;       // (drawing) dia 39
body_w     = 60;       // (drawing) 60  -> outer radius 30
axis_drop  = 4.5;      // (drawing) 4.5 body outer radius is centred on the pin axis
flat_z     = -27.5;    // (drawing) 27.5 underside flat
top_step   = 0;        // (derived) how far the body top stands above the dia 52 nose;
                       // 0 = flush as in the side view, e.g. 0.3 for a small step down to the nose

/* [Foot] */
foot_x0    = 9;        // (drawing) 9
foot_len   = 46;       // (drawing) 46
foot_w     = 34;       // (drawing) 34
foot_z     = -39.5;    // (drawing) 39.5
foot_slot  = 16;       // (drawing) 16
foot_hole_x1   = 9;    // (drawing) 9  first hole from the start of the foot
foot_hole_dx   = 31;   // (drawing) 31
foot_hole_y    = 12;   // (drawing) 12
foot_hole_depth = 14;  // (drawing) 14

/* [Radial M4 holes] */
rad_hole_x    = 12;    // (drawing) 12
rad_hole_span = 24;    // (drawing) 24 between the two holes

/* [Clevis] */
pin_x        = 74 + 18; // (drawing) 18 past the body end
pin_d        = 16;      // (drawing) 16H9
clevis_r     = 16;      // (drawing) R16
clevis_w     = 56;      // (drawing) 56
clevis_slot  = 40;      // (drawing) 40H9
flat_start   = pin_x - 15;        // (drawing) 15  start of the 56 wide flats
clevis_half_h = -flat_z - axis_drop;   // (derived) 23, symmetric about the pin axis

eps = 0.01;
body_r = body_w / 2;
x_end  = pin_x + clevis_r;

// ---------- 2D profiles ----------

// Cross-section of the forging (Y,Z): R30 about the pin axis level with
// tangent flanks running down to the 34 wide foot. R30 centred 4.5 low would
// top out at 25.5, below the dia 52 nose, so the crown is blended up to cover it.
module section_profile() {
    hull() {
        translate([0, -axis_drop]) circle(r = body_r);
        circle(r = nose_d / 2 + top_step);
        translate([-foot_w / 2, foot_z]) square([foot_w, eps]);
    }
}

// Side outline of the clevis (X,Z): 90 degree taper tangent to R16.
module clevis_profile() {
    t = clevis_r * sqrt(2) - clevis_half_h;   // where the 45 deg flanks start
    hull() {
        translate([pin_x, -axis_drop]) circle(r = clevis_r);
        translate([body_len - eps, -axis_drop - clevis_half_h])
            square([pin_x + t - body_len + eps, 2 * clevis_half_h]);
    }
}

// ---------- helpers ----------

module along_x(x0, len) {           // extrude a (Y,Z) profile along X
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = len) children();
}

module across_y(w) {                // extrude an (X,Z) profile along Y, centred
    rotate([90, 0, 0]) linear_extrude(height = w, center = true) children();
}

// ---------- solids ----------

module forging() {
    // nose
    rotate([0, 90, 0]) cylinder(d = nose_d, h = nose_len + eps);

    // body, x = 9 .. 74
    intersection() {
        along_x(nose_len, body_len - nose_len) section_profile();
        union() {
            translate([0, -body_w, flat_z]) cube([x_end, 2 * body_w, 100]);
            translate([foot_x0, -body_w, foot_z - 1])
                cube([foot_len, 2 * body_w, flat_z - foot_z + 1 + eps]);
        }
    }

    // clevis, x = 74 .. 108
    intersection() {
        along_x(body_len - eps, x_end - body_len + eps) section_profile();
        across_y(2 * body_w) clevis_profile();
        union() {   // full width up to the shoulder, 56 wide flats beyond it
            translate([0, -body_w, -100]) cube([flat_start, 2 * body_w, 200]);
            translate([0, -clevis_w / 2, -100]) cube([x_end + 1, clevis_w, 200]);
        }
    }
}

// Annular sector with finely divided radial edges, so that the twisted
// (helical) claw flanks are meshed accurately and identically in both parts.
function sector_pts(r0, r1, a0, a1, nr = 12, da = 3) = concat(
    [for (i = [0:nr]) let(r = r0 + (r1 - r0) * i / nr) [r * cos(a0), r * sin(a0)]],
    [for (a = [a0 + da:da:a1 - da]) [r1 * cos(a), r1 * sin(a)]],
    [for (i = [nr:-1:0]) let(r = r0 + (r1 - r0) * i / nr) [r * cos(a1), r * sin(a1)]],
    [for (a = [a1 - da:-da:a0 + da]) [r0 * cos(a), r0 * sin(a)]]);

// Material removed from the face so that two claws (top and bottom) remain.
// Claw flanks are helical: 34 deg from horizontal at the face, 24 deg at the root.
module claw() {
    a_root = 90 - claw_ang_root / 2;   // half angle from vertical at the root (66)
    a_tip  = 90 - claw_ang_tip / 2;    // half angle from vertical at the face (56)
    tw     = a_root - a_tip;
    r0 = claw_inner_d / 2 - 2;
    r1 = nose_d / 2 + 4;
    intersection() {
        linear_extrude(height = claw_h, twist = -tw, slices = 60)
            polygon(sector_pts(r0, r1, -a_root, -a_root + 150));
        linear_extrude(height = claw_h, twist = tw, slices = 60)
            polygon(sector_pts(r0, r1, a_root - 150, a_root));
        linear_extrude(height = claw_h)
            difference() { circle(r = r1 + 1); circle(d = claw_inner_d); }
    }
}

module face_relief() {
    difference() {
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = nose_d + 2, h = claw_h + 1);
        // local Z -> -X, local X -> +Z
        translate([claw_h, 0, 0]) rotate([0, -90, 0]) {
            claw();
            rotate(180) claw();
        }
    }
}

module tapped_holes() {
    // foot, from below
    for (x = [foot_x0 + foot_hole_x1, foot_x0 + foot_hole_x1 + foot_hole_dx])
        for (y = [-foot_hole_y, foot_hole_y])
            translate([x, y, foot_z - eps]) cylinder(d = m4_drill, h = foot_hole_depth + eps);
    // two radial holes through the wall into the bore
    a = asin((rad_hole_span / 2) / (nose_d / 2));
    for (s = [-1, 1])
        rotate([s * a, 0, 0]) translate([rad_hole_x, 0, bore_d / 2 - 2])
            cylinder(d = m4_drill, h = body_r);
}

module korpus() {
    difference() {
        forging();

        // hole through the end wall and spring bore
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = hole_d, h = wall_t + 2);
        translate([wall_t, 0, 0]) rotate([0, 90, 0]) cylinder(d = bore_d, h = body_len - wall_t + 1);

        face_relief();

        // slot between the two foot rails
        translate([foot_x0 - 1, -foot_slot / 2, foot_z - 1])
            cube([foot_len + 2, foot_slot, flat_z - foot_z + 1]);

        // clevis slot and pin hole
        translate([body_len, -clevis_slot / 2, -100]) cube([x_end, clevis_slot, 200]);
        translate([pin_x, 0, -axis_drop]) rotate([90, 0, 0])
            cylinder(d = pin_d, h = 2 * body_w, center = true);

        if (with_tapped_holes) tapped_holes();
    }
}

print_scale = 1/5;   // 1:5 print scale
scale(print_scale) korpus();
