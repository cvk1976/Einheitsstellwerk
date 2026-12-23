// Signalhebel - Trzon (Stellhebel mit Handgriff) 2200181, Zeichnung 220241
// Schmiedeteil St2, Gesamthoehe 740 ab Nabenmitte
// Eigenstaendige Datei; aufgebaut wie Weichenhebel_Stellhebel_2260101, mit dem das Teil weitgehend uebereinstimmt.
// Unterschiede zu 2260101: kein seitliches Auge, kein Nocken auf der Vorderseite, keine Bohrung 13 N7,
// Schlitz nur 45 lang (108 bis 153), zweite Fuehrungsverbreiterung 63 bei 132 bis 150,
// Blatt verjuengt sich schon ab 210, die Bohrung 13 F8 sitzt in einem seitlichen Auge mit Ausrundungen R10
// Massstab 1:1, Masse in mm
// X/Y wie in der rechten Ansicht der Zeichnung (Ursprung = Nabenmitte, Y nach oben),
// Z = Dickenrichtung, +Z zeigt zum Betrachter dieser Ansicht (Nabenseite),
// -Z ist die Rueckseite mit den Fuehrungskloetzen fuer die Klinkenstange 2200141
$fn = 96;

// --- Handgriff ---
h_ges     = 740;
l_griff   = 255;
d_griff_o = 32;     // oben
d_griff_u = 30;     // unten (Vorderansicht "30"; Seitenansicht evtl. "26" - UNSICHER)
r_kuppe   = 10;
r_griff   = 3.5;    // Kehle Griff / Bund
d_bund    = 35;     // Bund D35 h11
h_bund    = 9;
r_hals    = 14;     // Auslauf der Blattflaechen in den Hals, R14
z_hals    = 13.4;   // bis zu dieser halben Dicke reicht der Bogen R14 (abgegriffen)
a_hals    = 0.6;    // ... dort ist er noch 0,6 unter dem Bund; von da laeuft die Kurve flach bis zur Aussenkante des Bunds
// --- Blatt ---
t_blatt   = 16;
b_unten   = 58;     // Blattbreite unten
b_oben    = 30;     // Blattbreite am Bund
b_fuehr   = 63;     // Fuehrungsverbreiterung 21,5 + 20 + 21,5
y_fuehr0  = 61;  y_fuehr1 = 74;      // untere Fuehrung, 13 hoch
y_fuehr2  = 132; y_fuehr3 = 150;     // obere Fuehrung, 18 hoch (Mass 132 und 18)
y_konus   = 210;    // bis hier ist das Blatt 58 breit, darueber verjuengt es sich geradlinig bis zum Bund
y_dick    = 137;    // bis hier reicht die dickere untere Zone der Rueckseite (Mass 137 in der Seitenansicht)
d_fuss    = 60;     // Rundung um die Nabe
// --- Nabe ---
d_nabe    = 56;     // 56 h8
l_nabe    = 53;     // steht 53 ueber die Blattvorderseite
z_vorn_u  = 9.5;    // Blattvorderseite unter y = 61
z_hint_u  = -10.5;  // Blattrueckseite unter dem unteren Klotz (73 - 53 - 9,5)
d_bohr    = 28;     // 28 G7. Zeichnung nennt ausserdem 36 N7 (vermutlich Sitz einer Buchse) - UNSICHER
// --- Schlitz fuer die Klinkenstange ---
b_schlitz = 20;     // 20 F8
y_schl0   = 108;  l_schl = 45;     // 45 lang; Beginn 108 abgegriffen (Masszahl schlecht lesbar)
// --- oberer Bereich ---
x_lasche = 23; y_lasche = 436; d_lasche = 30; d_lasche_b = 13;   // 13 F8
r_kehle  = 10;                                                    // Ausrundungen zwischen Auge und Blatt
t_lasche = 20;                                                    // 20 h11: nur der Ring D30 um die oberste Bohrung, das Blatt bleibt 16
loch64 = [[-13, 333], [16, 308]];                                 // Bohrungen D6,4
// --- Zunge links ---
x_zunge = -42; y_zunge = 260; r_zunge = 8; d_zunge_b = 8.25; t_zunge = t_blatt;   // Zunge so dick wie das Blatt (16), als Gabel:
b_zunge_schl = 8;   // Schlitz 8 breit in der Mitte, beidseitig bleiben 4 stehen (Seitenansicht: 4 / 8)
a_zunge_schl = 11;  // Schlitzgrund 11 rechts der Bohrungsmitte (Masse 8 + 11 bzw. 19 ab Zungenspitze)
r_zunge_k = 10;     // Ausrundungen zwischen Zunge und Blattkante
// --- Fuehrungskloetze auf der Rueckseite (je 2 Zinken mit M8) ---
y_kl      = [281, 125];
b_kl      = 46;  h_kl_fuss = 28;  h_kl_kopf = 22;
z_kl_kopf = z_hint_u - 30;          // Stirnflaeche, 30 hinter der unteren Rueckseite
t_nut_ob  = 20;                     // oberer Klotz: Nut 20 tief, darunter Steg
a_m8      = 16;  d_m8 = 8;  t_m8 = 15;
// --- Schmierbohrung M8x1 ---
w_schm = 19.5;      // Grad ueber der Waagerechten (10 ueber Mitte am Umfang)

