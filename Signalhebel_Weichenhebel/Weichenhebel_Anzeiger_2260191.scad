// Weichenhebel - Wskaznik (Anzeiger) 2260191, Zeichnung 226251
// Blech 1,5 x 40 x 50, Ecken R2, beidseitig rot gestrichen
// Drei Bohrungen D3 auf einem Kreisbogen R155, dessen Mittelpunkt
// 149 mm unter der Unterkante liegt; Teilung 6 / 14 / 14 von der linken Kante
// Massstab 1:1, Masse in mm, Blech liegt in der XY-Ebene, Unterkante bei y = 0
$fn = 48;
dicke   = 1.5;
breite  = 40;
hoehe   = 50;
r_ecke  = 2;
d_loch  = 3;
x_loch  = [6, 20, 34];
r_bogen = 155;
a_mitte = 149;      // Bogenmittelpunkt unter der Unterkante

function y_loch(x) = sqrt(r_bogen * r_bogen - pow(x - breite / 2, 2)) - a_mitte;

linear_extrude(dicke)
    difference() {
        translate([r_ecke, r_ecke])
            offset(r = r_ecke) square([breite - 2 * r_ecke, hoehe - 2 * r_ecke]);
        for (x = x_loch) translate([x, y_loch(x)]) circle(d = d_loch);
    }
