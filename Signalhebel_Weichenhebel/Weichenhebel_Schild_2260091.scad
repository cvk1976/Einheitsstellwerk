// Weichenhebel - Tabliczka (Schild) 2260091, Zeichnung 226221
// Blech 3 x 90 x 110
// Scheibe D90 mit zwei Lappen R10, Bohrungen D7 im Abstand 90
// Massstab 1:1, Masse in mm, Blech liegt in der XY-Ebene
$fn = 180;
dicke     = 3;
d_scheibe = 90;
a_loch    = 90;     // Lochabstand
d_loch    = 7;
r_lappen  = 10;
r_kehle   = 3;      // Ausrundung Lappen/Scheibe (ANNAHME, nicht bemasst)

module umriss() {
    offset(r = -r_kehle) offset(r = r_kehle)
        union() {
            circle(d = d_scheibe);
            for (s = [-1, 1]) translate([0, s * a_loch / 2]) circle(r = r_lappen);
        }
}

linear_extrude(dicke)
    difference() {
        umriss();
        for (s = [-1, 1]) translate([0, s * a_loch / 2]) circle(d = d_loch, $fn = 48);
    }