y_bund = h_ges - l_griff - h_bund;      // 476

module griff() {
    rotate([-90, 0, 0]) rotate_extrude()
        polygon(concat(
            [[0, y_bund], [d_bund / 2, y_bund], [d_bund / 2, y_bund + h_bund],
             [d_griff_u / 2 + r_griff, y_bund + h_bund]],
            [for (a = [270 : -15 : 180]) [d_griff_u / 2 + r_griff + r_griff * cos(a),
                                         y_bund + h_bund + r_griff + r_griff * sin(a)]],
            [for (a = [0 : 10 : 90]) [d_griff_o / 2 - r_kuppe + r_kuppe * cos(a),
                                      h_ges - r_kuppe + r_kuppe * sin(a)]],
            [[0, h_ges]]
        ));
}

// Hals: Uebergang vom 16 dicken Blatt auf den Bund. Die Blattflaechen beginnen an einer geraden Linie
// quer ueber das Blatt nach oben abzubiegen und laufen mit R14 (Seitenansicht) bis zur Aussenkante des
// Bunds. Seitlich begrenzt das Rund des Bunds (D35) den Uebergang; die Kante zwischen beiden ist der
// Bogen in der Vorderansicht (Scheitel am Bund, Fusspunkte an den Blattkanten).
module hals() {
    hb = sqrt(r_hals * r_hals - pow(r_hals + t_blatt / 2 - z_hals, 2));   // Hoehe des Bogens R14
    h  = hb + a_hals;                                                     // Beginn des Uebergangs unter dem Bund
    n  = 32;
    intersection() {
        translate([0, y_bund - h, 0]) rotate([-90, 0, 0]) cylinder(d = d_bund, h = h + 0.01);
        linear_extrude(100, center = true) blatt_2d();                    // seitlich wie der Blattumriss
        // Profil in der Seitenansicht (y, z), ueber die Breite gezogen
        rotate([90, 0, 90]) linear_extrude(d_bund + 2, center = true)
            polygon(concat(
                [for (i = [0 : n]) let (a = asin(hb / r_hals) * i / n)
                    [y_bund - h + r_hals * sin(a), t_blatt / 2 + r_hals - r_hals * cos(a)]],
                // vom Ende des Bogens laeuft die Kurve bis an die Aussenkante des Bunds
                [[y_bund, d_bund / 2], [y_bund + 0.01, d_bund / 2], [y_bund + 0.01, -d_bund / 2], [y_bund, -d_bund / 2]],
                [for (i = [n : -1 : 0]) let (a = asin(hb / r_hals) * i / n)
                    [y_bund - h + r_hals * sin(a), -(t_blatt / 2 + r_hals - r_hals * cos(a))]]));
    }
}

function x_konus(y) = b_unten / 2 - (b_unten - b_oben) / 2 * (y - y_konus) / (y_bund - y_konus);   // halbe Blattbreite ueber y_konus
module blatt_roh_2d() {
    rechts = [[b_unten / 2, 0],
              [b_unten / 2, y_fuehr0 - 8], [b_fuehr / 2, y_fuehr0 - 2], [b_fuehr / 2, y_fuehr1 + 3], [b_unten / 2, y_fuehr1 + 8],
              [b_unten / 2, y_fuehr2 - 6], [b_fuehr / 2, y_fuehr2], [b_fuehr / 2, y_fuehr3], [b_unten / 2, y_fuehr3 + 6],
              [b_unten / 2, y_konus], [b_oben / 2, y_bund + 0.01]];
    polygon(concat(rechts, [for (i = [len(rechts) - 1 : -1 : 0]) [-rechts[i][0], rechts[i][1]]]));
    circle(d = d_fuss);
    translate([x_lasche, y_lasche]) circle(d = d_lasche);
}
module blatt_2d() {
    // Ausrundungen R10 zwischen dem Auge der Bohrung 13 F8 und der Blattkante (nur dort)
    intersection() {
        offset(r = -r_kehle) offset(r = r_kehle) blatt_roh_2d();
        translate([5, y_lasche - d_lasche / 2 - 2 * r_kehle]) square([40, d_lasche + 4 * r_kehle]);
    }
    blatt_roh_2d();
}

module rundrechteck(x0, x1, y0, y1, r) {
    hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r = r, $fn = 24);
}

module klotz(yc, z_fuss) {
    hull() {
        translate([0, 0, z_fuss - 0.01]) linear_extrude(0.01)
            rundrechteck(-b_kl / 2, b_kl / 2, yc - h_kl_fuss / 2, yc + h_kl_fuss / 2, 3);
        translate([0, 0, z_kl_kopf]) linear_extrude(0.01)
            rundrechteck(-b_kl / 2, b_kl / 2, yc - h_kl_kopf / 2, yc + h_kl_kopf / 2, 3);
    }
}

