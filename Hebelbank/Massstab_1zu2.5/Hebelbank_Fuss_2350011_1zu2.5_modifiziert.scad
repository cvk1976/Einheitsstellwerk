// Hebelbank - Noga nastawnicy (Hebelbankfuss) 2350011, Zeichnung 235411
// DRUCKVERSION im Massstab 1:2,5, waagerecht in zwei Teile zerlegt:
//   Unterteil (alles bis zur Decke des Hohlraums im Kasten) und Deckel (Kastendecke mit den Auflagen)
// Abgeleitet von Hebelbank_Fuss_2350011.scad (Massstab 1:1). Die Geometrie des Fusses ist
// unveraendert; neu sind nur der Abschnitt "Druckversion" direkt hier unten und die Module
// am Ende der Datei.
//
// Trennung: an der Decke des Hohlraums (z_decke_u = 418 im Original, 167,2 mm im Druck).
// Damit ist der Hohlraum im Unterteil nach oben offen und braucht keine Stuetzen;
// der Deckel ist eine 8,4 mm dicke Platte (6,8 Decke + 1,6 Auflagen) mit ebener Unterseite.
// Die Trennflaechen sind eben, ohne Zapfen (zum Verkleben). Im Unterteil gehen die Waende des
// Hohlraums gerade bis zur Trennflaeche hoch (die Eckenrundung an der Decke entfaellt).
//
// Auswahl des Teils ueber die Variable "teil":
//   "unterteil", "deckel"  -> Einzelteile (Unterteil in Einbaulage, Deckel mit der Trennflaeche auf Z = 0)
//   "zusammen"             -> beide Teile zusammengesetzt (Kontrolle)
//   "explosion"            -> Deckel angehoben (Ansicht)
teil        = "zusammen";
massstab    = 2.5;      // 1 : 2,5
explosion_h = 12;       // Anhebung des Deckels in der Ansicht "explosion" (Druckmass in mm)

// ---------------------------------------------------------------------------------------------
// Ab hier das unveraenderte Modell im Massstab 1:1 (Masse in mm des Originals)
// Hebelbank - Noga nastawnicy (Hebelbankfuss) 2350011, Zeichnung 235411 (Hebelbankfuss.pdf)
// Gussteil: Kasten oben (Auflage der Hebelbank), zwei schraege Beine, Steg 15 mit Durchbruechen,
// Fuss links und rechts (100 breit), Ausleger nach rechts mit Strebe.
// Aufbau: alle Gurte/Flansche 70 breit, Steg 15 dick in der Mitte, Fuesse 100 breit.
// Massstab 1:1, Masse in mm.
// Koordinaten: X = nach rechts in der Vorderansicht, 0 = Mittellinie der Zeichnung
//              Z = nach oben, 0 = Aufstandsflaeche der Fuesse
//              Y = Tiefe, 0 = Mitte des Stegs, -Y = vorn (dem Betrachter der Vorderansicht zugewandt)
// ANNAHME = nicht bemasst, aus der Zeichnung abgegriffen oder angenommen

/* [Hauptmasse] */
b_gurt   = 70;     // Breite aller Gurte (Draufsicht "70", "35")
t_steg   = 15;     // Stegdicke (Schnitt A-A "15")
t_gurt   = 15;     // Gurtdicke der Beine (Vorderansicht "15")
h_ges    = 439;    // Gesamthoehe (439 -0,1)
b_fuss   = 100;    // Breite der Fuesse (Draufsicht "100", "50")
h_fuss   = 45;     // Hoehe der Fuesse

