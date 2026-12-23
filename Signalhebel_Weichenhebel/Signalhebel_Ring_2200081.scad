// Signalhebel - Pierscien (Ring) 2200081, Zeichnung 220221
// gezogener Stahl D26 h11, 10 lang, St 4
// Massstab 1:1, Masse in mm. Achse = Z.
$fn = 120;

d_a     = 26;       // 26 h11
d_i     = 20;       // 20 D10
h       = 10;
d_quer  = 4.5;      // Querbohrung 4,5 in halber Hoehe (5), durch beide Waende
t_senk  = 1;        // aussen 1 tief angesenkt (45 Grad)
r_kante = 0.4;      // Aussenkanten mit R0,4 gerundet

module ring_2200081() {
    difference() {
        rotate_extrude() polygon(concat(
            [[d_i / 2, 0]],
            [for (i = [0 : 8]) let (w = -90 + 90 * i / 8) [d_a / 2 - r_kante + r_kante * cos(w), r_kante + r_kante * sin(w)]],
            [for (i = [0 : 8]) let (w = 90 * i / 8) [d_a / 2 - r_kante + r_kante * cos(w), h - r_kante + r_kante * sin(w)]],
            [[d_i / 2, h]]));
        translate([0, 0, h / 2]) rotate([0, 90, 0]) cylinder(d = d_quer, h = d_a + 2, center = true, $fn = 32);
        for (s = [-1, 1]) translate([s * (d_a / 2 - t_senk), 0, h / 2]) rotate([0, s * 90, 0])
            cylinder(d1 = d_quer, d2 = d_quer + 2 * (t_senk + 0.5), h = t_senk + 0.5, $fn = 32);
    }
}

ring_2200081();