module koerper() {
    griff();
    hals();
    // Blatt 16 dick
    translate([0, 0, -t_blatt / 2]) linear_extrude(t_blatt) blatt_2d();
    // unterer Bereich (bis y_dick): Rueckseite 2,5 weiter hinten, ganz unten auch die Vorderseite 1,5 weiter vorn
    translate([0, 0, z_hint_u]) linear_extrude(t_blatt / 2 - z_hint_u)
        intersection() { blatt_2d(); translate([-50, -40]) square([100, 40 + y_dick]); }
    translate([0, 0, 0]) linear_extrude(z_vorn_u)
        intersection() { blatt_2d(); translate([-50, -40]) square([100, 40 + y_fuehr0]); }
    // Ring D30 um die oberste Bohrung 13 F8: 20 h11 dick, steht beidseitig 2 ueber das 16 dicke Blatt
    // (0,01 kleiner als der Blattumriss, damit keine deckungsgleichen Flaechen entstehen)
    translate([x_lasche, y_lasche, -t_lasche / 2]) cylinder(d = d_lasche - 0.01, h = t_lasche);
    // Zunge links
    // rundes Auge R8 mit Hals, oben und unten mit R10 in die Blattkante ausgerundet
    translate([0, 0, -t_zunge / 2]) linear_extrude(t_zunge)
        intersection() {
            offset(r = -r_zunge_k) offset(r = r_zunge_k) {
                blatt_roh_2d();
                translate([x_zunge, y_zunge]) circle(r = r_zunge);
                translate([x_zunge, y_zunge - r_zunge]) square([-x_zunge - 20, 2 * r_zunge]);
            }
            translate([x_zunge - r_zunge - 1, y_zunge - r_zunge - 2 * r_zunge_k]) square([-x_zunge + r_zunge + 1 - 20, 2 * r_zunge + 4 * r_zunge_k]);
        }
    // Nabe
    translate([0, 0, z_vorn_u - 0.01]) cylinder(d = d_nabe, h = l_nabe - 2 + 0.01, $fn = 160);
    translate([0, 0, z_vorn_u + l_nabe - 2]) cylinder(d1 = d_nabe, d2 = d_nabe - 3, h = 2, $fn = 160);
    // Fuehrungskloetze hinten
    klotz(y_kl[0], -t_blatt / 2);
    klotz(y_kl[1], z_hint_u);
}

module senkbohrung(d, t, vorn, hinten) {
    // Bohrung in Z mit 60-Grad-Ansenkung 1 tief; t = Dicke an der Stelle
    cylinder(d = d, h = 100, center = true, $fn = 64);
    e = 2 * tan(30);
    if (vorn) translate([0, 0, t / 2 - 1]) cylinder(d1 = d, d2 = d + e * 1.01, h = 1.01, $fn = 64);
    if (hinten) translate([0, 0, -t / 2 - 0.01]) cylinder(d1 = d + e * 1.01, d2 = d, h = 1.01, $fn = 64);
}

module stellhebel_2200181() {
    difference() {
        koerper();
        // Nabenbohrung
        translate([0, 0, z_hint_u - 1]) cylinder(d = d_bohr, h = 100, $fn = 128);
        // Schlitz 20 F8 x 45 durch das Blatt
        translate([-b_schlitz / 2, y_schl0, -30]) cube([b_schlitz, l_schl, 60]);
        // Nut der Fuehrungskloetze
        translate([-b_schlitz / 2, y_kl[0] - 20, z_kl_kopf - 1]) cube([b_schlitz, 40, t_nut_ob + 1]);
        translate([-b_schlitz / 2, y_kl[1] - 20, z_kl_kopf - 1]) cube([b_schlitz, 40, 40]);
        // M8 in den Zinken
        for (yc = y_kl, s = [-1, 1]) translate([s * a_m8, yc, z_kl_kopf - 0.01])
            cylinder(d = d_m8, h = t_m8, $fn = 32);
        // Bohrungen
        translate([x_lasche, y_lasche, 0]) senkbohrung(d_lasche_b, t_lasche, false, true);
        for (p = loch64) translate([p[0], p[1], 0]) cylinder(d = 6.4, h = 50, center = true, $fn = 32);
        translate([x_zunge, y_zunge, 0]) cylinder(d = d_zunge_b, h = 30, center = true, $fn = 48);
        // Schlitz in der Zunge
        translate([x_zunge - r_zunge - 5, y_zunge - 30, -b_zunge_schl / 2]) cube([r_zunge + 5 + a_zunge_schl, 60, b_zunge_schl]);
        // Schmierbohrung M8x1 (7 tief), dahinter D4 bis in die Nabenbohrung
        rotate([0, 0, w_schm]) rotate([0, 90, 0]) {
            cylinder(d = 4, h = d_fuss / 2 + 1, $fn = 24);
            translate([0, 0, d_fuss / 2 - 7]) cylinder(d = 8, h = 8, $fn = 32);
        }
    }
}

stellhebel_2200181();
