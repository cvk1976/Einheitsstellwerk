// Signalhebel - Wspornik dla tabliczki (Schildhalter) 2200371, Zeichnung 220271
// Blech 3 x 110 x 165, aus einem Stueck: zwei hochgebogene Seitenlappen (Langrund 110 lang, zwei Bohrungen),
// die nach oben zusammenlaufen (innen 112 oben, 126 unten), verbunden durch eine 41 hohe Platte
// mit einer 5 tiefen Sicke und zwei angesenkten Bohrungen 6,4
// Massstab 1:1, Masse in mm
// X/Y wie in der Draufsicht (X nach rechts, Y nach oben, Ursprung oben in der Mitte zwischen den Lappenenden),
// Z nach oben, z = 0 ist die Oberseite der Platte
$fn = 64;

t_blech  = 3;
l_lappen = 110;         // Laenge der Lappen (entlang ihrer Schraege gemessen)
b_oben   = 112;         // lichte Weite zwischen den Lappen am oberen Ende
b_unten  = 126;         // ... am unteren Ende
h_lappen = 16;          // Lappen: 16 breiter Streifen mit halbrunden Enden, steht 16 ueber der Plattenoberseite
r_bieg   = 3;           // Biegung: aussen mit Blechdicke gerundet, innen scharf (angenommen); die Biegung liegt ganz
                        // unter dem Lappen, die Plattenkante laeuft mit r_ecke in die Lappen-Aussenseite aus
s_bieg   = 2;           // Verkuerzung durch die Biegung (angenommen): Bohrungshoehe = Abstand in der Abwicklung - s_bieg
// Bohrungen in den Lappen
d_loch_l = 6;           // Mass "6" an der unteren Bohrung, als Durchmesser gelesen
s_loch_o = 10;          // obere Bohrung 10 vom oberen Lappenende
a_loch   = 90;          // Abstand der beiden Bohrungen
a_abw_o  = 133;         // Lochabstand quer in der Abwicklung: oben 133 ...
a_abw_u  = 145;         // ... unten 145 (Abstand von der Lappen-Innenseite in der Abwicklung 10,5 und 9,5)
// Platte
y_platte = 16;          // Oberkante der Platte 16 unter der Linie der oberen Bohrungen
h_platte = 41;
r_ecke   = 3;           // Rundung, mit der die Plattenkante in die Lappen-Aussenseite uebergeht (abgegriffen)
// Sicke (im Schnitt von links: Schraege 5, Boden 24, Schraege 5), 5 tief
t_sicke  = 5;
b_schr   = 5;
b_boden  = 24;
// Bohrungen 6,4 in der Platte, oben angesenkt
d_loch_p = 6.4;
d_senk   = 10;          // Senkdurchmesser (abgegriffen)
x_loch2  = 21;          // rechte Bohrung 21 von der rechten Lappen-Innenseite (oben gemessen)
a_loch_x = 29;          // linke Bohrung 29 weiter links
a_sicke  = 13;          // Sicke endet 13 links von der linken Bohrung
y_loch2  = 8;           // rechte Bohrung 8 ueber der Unterkante der Platte
a_loch_y = 25;          // linke Bohrung 25 hoeher

w_l  = asin((b_unten - b_oben) / 2 / l_lappen);         // Schraege der Lappen
H    = l_lappen * cos(w_l);
function xi(y) = b_oben / 2 + (b_unten - b_oben) / 2 * (-y / H);   // Innenseite des rechten Lappens bei y (y <= 0)
y_p1 = -s_loch_o * cos(w_l) - y_platte;                 // Oberkante der Platte
y_p0 = y_p1 - h_platte;                                 // Unterkante
xl2  = b_oben / 2 - x_loch2;
xl1  = xl2 - a_loch_x;
xs1  = xl1 - a_sicke;                                   // Ende der rechten Schraege der Sicke (oben)

