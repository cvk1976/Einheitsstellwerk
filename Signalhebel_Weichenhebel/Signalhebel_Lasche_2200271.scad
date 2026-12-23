// Signalhebel - Lacznik (Lasche) 2200271, Zeichnung 220251
// gezogener Flachstahl 20 x 10, 147 lang, um 10,5 gekroepft (35 gerade, Schraege ueber 70, Rest gerade),
// zwei Bohrungen 13 F8 im Abstand 121,1; an der rechten Bohrung eine Querbohrung 4 fuer den Splint 4 x 30,
// die zusammen mit dem Bolzen 2200231 gebohrt wird
// Massstab 1:1, Masse in mm; X = Laenge, Y = Breite (Mitte bei 0), Z = Dicke, Unterseite des linken Endes bei z = 0
$fn = 96;

l_ges   = 147;
b_stab  = 20;
t_stab  = 10;           // 10 -0,1
l_links = 35;           // gerades linkes Ende
l_schr  = 70;           // Laenge der Schraege
h_kropf = 10.5;         // Kroepfung
d_bohr  = 13;           // 13 F8
x_bohr_r = 13;          // rechte Bohrung 13 vom rechten Ende
a_bohr  = 121.1;        // Bohrungsabstand
d_quer  = 4;            // Querbohrung fuer Splint 4 x 30, in halber Dicke quer durch die rechte Bohrung

x_r = l_ges - x_bohr_r;
x_l = x_r - a_bohr;

module seite_2d() {     // Seitenansicht; die Knicke sind wie gezeichnet scharf
    polygon([[0, 0], [l_links, 0], [l_links + l_schr, h_kropf], [l_ges, h_kropf],
             [l_ges, h_kropf + t_stab], [l_links + l_schr, h_kropf + t_stab], [l_links, t_stab], [0, t_stab]]);
}

module lasche_2200271() {
    difference() {
        translate([0, b_stab / 2, 0]) rotate([90, 0, 0]) linear_extrude(b_stab) seite_2d();
        translate([x_l, 0, -1]) cylinder(d = d_bohr, h = t_stab + 2);
        translate([x_r, 0, h_kropf - 1]) cylinder(d = d_bohr, h = t_stab + 2);
        translate([x_r, 0, h_kropf + t_stab / 2]) rotate([90, 0, 0]) cylinder(d = d_quer, h = b_stab + 2, center = true, $fn = 48);
    }
}

lasche_2200271();
