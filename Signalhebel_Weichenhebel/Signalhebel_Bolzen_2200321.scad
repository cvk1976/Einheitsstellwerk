// Signalhebel - Sworzen (Bolzen) 2200321, Zeichnung 220261
// aus D18, 43 lang: Kopf D18 x 3 (aussen 1,5 x 45 Grad angefast), Schaft D13 h9,
// Sackbohrung D2,9 dicht unter dem Kopf fuer den fest eingeschlagenen Kerbstift 3 h11 x 8 (Normteil, Verdrehsicherung),
// Querbohrung D4 bei 33.5 unter dem Kopf, Schaftende etwa 2 lang mit 60 Grad Kegel angefast
// Massstab 1:1, Masse in mm, Bolzenachse = X, Kopf-Aussenseite bei x = 0
$fn = 96;

l_ges    = 43;
d_kopf   = 18;
t_kopf   = 3;
c_kopf   = 1.5;         // Fase 1,5 x 45 Grad an der Kopf-Aussenseite
d_schaft = 13;          // 13 h9
l_fase   = 2;           // Fase am Schaftende etwa 2 lang (Zeichnung: "~2")
w_fase   = 60;          // Kegelwinkel 60 Grad
d_stift  = 2.9;         // Bohrung fuer Stift 3 h11 x 8
x_stift  = 2;           // 2 unter dem Kopf
t_stift  = 6;           // Bohrungstiefe (Mass "6" in der Stirnansicht, so gelesen)
d_quer   = 4;           // Querbohrung
x_quer   = 33.5;       // unter dem Kopf gemessen
mit_stift = false;      // true: Stift 3 x 8 mit darstellen (2 ueberstehend)

r_ende = d_schaft / 2 - l_fase * tan(w_fase / 2);

module bolzen_2200321() {
    difference() {
        rotate([0, 90, 0]) rotate_extrude()
            polygon([[0, 0], [d_kopf / 2 - c_kopf, 0], [d_kopf / 2, c_kopf], [d_kopf / 2, t_kopf], [d_schaft / 2, t_kopf],
                     [d_schaft / 2, l_ges - l_fase], [r_ende, l_ges], [0, l_ges]]);
        // Stiftbohrung von vorn (-Y), quer zur Querbohrung
        translate([t_kopf + x_stift, -d_schaft / 2 - 1, 0]) rotate([-90, 0, 0]) cylinder(d = d_stift, h = t_stift + 1, $fn = 32);
        translate([t_kopf + x_quer, 0, 0]) cylinder(d = d_quer, h = d_schaft + 2, center = true, $fn = 48);
    }
    if (mit_stift) translate([t_kopf + x_stift, -d_schaft / 2 - 2, 0]) rotate([-90, 0, 0]) cylinder(d = 3, h = 8, $fn = 32);
}

bolzen_2200321();
