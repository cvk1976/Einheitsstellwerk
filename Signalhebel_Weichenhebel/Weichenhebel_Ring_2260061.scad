// Weichenhebel - Pierscien (Ring) 2260061, Zeichnung 226221
// Rundstahl D35 h11 x 18, Bohrung D25 G7
// Querbohrung D6,3 mittig (9 mm), durch beide Wandungen, fuer Splint 6 x 50
// (wird zusammen mit Achse 2260171 gebohrt; das Mass 6,3 steht dort)
// Massstab 1:1, Masse in mm, Achse = Z
$fn = 96;
d_aussen = 35;
breite   = 18;
d_innen  = 25;
d_quer   = 6.3;
a_quer   = 9;

difference() {
    cylinder(d = d_aussen, h = breite);
    translate([0, 0, -0.01]) cylinder(d = d_innen, h = breite + 0.02);
    translate([0, 0, a_quer]) rotate([0, 90, 0])
        cylinder(d = d_quer, h = d_aussen + 2, center = true, $fn = 48);
}
