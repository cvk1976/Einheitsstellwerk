// Signalhebel - Sworzen (Bolzen) 2200241, Zeichnung 220241
// gezogener Stahl D13 h9, 27 lang, rechtes Ende 0,5 / 60 Grad angefast,
// Querbohrung D3,9 bei 5 vom linken Ende fuer den fest eingeschlagenen Kerbstift 4 h11 x 18 (Normteil)
// Massstab 1:1, Masse in mm, Bolzenachse = X
$fn = 96;

d_bolzen = 13;          // 13 h9
l_bolzen = 27;
l_fase   = 0.5;         // Fase 0,5 lang ...
w_fase   = 60;          // ... Kegelwinkel 60 Grad (30 Grad je Seite)
d_quer   = 3.9;         // Bohrung 3,9 fuer den Stift 4 h11
x_quer   = 5;
mit_stift = false;      // true: Stift 4 x 18 mit darstellen (beidseitig 2,5 ueberstehend)
l_stift  = 18;

r_ende = d_bolzen / 2 - l_fase * tan(w_fase / 2);

module bolzen_2200241() {
    difference() {
        rotate([0, 90, 0]) rotate_extrude()
            polygon([[0, 0], [d_bolzen / 2, 0], [d_bolzen / 2, l_bolzen - l_fase], [r_ende, l_bolzen], [0, l_bolzen]]);
        translate([x_quer, 0, 0]) cylinder(d = d_quer, h = d_bolzen + 2, center = true, $fn = 48);
    }
    if (mit_stift) translate([x_quer, 0, 0]) cylinder(d = 4, h = l_stift, center = true, $fn = 48);
}

bolzen_2200241();
