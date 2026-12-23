// Weichenhebel - Krazek slizgowy (Gleitrolle) 2260031, Zeichnung 226211
// Rundstahl D35 h9 x 13, Bohrung D16 D10
// Einsenkung D25,5 x 2 tief auf einer Seite (Restdicke 11 -0,2) fuer Scheibe 2260051
// Radiale Oelbohrung D4, 6,5 mm von der ungesenkten Seite, aussen 1 mm angesenkt
// Hinweis Zeichnung: Rolle mit der Oelbohrung nach oben einbauen
// Massstab 1:1, Masse in mm, Achse = Z, Oelbohrung in +Y
rolle_d_aussen = 35;
rolle_breite   = 13;
rolle_d_bohr   = 16;
rolle_d_eins   = 25.5;
rolle_t_eins   = 2;       // 13 - 11
rolle_d_oel    = 4;
rolle_a_oel    = 6.5;
rolle_t_senk   = 1;       // Tiefe der Ansenkung aussen

module gleitrolle_2260031() {
    $fn = 128;
    difference() {
        cylinder(d = rolle_d_aussen, h = rolle_breite);
        translate([0, 0, -0.01]) cylinder(d = rolle_d_bohr, h = rolle_breite + 0.02);
        translate([0, 0, rolle_breite - rolle_t_eins]) cylinder(d = rolle_d_eins, h = rolle_t_eins + 0.01);
        translate([0, 0, rolle_a_oel]) rotate([-90, 0, 0])
            cylinder(d = rolle_d_oel, h = rolle_d_aussen / 2 + 1, $fn = 48);
        translate([0, rolle_d_aussen / 2 - rolle_t_senk, rolle_a_oel]) rotate([-90, 0, 0])
            cylinder(d1 = rolle_d_oel, d2 = rolle_d_oel + 2 * rolle_t_senk + 1,
                     h = rolle_t_senk + 0.5, $fn = 48);
    }
}

gleitrolle_2260031();
