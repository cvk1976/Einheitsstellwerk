// Signalhebel - Sworzen (Bolzen) 2200231, Zeichnung 220241
// gezogener Stahl D13 h9, 25 lang, beide Enden angefast (etwa 2 lang, Kegel 60 Grad),
// in der Mitte eine Querbohrung fuer den Kerbstift 4 h11 x 18 (Normteil, hier nicht Teil des Modells)
// Massstab 1:1, Masse in mm, Bolzenachse = X
$fn = 96;

d_bolzen = 13;          // 13 h9
l_bolzen = 25;
l_fase   = 2;           // Fase etwa 2 lang (Zeichnung: "~2")
w_fase   = 60;          // Kegelwinkel 60 Grad (30 Grad je Seite)
d_quer   = 4;           // Querbohrung fuer Stift 4 h11
x_quer   = 12.5;        // 12,5 vom Ende (Mitte)
mit_stift = false;      // true: Stift 4 x 18 mit darstellen (einseitig 5 ueberstehend)
l_stift  = 18;

r_ende = d_bolzen / 2 - l_fase * tan(w_fase / 2);

module bolzen_2200231() {
    difference() {
        rotate([0, 90, 0]) rotate_extrude()
            polygon([[0, 0], [r_ende, 0], [d_bolzen / 2, l_fase], [d_bolzen / 2, l_bolzen - l_fase],
                     [r_ende, l_bolzen], [0, l_bolzen]]);
        translate([x_quer, 0, 0]) cylinder(d = d_quer, h = d_bolzen + 2, center = true, $fn = 48);
    }
    if (mit_stift) translate([x_quer, 0, -d_bolzen / 2]) cylinder(d = d_quer, h = l_stift, $fn = 48);
}

bolzen_2200231();
