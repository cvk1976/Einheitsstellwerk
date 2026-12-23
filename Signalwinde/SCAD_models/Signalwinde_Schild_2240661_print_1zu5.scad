// Tabliczka (plate) 2240661 - drawing 224081, signal winch (Signalwinde)
// PRINT VERSION: scale 1:5, no holes, thickness doubled.
// Prototype: sheet 2 x 84 x 100, corner radius 4. Output in mm at print size.
$fn = 96;

scale_f  = 1/5;
thk_mult = 2;       // thickness multiplier for printability

w = 84  * scale_f;              // 16.8
h = 100 * scale_f;              // 20
t = 2   * scale_f * thk_mult;   // 0.8
r = 4   * scale_f;              // 0.8

linear_extrude(t) hull()
    for (x = [r, w - r], y = [r, h - r]) translate([x, y]) circle(r = r);
