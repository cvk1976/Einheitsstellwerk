// Signalhebel - Sworzen (Bolzen) 2200161, Zeichnung 220231
// gezogener Stahl D8 h9, 28 lang, beide Enden 1 x 45 Grad angefast,
// zwei Querbohrungen D2 (4 vom Ende, 20 voneinander)
// Massstab 1:1, Masse in mm, Bolzenachse = X
$fn = 96;

d_bolzen = 8;           // 8 h9
l_bolzen = 28;
c_fase   = 1;           // 1 x 45 Grad
d_quer   = 2;           // Querbohrungen
x_quer   = 4;           // erste Bohrung 4 vom Ende
a_quer   = 20;          // Abstand der Bohrungen

module bolzen_2200161() {
    difference() {
        rotate([0, 90, 0]) rotate_extrude()
            polygon([[0, 0], [d_bolzen / 2 - c_fase, 0], [d_bolzen / 2, c_fase], [d_bolzen / 2, l_bolzen - c_fase],
                     [d_bolzen / 2 - c_fase, l_bolzen], [0, l_bolzen]]);
        for (x = [x_quer, x_quer + a_quer]) translate([x, 0, 0]) cylinder(d = d_quer, h = d_bolzen + 2, center = true, $fn = 32);
    }
}

bolzen_2200161();
