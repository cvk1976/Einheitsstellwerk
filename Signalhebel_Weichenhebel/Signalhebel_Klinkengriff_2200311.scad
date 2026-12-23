// Signalhebel - Uchwyt zapadki (Klinkengriff) 2200311, Zeichnung 220261
// Stahlblech 4,5 dick, zu einer oben offenen Rinne gepresst (aussen 28, innen 20 B11, Wangen auf 4 geschliffen);
// links laeuft die Rinne in eine geschlossene runde Spitze aus, rechts stehen die beiden Wangen als Gabel
// mit zwei Bohrungen 13 F8 (Abstand 61) nach oben
// Massstab 1:1, Masse in mm
// X/Y wie in der Seitenansicht (Ursprung = Mitte der unteren Bohrung, X nach rechts, Y nach oben), Z = Breite
$fn = 96;

b_aussen = 28;
b_innen  = 20;          // 20 B11
t_blech  = 4.5;         // Dicke des Bodens (Steg)
l_griff  = 200;         // Spitze 200 links von der Bohrungsachse
// --- Wangen mit den Bohrungen ---
a_bohr   = 61;
d_bohr   = 13;          // 13 F8
r_oben   = 13;          // Rundung um die obere Bohrung (13 bis Oberkante)
r_unten  = 17;          // Rundung um die untere Bohrung (R17, links 17 bis zur Kante)
d_kerbe  = 3;           // Kerbe 3 breit am Rand jeder Bohrung, zur anderen Bohrung hin; nur in einer Wange
a_kerbe  = 16;          // ihr aeusserer Rand liegt 16 vom gegenueberliegenden Bohrungsrand
r_kehle  = 19;          // Ausrundung R19 zwischen Wange und Griffoberkante
// --- Griff in der Seitenansicht ---
h_oben   = 4.5;         // Oberkante im geraden Teil 4,5 ueber der Mittellinie
x_ob_t   = -58;         // ab hier nach links laeuft die Oberkante mit R400 nach unten (abgegriffen)
r_bogen  = 400;         // Oberkante und Unterkante: R400
h_scheit = 14;          // Unterkante: Scheitel 14 unter der Mittellinie
h_spitze = 26;          // ... und an der Spitze 26 darunter,
x_spitze = 3;           //   gemessen am tiefsten Punkt der gerundeten Spitze, 3 vor dem Ende (abgegriffen)
x_steg_e = 11;          // der Boden endet (in der Mitte, am Ausschnitt R10) 11 links von der Bohrungsachse
h_ges    = 93;          // Gesamthoehe 93: Oberkante bis zur unteren Ecke am Bodenende
x_wand_e = 10.5;        // die Seitenwaende enden 10,5 vor der Spitze mit einer kleinen Stufe (abgegriffen);
                        // davor laeuft nur der flache Boden als runde Zunge bis zur Spitze
// --- Draufsicht ---
r_aussch = 10;          // Boden rechts mit R10 ausgeschnitten, Mitte 1 links von der Bohrungsachse
x_aussch = -1;

// Unterkante: Kreisbogen R400, Scheitel bei xs
xs  = -l_griff + x_spitze + sqrt(r_bogen * r_bogen - pow(r_bogen - (h_spitze - h_scheit), 2));
function y_unten(x) = -h_scheit - r_bogen + sqrt(r_bogen * r_bogen - pow(x - xs, 2));
function y_steg(x)  = -h_scheit - r_bogen + sqrt(pow(r_bogen + t_blech, 2) - pow(x - xs, 2));   // Oberseite des Bodens
function y_oben(x)  = x >= x_ob_t ? h_oben : h_oben - r_bogen + sqrt(r_bogen * r_bogen - pow(x - x_ob_t, 2));
// Ecke am Bodenende: 11 vor der Bohrungsachse, 93 unter der Oberkante
E0  = [-x_steg_e, a_bohr + r_oben - h_ges];
function tang(e, r, s) = let (d = norm(e), a = r * r / d, h = r * sqrt(d * d - r * r) / d, eh = e / d)
    a * eh + s * h * [-eh[1], eh[0]];