// Lappen in seiner eigenen Ansicht (s entlang der Laenge, z hoch): Langrund, Unterkante auf Hoehe der Plattenoberseite
r_l = h_lappen / 2;
s_p1 = -y_p1 / cos(w_l);                                // Bereich der Platte entlang des Lappens
s_p0 = -y_p0 / cos(w_l);
module lappen_2d() {
    difference() {
        hull() for (s = [r_l, l_lappen - r_l]) translate([s, r_l]) circle(r = r_l);
        translate([s_loch_o, (a_abw_o - b_oben) / 2 - s_bieg]) circle(d = d_loch_l, $fn = 32);
        translate([s_loch_o + a_loch, (a_abw_u - b_unten) / 2 - s_bieg]) circle(d = d_loch_l, $fn = 32);
    }
}
// Lage des rechten Lappens: s entlang der Innenseite von (b_oben/2, 0) nach (b_unten/2, -H), u nach aussen
module lappen_lage() { translate([b_oben / 2, 0, 0]) rotate([0, 0, -90 + w_l]) children(); }
module entlang_s(s0, s1) { translate([s0, 0, 0]) rotate([90, 0, 90]) linear_extrude(s1 - s0) children(); }   // 2D (u, z)
module lappen() { lappen_lage() rotate([90, 0, 0]) translate([0, 0, -t_blech]) linear_extrude(t_blech) lappen_2d(); }
// Fuss des Lappens = Biegung: Fortsetzung der Platte unter dem Lappen bis zu dessen Aussenseite.
// In der Draufsicht (s, u) laeuft die Plattenkante an beiden Enden mit r_ecke in die Aussenseite des Lappens aus.
module fuss_2d() {
    difference() {
        translate([s_p1 - r_ecke, 0]) square([s_p0 - s_p1 + 2 * r_ecke, t_blech]);
        for (sc = [s_p1 - r_ecke, s_p0 + r_ecke]) translate([sc, -0.1]) circle(r = r_ecke, $fn = 64);   // laeuft 0,1 stumpf aus
    }
}
module fuss() {
    lappen_lage() difference() {
        union() {
            translate([0, 0, -t_blech]) linear_extrude(t_blech + 1) fuss_2d();
            translate([s_p1 + 0.05, -0.5, -t_blech]) cube([s_p0 - s_p1 - 0.1, 1, t_blech]);    // Ueberlappung mit der Platte
        }
        entlang_s(s_p1 - r_ecke - 1, s_p0 + r_ecke + 1) difference() {       // Rundung der Biegung aussen
            translate([0, -t_blech - 0.01]) square([t_blech + 0.01, t_blech + 0.01]);
            circle(r = r_bieg, $fn = 96);
        }
    }
}
// Umriss der Platte in der Draufsicht (zwischen den Lappen-Innenseiten)
module platte_2d() {
    polygon([[-xi(y_p1), y_p1], [xi(y_p1), y_p1], [xi(y_p0), y_p0], [-xi(y_p0), y_p0]]);
}
// Querschnitt der Platte mit Sicke (X, Z), gleichbleibend 3 dick
module schnitt_2d() {
    k  = t_blech * tan(22.5);          // Versatz der Unterseite an den 45-Grad-Schraegen
    x0 = xs1 - 2 * b_schr - b_boden;   // Beginn der linken Schraege
    oben  = [[-100, 0], [x0, 0], [x0 + b_schr, -t_sicke], [xs1 - b_schr, -t_sicke], [xs1, 0], [100, 0]];
    unten = [[100, -t_blech], [xs1 + k, -t_blech], [xs1 - b_schr + k, -t_sicke - t_blech],
             [x0 + b_schr - k, -t_sicke - t_blech], [x0 - k, -t_blech], [-100, -t_blech]];
    polygon(concat(oben, unten));
}

module schildhalter_2200371() {
    difference() {
        union() {
            intersection() {
                translate([0, 0, -50]) linear_extrude(100) platte_2d();
                translate([0, y_p1 + r_ecke + 1, 0]) rotate([90, 0, 0]) linear_extrude(h_platte + 2 * r_ecke + 2) schnitt_2d();
            }
            for (m = [0, 1]) mirror([m, 0, 0]) { lappen(); fuss(); }
        }
        // angesenkte Bohrungen in der Platte
        for (p = [[xl1, y_p0 + y_loch2 + a_loch_y], [xl2, y_p0 + y_loch2]]) translate([p[0], p[1], 0]) {
            cylinder(d = d_loch_p, h = 20, center = true, $fn = 48);
            translate([0, 0, -(d_senk - d_loch_p) / 2]) cylinder(d1 = d_loch_p, d2 = d_senk + 0.02, h = (d_senk - d_loch_p) / 2 + 0.01, $fn = 48);
        }
    }
}

schildhalter_2200371();
echo(w_l = w_l, y_p1 = y_p1, y_p0 = y_p0, xl1 = xl1, xl2 = xl2, xs1 = xs1);
