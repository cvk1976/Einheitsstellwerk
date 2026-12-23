// Weichenhebel - Pierscien (Ring) 2260141, Zeichnung 226231
// Rundstahl D30 h11 x 12, Bohrung D16 G7
// Querbohrung D4,9 mittig (6 mm), durch beide Wandungen
// (wird zusammen mit Bolzen 2260081 gebohrt)
// Massstab 1:1, Masse in mm, Achse = Z
$fn = 96;
d_aussen = 30;
breite   = 12;
d_innen  = 16;
d_quer   = 4.9;
a_quer   = 6;

difference() {
    cylinder(d = d_aussen, h = breite);
    translate([0, 0, -0.01]) cylinder(d = d_innen, h = breite + 0.02);
    translate([0, 0, a_quer]) rotate([0, 90, 0])
        cylinder(d = d_quer, h = d_aussen + 2, center = true, $fn = 48);
}
