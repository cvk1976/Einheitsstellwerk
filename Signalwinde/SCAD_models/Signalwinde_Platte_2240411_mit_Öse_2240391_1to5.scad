// Plytka (plate) 224041-1 with integrated Widelki (fork) 224039-1
// 1:5 PRINT VERSION, modified from drawing 224051
// "Czesci od Nr 224029-1 do Nr 224041-1" (Warszawskie Biuro Studiow i
// Projektow Budownictwa Kolejowego):
//   * plate thickness doubled (3 -> 6)
//   * countersunk centre hole removed; the fork is fused to the plate instead
//   * fork moved to the plate edge: mid-width on the lower edge, its outer
//     face flush with the plate edge (all four dia 5.2 holes are kept)
//   * fork sunk into the plate just far enough that the floor of its slot
//     is level with the plate top face (slot keeps its full depth of 14)
//   * fork gap doubled (2.5 -> 5), each fork side doubled (2.75 -> 5.5)
//
// All dimensions below are FULL SIZE in mm; the output is scaled by model_scale.
//
// Coordinate system: X along the 34 width, Y along the 46 height,
// origin at the lower left corner, plate underside at Z = 0 (print bed),
// fork set into the top face, its slot floor level with that face.

/* [Print scale] */
model_scale = 1 / 5;

/* [Plate] */
plate_w  = 34;    // width
plate_h  = 46;    // height
plate_t  = 6;     // thickness             (drawing: 3 - DOUBLED)
corner_r = 2;     // corner radius

/* [Four dia 5.2 holes] */
hole_d   = 5.2;
hole_x0  = 5;     // left hole column from the left edge
hole_dx  = 24;    // column spacing (12 + 12)
hole_y0  = 9;     // lower hole row from the lower edge
hole_dy  = 31;    // row spacing (figure reads "37"; drawing scales to 31)

/* [Fork position] */
fork_edge = "bottom"; // [bottom, top, left, right] plate edge the fork is flush with
fork_along = -1;  // fork centre along that edge, from the plate origin; -1 = mid-edge
fork_axis = "x";  // [x, y] direction of the 5H9 hole axis in the plate plane

/* [Fork 2240391] */
fk_w      = 12;   // head width
fk_side   = 5.5;  // thickness of each fork side   (drawing: 2.75 - DOUBLED)
fk_slot   = 5;    // gap between the fork sides    (drawing: 2.5  - DOUBLED)
fk_t      = fk_slot + 2 * fk_side;   // head thickness along the hole axis (16)
fk_r      = 6;    // rounded head end
fk_hole_h = 12;   // shoulder -> 5H9 hole axis
fk_hole_d = 5;    // 5H9 hole
fk_slot_d = 14;   // slot depth from the rounded end
fk_floor  = fk_hole_h + fk_r - fk_slot_d;   // solid height below the slot (4)

/* [Fork height] */
// how far the fork shoulder sits below the plate top face:
//   fk_floor = slot floor level with the plate top face
//   plate_t  = fork bottom flush with the plate underside
//   0        = fork standing on the top face
fork_sink = fk_floor;

// ---------- derived ----------
fork_hx = (fork_axis == "x" ? fk_t : fk_w) / 2;   // footprint half size in X
fork_hy = (fork_axis == "x" ? fk_w : fk_t) / 2;   // footprint half size in Y
fork_x  = fork_edge == "left"   ? fork_hx
        : fork_edge == "right"  ? plate_w - fork_hx
        : (fork_along < 0 ? plate_w / 2 : fork_along);
fork_y  = fork_edge == "bottom" ? fork_hy
        : fork_edge == "top"    ? plate_h - fork_hy
        : (fork_along < 0 ? plate_h / 2 : fork_along);
// true if a plate hole at [x, y] would touch the fork footprint
function under_fork(x, y) =
    abs(x - fork_x) < fork_hx + hole_d / 2 && abs(y - fork_y) < fork_hy + hole_d / 2;

/* [Resolution] */
$fa = 2;
$fs = 0.25;       // full-size mm, i.e. 0.05 mm at 1:5

eps = 0.01;

module plate_outline() {
    offset(r = corner_r)
        translate([corner_r, corner_r])
            square([plate_w - 2 * corner_r, plate_h - 2 * corner_r]);
}

module plate() {
    difference() {
        linear_extrude(height = plate_t) plate_outline();
        for (ix = [0, 1], iy = [0, 1]) {
            x = hole_x0 + ix * hole_dx;
            y = hole_y0 + iy * hole_dy;
            if (!under_fork(x, y))
                translate([x, y, -eps]) cylinder(d = hole_d, h = plate_t + 2 * eps);
        }
    }
}

// fork frame: origin at the shoulder centre, head along +Z, hole axis along Y
module fork_frame() {
    translate([fork_x, fork_y, plate_t - fork_sink])
        rotate([0, 0, fork_axis == "x" ? 90 : 0])
            children();
}

// fork head solid (the shank is not modelled, the fork is fused to the plate)
module fork_solid() {
    rotate([90, 0, 0]) linear_extrude(height = fk_t, center = true) hull() {
        translate([0, fk_hole_h]) circle(r = fk_r);
        translate([-fk_w / 2, 0]) square([fk_w, eps]);
    }
}

// 5H9 hole and the slot; the slot is limited to the fork's own width so that
// where it reaches below the plate top face it forms a closed pocket
module fork_cuts() {
    translate([0, 0, fk_hole_h]) rotate([90, 0, 0])
        cylinder(d = fk_hole_d, h = fk_t + 2, center = true);
    translate([-fk_w / 2 - eps, -fk_slot / 2, fk_hole_h + fk_r - fk_slot_d])
        cube([fk_w + 2 * eps, fk_slot, fk_slot_d + 1]);
}

module plytka_with_fork() {
    difference() {
        union() {
            plate();
            // trimmed to the plate outline (only matters if moved into a corner)
            intersection() {
                fork_frame() fork_solid();
                linear_extrude(height = 10 * (fk_hole_h + fk_r)) plate_outline();
            }
        }
        fork_frame() fork_cuts();
    }
}

scale(model_scale) plytka_with_fork();