/* [Kasten oben] */
z_schulter = h_ges - 83;        // 356: Oberkante der Schulter = Boden des Hohlraums
z_kasten_u = h_ges - 98;        // 341: Unterkante Kasten = Oberkante der Stegtasche
h_auflage  = 4;                 // Auflagen stehen 4 ueber der Kastenoberseite
t_decke    = 17;                // Deckendicke des Kastens
z_decke_o  = h_ges - h_auflage; // 435
z_decke_u  = z_decke_o - t_decke; // 418 = Decke des Hohlraums
x_auflage  = [41, 69];          // Auflagen: 41 bis 69 von der Mitte, beidseitig (28 breit)
x_kasten_o = [-79, 76];         // Kastenaussenseite oben (15 unter Oberkante gemessen)
x_kasten_u = [-87, 84];         // Kastenaussenseite an der Schulter
z_kasten_mass = h_ges - 15;     // 424: Hoehe, auf der 79/76 gelten
x_schulter = [-112, 117];       // Aussenkante der Schulter = Beginn der Beine
r_kasten_schulter = 10;
r_schulter = 15;
r_kasten_or = 10;               // Kastenecke oben rechts
r_kasten_ol = 5;                // Kastenecke oben links (ANNAHME)
hohl_x_o = 69;                  // Hohlraum: halbe Laenge oben
hohl_x_u = 74;                  // Hohlraum: halbe Laenge unten
hohl_y   = 24;                  // Hohlraum: halbe Breite (Schnitt A-A "24 24")
r_hohl   = 4;                   // Eckenrundung Hohlraum (ANNAHME)
langloch_l = 50;                // Langloch in der Decke, mittig
langloch_b = 20;
d_schraube = 23;                // alle Schraubenloecher D23
x_loch_kasten = 55;             // Loecher D23 in den Auflagen, +-55
y_loch_kasten = 11;             // 11 aus der Mitte: links nach vorn, rechts nach hinten
passstift_loecher = false;      // Loecher D10 fuer Passstifte: laut Zeichnung erst beim Zusammenbau gebohrt
d_passstift = 10;
y_passstift = 16.5;             // ANNAHME (abgegriffen), jeweils auf der anderen Seite als das Loch D23

/* [Beine und Steg] */
x_bein_u   = [-176, 177];       // Bein-Aussenlinie, verlaengert bis zur Gurtunterkante (Z = 25)
z_gurt_u   = z_schulter - 331;  // 25: Unterkante des unteren Gurts
z_gurt_o   = z_gurt_u + 15;     // 40: Oberkante des unteren Gurts = Boden der Stegtasche
r_tasche_o = 7;                 // Stegtasche oben (rechts bemasst, links ANNAHME gleich)
r_tasche_ul = 26;
r_tasche_ur = 10;
a_fenster  = 50;                // Abstand Gurt-Innenkante bis grosses Fenster (senkrecht zum Bein)
z_fenster_k = [z_kasten_u - 50, z_kasten_u];          // kleine Fenster: 291 bis 341
x_fenster_k = [23, 88];                               // kleine Fenster: 23 bis 88 von der Mitte (65 breit)
r_fenster_k = 5;
z_fenster_g = [z_kasten_u - 100 - 141, z_kasten_u - 100]; // grosses Fenster: 100 bis 241
r_fenster_go = 14;
r_fenster_gu = 24;
r_bogen    = 100;               // Bogen unter dem Gurt zu den Fuessen

/* [Fuesse] */
x_fuss_l = [-270, -200];
x_fuss_r = [250, 320];
nut_b = 30; nut_h = 15; nut_a = 20;   // Nut unten im Fuss: 30 breit, 15 hoch, 20 von der Innenkante
r_nut = 2;                            // ANNAHME
r_fuss = 4;                           // Eckenrundung der Fuesse in der Draufsicht (ANNAHME)
x_loch_fuss = [-235, 285];
y_loch_fuss = 30;                     // links vorn, rechts hinten
vier_loecher = false;                 // "Uwaga": Beine auf Stoessen der U-Profile bekommen vier Loecher

/* [Knagge links] */
x_knagge = -265;                // Dreieckssteg beginnt 5 von der Fuss-Aussenkante
z_knagge = z_gurt_u + 100;      // 125: Mass "100" ab Gurtunterkante (so gezeichnet; siehe Teileliste)
r_bein_fuss = 15;

