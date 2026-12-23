// Weichenhebel - Podkladka (Scheibe) 2260121, Zeichnung 226231
// Rundstahl D6 h11 x 1,5, Bohrung D2,2
// Massstab 1:1, Masse in mm
$fn = 64;
d_aussen = 6;
dicke    = 1.5;
d_loch   = 2.2;

difference() {
    cylinder(d = d_aussen, h = dicke);
    translate([0, 0, -0.01]) cylinder(d = d_loch, h = dicke + 0.02);
}
