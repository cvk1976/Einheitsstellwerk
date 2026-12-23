// Sworzen (Bolzen / pin) 2200111
// Drawing 220231 "Czesci od 2200111 do 2200171", CBS 1949
// Stock: flat steel 35 x 20, length 94, St4
// Scale 1:1, all dimensions in mm
//
// Orientation: X = pin axis (shank end at x = 0), Z = thickness (hole axes)

/* [Overall] */
total_len     = 94;    // overall length
thickness     = 20;    // stock thickness = head thickness

/* [Shank] */
shank_d       = 20;    // dia 20 h9
shank_len     = 46;    // turned length up to the shoulder
shank_cham    = 0.5;   // end chamfer 0.5 - 60 deg (axial length)
shank_cham_a  = 60;    // chamfer angle, measured from the pin axis

/* [Head] */
head_w        = 30;    // head width
head_cham     = 1;     // 1 x 45 deg at the head end
eye_d         = 16;    // bore 16 F8
eye_from_shoulder = 33;  // 33 +-0.1 (= 79 from the shank end)

/* [Cross hole in shank] */
pin_hole_d    = 5;     // dimension illegible in the scan, scaled from drawing
pin_hole_from_shoulder = 40;  // = 6 from the shank end

$fn = 96;
eps = 0.01;

head_len = total_len - shank_len;   // 48

module shank() {
    r  = shank_d / 2;
    dr = shank_cham * tan(shank_cham_a);   // radial size of the chamfer
    rotate([0, 90, 0])
        rotate_extrude()
            polygon([
                [0, 0],
                [r - dr, 0],
                [r, shank_cham],
                [r, shank_len + eps],
                [0, shank_len + eps]
            ]);
}

module head() {
    // rectangular head, far end chamfered 1 x 45 deg on all four edges
    c = head_cham;
    translate([shank_len, 0, 0])
        hull() {
            translate([0, -head_w / 2, -thickness / 2])
                cube([head_len - c, head_w, thickness]);
            translate([head_len - eps, -head_w / 2 + c, -thickness / 2 + c])
                cube([eps, head_w - 2 * c, thickness - 2 * c]);
        }
}

module bolzen_2200111() {
    difference() {
        union() {
            shank();
            head();
        }
        // eye 16 F8 through the head
        translate([shank_len + eye_from_shoulder, 0, 0])
            cylinder(d = eye_d, h = thickness + 2, center = true);
        // cross hole through the shank, parallel to the eye
        translate([shank_len - pin_hole_from_shoulder, 0, 0])
            cylinder(d = pin_hole_d, h = shank_d + 2, center = true);
    }
}

bolzen_2200111();