/* [Ausleger rechts] */
z_arm     = 145;                // Oberkante der Auflagen am Ausleger (145 -0,1)
h_auflage_arm = 3;
z_arm_o   = z_arm - h_auflage_arm;  // 142
t_arm     = 17;
z_arm_u   = z_arm_o - t_arm;        // 125
x_auflage_arm = [[195, 225], [445, 475]];
x_arm_ende = 483;
z_block_u = z_arm_o - 32;       // 110: Unterkante des Endblocks (32 ab Oberflaeche, ANNAHME ab 142)
l_block   = 58;
r_arm_bein = 15;
r_arm_ende = 4;                 // ANNAHME
x_rippe   = [235, 250];         // senkrechte Rippe 15 ueber der Fuss-Innenkante
t_strebe  = 20;
z_strebe_fuss = 5;              // Strebe setzt 5 ueber der Aufstandsflaeche am Fuss an
x_fenster_a = [180, 235];       // Fenster 55 x 40 unter der ersten Auflage
z_fenster_a = [z_arm_u - 40, z_arm_u];
x_loch_arm = [210, 460];

$fn = 64;
eps = 0.01;

// ---------- Hilfsfunktionen ----------
function _u(v) = v / norm(v);
function _r(p) = len(p) > 2 ? p[2] : 0;
function _p(p) = [p[0], p[1]];
// Ecke p1 zwischen p0 und p2 mit Radius r ausrunden
function _ecke(p0, p1, p2, r, n) = r <= 0 ? [p1] :
    let(v1 = _u(p0 - p1), v2 = _u(p2 - p1), th = acos(max(-1, min(1, v1 * v2))),
        t = r / tan(th / 2), a = p1 + v1 * t, b = p1 + v2 * t,
        c = p1 + _u(v1 + v2) * r / sin(th / 2),
        a0 = atan2(a[1] - c[1], a[0] - c[0]), a1 = atan2(b[1] - c[1], b[0] - c[0]),
        d0 = a1 - a0, d = d0 > 180 ? d0 - 360 : d0 < -180 ? d0 + 360 : d0)
    [for (i = [0:n]) c + r * [cos(a0 + d * i / n), sin(a0 + d * i / n)]];
// Polygon aus Punkten [x, z, r]
function rpoly(P, n = 12) = [for (i = [0:len(P) - 1])
    each _ecke(_p(P[(i + len(P) - 1) % len(P)]), _p(P[i]), _p(P[(i + 1) % len(P)]), _r(P[i]), n)];
function bogen(c, r, a0, a1, n = 24) = [for (i = [0:n]) c + r * [cos(a0 + (a1 - a0) * i / n), sin(a0 + (a1 - a0) * i / n)]];

// ---------- abgeleitete Geometrie ----------
kL = (x_schulter[0] - x_bein_u[0]) / (z_schulter - z_gurt_u);   // Neigung linkes Bein (dx/dz)
kR = (x_bein_u[1] - x_schulter[1]) / (z_schulter - z_gurt_u);   // Neigung rechtes Bein
fL = sqrt(1 + kL * kL);
fR = sqrt(1 + kR * kR);
function xLa(z) = x_schulter[0] - (z_schulter - z) * kL;        // linkes Bein aussen
function xRa(z) = x_schulter[1] + (z_schulter - z) * kR;        // rechtes Bein aussen
function xLi(z) = xLa(z) + t_gurt * fL;                         // Gurt-Innenkante
function xRi(z) = xRa(z) - t_gurt * fR;
function xLf(z) = xLa(z) + (t_gurt + a_fenster) * fL;           // Kante grosses Fenster
function xRf(z) = xRa(z) - (t_gurt + a_fenster) * fR;

// Bogen R100: tangential an die Gurtunterkante, endet an der unteren Innenecke des Fusses
bog_dx = sqrt(r_bogen * r_bogen - (r_bogen - z_gurt_u) * (r_bogen - z_gurt_u));
bog_cL = [x_fuss_l[1] + bog_dx, z_gurt_u - r_bogen];
bog_cR = [x_fuss_r[0] - bog_dx, z_gurt_u - r_bogen];
bog_a  = atan2(r_bogen - z_gurt_u, bog_dx);                      // Winkel des Bogenendes am Fuss

