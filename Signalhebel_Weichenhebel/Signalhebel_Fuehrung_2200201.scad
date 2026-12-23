// Signalhebel - Prowadnik (Fuehrung) 2200201, Zeichnung 220241
// Gleitstein aus Flachstahl 25 x 15: 21 breit, 23 h9 hoch, 11 dick, Bohrung 13 F8 in der Mitte,
// von oben eine Schmierbohrung D3,3 bis in die Bohrung, oben 90 Grad angesenkt (1,2 tief)
// Massstab 1:1, Masse in mm; X = Breite, Y = Dicke (Achse der Bohrung), Z = Hoehe
$fn = 96;

b_stein = 21;
h_stein = 23;           // 23 h9
t_stein = 11;
d_bohr  = 13;           // 13 F8
z_bohr  = 11.5;         // 11,5 von der Oberseite (Mitte)
x_bohr  = 10.5;         // 10,5 von der Seite (Mitte)
d_oel   = 3.3;          // Schmierbohrung, in halber Dicke
t_senk  = 1.2;          // Senkung 90 Grad, 1,2 tief

module fuehrung_2200201() {
    difference() {
        cube([b_stein, t_stein, h_stein]);
        translate([x_bohr, -1, h_stein - z_bohr]) rotate([-90, 0, 0]) cylinder(d = d_bohr, h = t_stein + 2);
        translate([x_bohr, t_stein / 2, h_stein - z_bohr]) cylinder(d = d_oel, h = z_bohr + 1, $fn = 32);
        translate([x_bohr, t_stein / 2, h_stein - t_senk]) cylinder(d1 = d_oel, d2 = d_oel + 2 * t_senk + 0.02, h = t_senk + 0.01, $fn = 48);
    }
}

fuehrung_2200201();