// Unterkante: R400, dann EINE Gerade bis an R17; die Gerade geht durch E0 und beruehrt R17
T0  = tang(E0, r_unten, 1);
m0  = (E0[1] - T0[1]) / (E0[0] - T0[0]);
function y_gerade(x) = E0[1] + m0 * (x - E0[0]);
// Stelle, an der R400 in die Gerade uebergeht (Schnittpunkt, durch Halbieren bestimmt)
function x_ueb(a, b, i = 0) = let (m = (a + b) / 2) i == 40 ? m :
    (y_unten(a) - y_gerade(a)) * (y_unten(m) - y_gerade(m)) <= 0 ? x_ueb(a, m, i + 1) : x_ueb(m, b, i + 1);
xk  = x_ueb(-60, -x_steg_e - 1);
// Oberseite des Bodens: ueberall 4,5 ueber der Unterkante (auch entlang der Geraden, bis zum Ausschnitt R10)
function y_boden(x) = x < xk ? y_steg(x) : y_gerade(x) + t_blech * sqrt(1 + m0 * m0);
xw  = -l_griff + x_wand_e;                          // Ende der Seitenwaende an der Spitze

// Seitenumriss der Wangen und Waende
module seite_2d() {
    n = 60;
    offset(r = -r_kehle) offset(r = r_kehle) union() {
        polygon(concat(
            // (links 3 ueber die Spitze hinaus; die runde Spitze schneidet die Draufsicht zu)
            [for (i = [0 : n]) let (x = -l_griff - 3 + (xk + l_griff + 3) * i / n) [x, y_unten(x)]],
            [T0, [0, 0], [0, h_oben]],
            // Oberkante der Waende bis zu ihrem Ende, dort Stufe hinunter auf die Oberseite des Bodens
            [for (i = [0 : n]) let (x = xw * i / n) [x, y_oben(x)]],
            [for (i = [0 : 8]) let (x = xw - (l_griff + 3 + xw) * i / 8) [x, y_boden(x)]]));
        hull() { circle(r = r_unten); translate([0, a_bohr]) circle(r = r_oben); }
    }
}
// Bereich oberhalb des Bodens (dort ist die Rinne innen frei)
module ueber_steg_2d() {
    n = 60;
    polygon(concat([for (i = [0 : n]) let (x = -l_griff - 5 + (l_griff + 45) * i / n) [x, y_boden(x)]],
                   [[40, 120], [-l_griff - 5, 120]]));
}
// Draufsicht (X, Z): aussen links halbrund; die Innenflaechen der Waende laufen gerade durch
module plan_2d(b) {
    hull() { translate([-l_griff + b_aussen / 2, 0]) circle(d = b); translate([40, 0]) square([1, b], center = true); }
}
module hoch(y0, y1) { translate([0, y0, 0]) rotate([-90, 0, 0]) linear_extrude(y1 - y0) children(); }

module klinkengriff_2200311() {
    difference() {
        intersection() {
            linear_extrude(b_aussen, center = true) seite_2d();
            hoch(-60, 120) plan_2d(b_aussen);
        }
        // Rinne innen frei oberhalb des Bodens
        linear_extrude(b_innen, center = true) ueber_steg_2d();
        // Boden zwischen den Wangen entfernt, Ende mit R10 ausgerundet
        hoch(-60, 120) { translate([x_aussch, 0]) circle(r = r_aussch); translate([x_aussch, -b_innen / 2]) square([60, b_innen]); }
        // Bohrungen 13 F8 mit den Kerben
        for (p = [[0, 0, 1], [0, a_bohr, -1]]) {
            translate([p[0], p[1], 0]) cylinder(d = d_bohr, h = b_aussen + 2, center = true);
            // Kerbe 3 breit, rundes Ende 16 vom gegenueberliegenden Bohrungsrand (laeuft in die Bohrung aus)
            // nur in der vorderen Wange (in der Draufsicht die untere)
            hull() for (e = [a_kerbe - d_bohr / 2 - d_kerbe / 2, d_bohr / 4])
                translate([p[0], p[1] + p[2] * e, b_innen / 2 - 1]) cylinder(d = d_kerbe, h = (b_aussen - b_innen) / 2 + 2, $fn = 32);
        }
    }
}

klinkengriff_2200311();
echo(xs = xs, E0 = E0, T0 = T0, xk = xk, xw = xw);