// Kastenseiten bis zur Oberkante verlaengert
kKL = (x_kasten_u[0] - x_kasten_o[0]) / (z_schulter - z_kasten_mass);
kKR = (x_kasten_u[1] - x_kasten_o[1]) / (z_schulter - z_kasten_mass);
xKL_o = x_kasten_o[0] - (z_decke_o - z_kasten_mass) * kKL;
xKR_o = x_kasten_o[1] - (h_ges - z_kasten_mass) * kKR;

// Strebe: Aussenlinie unter 45 Grad vom Fuss (320, 5) zum Endblock
x_strebe_o = x_arm_ende - l_block;                               // 425
// (ergibt mit z_block_u = 110 genau 45 Grad)
s_strebe = (z_block_u - z_strebe_fuss) / (x_strebe_o - x_fuss_r[1]);
function zStrebe_i(x) = z_strebe_fuss + (x - x_fuss_r[1]) * s_strebe + t_strebe * sqrt(1 + s_strebe * s_strebe);
function xStrebe_i(z) = x_fuss_r[1] + (z - z_strebe_fuss - t_strebe * sqrt(1 + s_strebe * s_strebe)) / s_strebe;

function nut(x_innen, richtung) = // Nutpunkte, x_innen = Innenkante des Fusses, richtung = +1 nach rechts
    richtung > 0 ? [[x_innen + nut_a, 0], [x_innen + nut_a, nut_h, r_nut], [x_innen + nut_a + nut_b, nut_h, r_nut], [x_innen + nut_a + nut_b, 0]]
                 : [[x_innen - nut_a - nut_b, 0], [x_innen - nut_a - nut_b, nut_h, r_nut], [x_innen - nut_a, nut_h, r_nut], [x_innen - nut_a, 0]];

// Aussenkontur aller 70 breiten Teile (Vorderansicht), gegen den Uhrzeigersinn
kontur_70 = concat(
    // erste und letzte Ecke jeder Teilliste haben keinen Radius, die Boegen R100 schliessen dort an
    rpoly(concat([[x_fuss_l[0], 0]], nut(x_fuss_l[1], -1), [[x_fuss_l[1], 0]])),
    [for (i = [1:23]) bogen(bog_cL, r_bogen, 180 - bog_a, 90)[i]],
    [for (i = [0:23]) bogen(bog_cR, r_bogen, 90, bog_a)[i]],
    rpoly(concat(
        [[x_fuss_r[0], 0]], nut(x_fuss_r[0], 1),
        [[x_fuss_r[1], 0], [x_fuss_r[1], z_strebe_fuss], [x_strebe_o, z_block_u],
         [x_arm_ende, z_block_u], [x_arm_ende, z_arm_o, r_arm_ende],
         [x_auflage_arm[1][1], z_arm_o], [x_auflage_arm[1][1], z_arm], [x_auflage_arm[1][0], z_arm], [x_auflage_arm[1][0], z_arm_o],
         [x_auflage_arm[0][1], z_arm_o], [x_auflage_arm[0][1], z_arm], [x_auflage_arm[0][0], z_arm], [x_auflage_arm[0][0], z_arm_o],
         [xRa(z_arm_o), z_arm_o, r_arm_bein],
         [x_schulter[1], z_schulter, r_schulter], [x_kasten_u[1], z_schulter, r_kasten_schulter],
         [xKR_o, h_ges, r_kasten_or],
         [x_auflage[0], h_ges], [x_auflage[0], z_decke_o], [-x_auflage[0], z_decke_o], [-x_auflage[0], h_ges],
         [-x_auflage[1], h_ges], [-x_auflage[1], z_decke_o],
         [xKL_o, z_decke_o, r_kasten_ol],
         [x_kasten_u[0], z_schulter, r_kasten_schulter], [x_schulter[0], z_schulter, r_schulter],
         [xLa(h_fuss), h_fuss, r_bein_fuss],
         [x_fuss_l[0], h_fuss]]))
);

