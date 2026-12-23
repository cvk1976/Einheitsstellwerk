// Signalhebel - Tuleja (Buchse) 2200251, Zeichnung 220241
// Gusseisen Zl 14: Aussen D36 h6, Bohrung D27,6, Laenge 72,6 -0,1
// Laut Zeichnung wird die Bohrung nach dem Einpressen auf D28 G7 aufgerieben
// Massstab 1:1, Masse in mm, Achse = X
$fn = 128;

d_aussen = 36;          // 36 h6
d_innen  = 27.6;        // Lieferzustand; eingepresst und aufgerieben: 28 (G7)
l_buchse = 72.6;

module buchse_2200251() {
    rotate([0, 90, 0]) difference() {
        cylinder(d = d_aussen, h = l_buchse);
        translate([0, 0, -1]) cylinder(d = d_innen, h = l_buchse + 2);
    }
}

buchse_2200251();