// Knagge links: Dreieckssteg (nur Stegdicke) zwischen Fuss und Bein
knagge = [[x_knagge, h_fuss], [xLa(h_fuss) + 5, h_fuss], [xLa(z_knagge) + 5, z_knagge], [xLa(z_knagge), z_knagge]];

// Taschen: hier steht nur der Steg
tasche_haupt = rpoly([[xLi(z_kasten_u), z_kasten_u, r_tasche_o], [xLi(z_gurt_o), z_gurt_o, r_tasche_ul],
                      [xRi(z_gurt_o), z_gurt_o, r_tasche_ur], [xRi(z_kasten_u), z_kasten_u, r_tasche_o]]);
tasche_arm1  = rpoly([[xRa(z_arm_u), z_arm_u, 15], [xRa(z_gurt_o), z_gurt_o, 15],
                      [x_rippe[0], z_gurt_o, 15], [x_rippe[0], z_arm_u, 5]]);
tasche_arm2  = rpoly([[x_rippe[1], z_arm_u, 15], [x_rippe[1], h_fuss, 15],
                      [xStrebe_i(h_fuss), h_fuss, 30], [xStrebe_i(z_arm_u), z_arm_u, 20]]);

// Fenster: Durchbrueche im Steg
function rechteck(x, z, r) = rpoly([[x[0], z[0], r], [x[1], z[0], r], [x[1], z[1], r], [x[0], z[1], r]]);
fenster_kl = rechteck([-x_fenster_k[1], -x_fenster_k[0]], z_fenster_k, r_fenster_k);
fenster_kr = rechteck(x_fenster_k, z_fenster_k, r_fenster_k);
fenster_g  = rpoly([[xLf(z_fenster_g[1]), z_fenster_g[1], r_fenster_go], [xLf(z_fenster_g[0]), z_fenster_g[0], r_fenster_gu],
                    [xRf(z_fenster_g[0]), z_fenster_g[0], r_fenster_gu], [xRf(z_fenster_g[1]), z_fenster_g[1], r_fenster_go]]);
fenster_a  = rechteck(x_fenster_a, z_fenster_a, 5);

// ---------- 2D-Bausteine (X/Z-Ebene der Vorderansicht) ----------
module taschen_2d() { polygon(tasche_haupt); polygon(tasche_arm1); polygon(tasche_arm2); }
module fenster_2d() { polygon(fenster_kl); polygon(fenster_kr); polygon(fenster_g); polygon(fenster_a); }
module gurte_2d()   { difference() { polygon(kontur_70); taschen_2d(); } }
module steg_2d() {
    difference() {
        intersection() {
            union() { polygon(kontur_70); polygon(knagge); }
            offset(delta = 2) union() { taschen_2d(); polygon(knagge); }   // Steg greift 2 in die Gurte
        }
        fenster_2d();
    }
}
// Vorderansicht als 2D (zum Vergleich mit der Zeichnung)
module vorderansicht_2d() {
    difference() { union() { polygon(kontur_70); polygon(knagge); } fenster_2d(); }
}

// 2D-Profil der Vorderansicht nach 3D: Dicke d in Y, mittig
module profil(d) { rotate([90, 0, 0]) linear_extrude(height = d, center = true) children(); }

module fuss(x) {
    intersection() {
        profil(b_fuss)
            polygon(rpoly(concat([[x[0], 0]],
                                 x[0] < 0 ? nut(x[1], -1) : nut(x[0], 1),
                                 [[x[1], 0], [x[1], h_fuss], [x[0], h_fuss]])));
        linear_extrude(height = h_fuss)
            translate([x[0] + r_fuss, -b_fuss / 2 + r_fuss])
                offset(r = r_fuss) square([x[1] - x[0] - 2 * r_fuss, b_fuss - 2 * r_fuss]);
    }
}

module loch(x, y, z0, z1, d = d_schraube) { translate([x, y, z0]) cylinder(d = d, h = z1 - z0); }

module hebelbankfuss_2350011() {
    difference() {
        union() {
            profil(t_steg) steg_2d();
            profil(b_gurt) gurte_2d();
            fuss(x_fuss_l);
            fuss(x_fuss_r);
        }
        // Hohlraum im Kasten
        profil(2 * hohl_y)
            polygon(rpoly([[-hohl_x_u, z_schulter, r_hohl], [hohl_x_u, z_schulter, r_hohl],
                           [hohl_x_o, z_decke_u, r_hohl], [-hohl_x_o, z_decke_u, r_hohl]], 6));
        // Langloch in der Decke
        translate([0, 0, z_decke_u - 1]) linear_extrude(height = t_decke + 2)
            hull() for (s = [-1, 1]) translate([s * (langloch_l - langloch_b) / 2, 0]) circle(d = langloch_b);
        // Schraubenloecher im Kasten (durch Decke und Boden bis in die kleinen Fenster)
        loch(-x_loch_kasten, -y_loch_kasten, z_kasten_u - 1, h_ges + 1);
        loch( x_loch_kasten,  y_loch_kasten, z_kasten_u - 1, h_ges + 1);
        if (passstift_loecher) {
            loch(-x_loch_kasten,  y_passstift, z_decke_u - 1, h_ges + 1, d_passstift);
            loch( x_loch_kasten, -y_passstift, z_decke_u - 1, h_ges + 1, d_passstift);
        }
        // Schraubenloecher im Ausleger
        loch(x_loch_arm[0], 0, z_arm_u - 1, z_arm + 1);
        loch(x_loch_arm[1], 0, z_block_u - 1, z_arm + 1);
        // Schraubenloecher in den Fuessen
        loch(x_loch_fuss[0], -y_loch_fuss, -1, h_fuss + 1);
        loch(x_loch_fuss[1],  y_loch_fuss, -1, h_fuss + 1);
        if (vier_loecher) {
            loch(x_loch_fuss[0],  y_loch_fuss, -1, h_fuss + 1);
            loch(x_loch_fuss[1], -y_loch_fuss, -1, h_fuss + 1);
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Druckversion: Teilung an der Decke des Hohlraums
z_trenn = z_decke_u;    // 418 im Original

// halbe Laenge des Hohlraums in der Hoehe z (gerade Seitenwand, ohne Eckenrundung)
function hohl_x(z) = hohl_x_o + (z_decke_u - z) * (hohl_x_u - hohl_x_o) / (z_decke_u - z_schulter);
module teil_unterteil() {
    difference() {
        intersection() {
            hebelbankfuss_2350011();
            translate([-1000, -500, -10]) cube([2000, 1000, z_trenn + 10]);
        }
        // Die Eckenrundung des Hohlraums an der Decke (r_hohl) entfaellt im Unterteil: sie wuerde an der
        // Trennflaeche als duenne, nach innen ueberhaengende Lippe auslaufen. Die Seitenwaende gehen gerade hoch.
        profil(2 * hohl_y)
            polygon([[-hohl_x(z_trenn - 2 * r_hohl), z_trenn - 2 * r_hohl], [hohl_x(z_trenn - 2 * r_hohl), z_trenn - 2 * r_hohl],
                     [hohl_x(z_trenn + 1), z_trenn + 1], [-hohl_x(z_trenn + 1), z_trenn + 1]]);
    }
}
module teil_deckel() {
    intersection() {
        hebelbankfuss_2350011();
        translate([-1000, -500, z_trenn]) cube([2000, 1000, 500]);
    }
}
module lage() { scale(1 / massstab) children(); }

if (teil == "unterteil")   lage() teil_unterteil();
else if (teil == "deckel") lage() translate([0, 0, -z_trenn]) teil_deckel();
else if (teil == "explosion") {
    lage() teil_unterteil();
    translate([0, 0, explosion_h]) lage() teil_deckel();
}
else lage() hebelbankfuss_2350011();
