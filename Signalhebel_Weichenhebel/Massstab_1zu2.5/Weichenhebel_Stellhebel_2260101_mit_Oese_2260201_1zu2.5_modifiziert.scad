// Weichenhebel - Trzon (Stellhebel mit Handgriff) 2260101, Zeichnung 226231
// DRUCKVERSION im Massstab 1:2,5, mit angesetzter Oese (Uszko) 2260201, Zeichnung 226251
// Abgeleitet von Weichenhebel_Stellhebel_2260101.scad und Weichenhebel_Oese_2260201.scad (beide 1:1).
// Aenderungen gegenueber den Einzelteilen:
//   - die Oese ist fest mit dem Stellhebel verbunden (ein Druckteil)
//   - die Bohrung 13 N7 im Blatt, in der die Oese sitzt, entfaellt
//   - der Zapfen D13 x 20 der Oese entfaellt
//   - der Handgriff ist abgeschnitten (er wird aus einem Aluminiumstab gefertigt): Schnitt genau auf der
//     Oberseite des Bunds D35 x 9, also 485 ueber der Nabenmitte
//   - Bohrung von oben in der Hebelachse fuer einen Stuetzstab, der das Teil spaeter mit dem Handgriff verbindet
//   - zum Drucken in zwei Haelften geteilt, die spaeter verklebt werden: Schnitt in der Mittelebene des
//     16 dicken Blatts (Z = 0, in der Seitenansicht die Mitte). Jede Haelfte liegt mit der Schnittflaeche
//     flach auf dem Druckbett. Die Stabbohrung liegt in der Schnittebene (je Haelfte eine halbe Bohrung).
// Lage der Oese nach der Zusammenstellung 2261 (wie in Weichenhebel_Gesamt_2261.scad):
//   Kopf 22 x 15 x 33,5 steht auf der Blattvorderseite (Nabenseite) ueber der Bohrung 13 N7,
//   22 quer zum Hebel, 15 laengs, Bohrung D11 fuer die Spannschraube 2260111.
//   Die Oese ist um ihre Zapfenachse leicht im Uhrzeigersinn gedreht (oe_dreh): die Bohrungsachse zeigt
//   wie in der Hauptansicht von 2261 laengs Spannschraube und Feder 2260151 zum Schwanz des Kuppelhebels.
//
// Die Masse unten sind die des Originals (1:1, mm); verkleinert wird erst ganz am Ende.
massstab = 2.5;         // 1 : 2,5  (1 = Originalgroesse)
mit_oese = true;        // false: Stellhebel allein, mit Bohrung 13 N7
haelfte  = "beide";     // "vorn"   = Haelfte mit Nabe und Oese (Z > 0)
                        // "hinten" = Haelfte mit den Fuehrungskloetzen (Z < 0); wird umgedreht ausgegeben,
                        //            damit auch sie mit der Schnittflaeche unten liegt
                        // "beide"  = ungeteiltes Teil
ohne_griff = true;      // true: Handgriff oberhalb des Bunds D35 x 9 abgeschnitten
// Bohrung fuer den Stuetzstab zum Handgriff, von der Schnittflaeche aus in der Hebelachse.
// DRUCKMASSE in mm (also nach dem Verkleinern); nur wirksam mit ohne_griff = true
stab_d    = 4.1;        // Durchmesser (0 = keine Bohrung)
stab_tief = 40;         // Tiefe
// X/Y wie in der rechten Ansicht der Zeichnung (Ursprung = Nabenmitte, Y nach oben),
// Z = Dickenrichtung, +Z zeigt zum Betrachter dieser Ansicht (Nabenseite),
// -Z ist die Rueckseite mit den Fuehrungskloetzen fuer die Klinkenstange 2260181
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
y_fuehr0  = 61;  y_fuehr1 = 74;      // 13 hoch
d_fuss    = 60;     // Rundung um die Nabe
// --- Nabe ---
d_nabe    = 56;     // 56 h8
l_nabe    = 53;     // steht 53 ueber die Blattvorderseite
z_vorn_u  = 9.5;    // Blattvorderseite unter y = 61
z_hint_u  = -10.5;  // Blattrueckseite unter dem unteren Klotz (73 - 53 - 9,5)
d_bohr    = 28;     // 28 G7. Zeichnung nennt ausserdem 36 N7 (vermutlich Sitz einer Buchse) - UNSICHER
// --- Schlitz fuer die Klinkenstange ---
b_schlitz = 20;     // 20 F8
y_schl0   = 101;  l_schl = 115;
// --- seitliches Auge ---
x_auge = 40;  y_auge = 195;  d_auge = 42;  t_auge = 20;  d_auge_b = 16;   // 16 H7
r_kehle = 12;
// --- oberer Bereich ---
x_lasche = 23; y_lasche = 436; d_lasche = 30; d_lasche_b = 13;   // 13 F8
x_b13 = -3;  y_b13 = 408;  d_b13 = 13;                            // 13 N7
t_lasche = 20;                                                    // 20 h11: nur der Ring D30 um die oberste Bohrung, das Blatt bleibt 16
loch64 = [[-13, 333], [16, 308]];                                 // Bohrungen D6,4
// --- Zunge links ---
x_zunge = -42; y_zunge = 260; r_zunge = 8; d_zunge_b = 8.25; t_zunge = t_blatt;   // Zunge so dick wie das Blatt (16), als Gabel:
r_zunge_k = 3;      // Ausrundung zwischen Zunge und Blattkante: nicht bemasst, in der Zeichnung abgegriffen (oben 2,5 bis 3,3, unten 3,3 bis 3,5)
b_zunge_schl = 8;   // Schlitz 8 breit in der Mitte, beidseitig bleiben 4 stehen (Seitenansicht: 4 / 8)
a_zunge_schl = 11;  // Schlitzgrund 11 rechts der Bohrungsmitte (Masse 8 + 11 bzw. 19 ab Zungenspitze)
// --- Fuehrungskloetze auf der Rueckseite (je 2 Zinken mit M8) ---
y_kl      = [281, 125];
b_kl      = 46;  h_kl_fuss = 28;  h_kl_kopf = 22;
z_kl_kopf = z_hint_u - 30;          // Stirnflaeche, 30 hinter der unteren Rueckseite
t_nut_ob  = 20;                     // oberer Klotz: Nut 20 tief, darunter Steg
a_m8      = 16;  d_m8 = 8;  t_m8 = 15;
// --- Nocken auf der Vorderseite ---
nk_x = [12, 28];  nk_y = [216, 236];  nk_l = 22;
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

module blatt_roh_2d() {
    polygon([[-b_oben / 2, y_bund + 0.01], [-b_unten / 2, 250],
             [-b_unten / 2, y_fuehr1 + 8], [-b_fuehr / 2, y_fuehr1 + 3], [-b_fuehr / 2, y_fuehr0 - 2],
             [-b_unten / 2, y_fuehr0 - 8], [-b_unten / 2, 0], [b_unten / 2, 0],
             [b_unten / 2, y_fuehr0 - 8], [b_fuehr / 2, y_fuehr0 - 2], [b_fuehr / 2, y_fuehr1 + 3],
             [b_unten / 2, y_fuehr1 + 8], [b_unten / 2, 243], [18.8, 417],
             [b_oben / 2, 445], [b_oben / 2, y_bund + 0.01]]);
    circle(d = d_fuss);
    translate([x_lasche, y_lasche]) circle(d = d_lasche);
}
module blatt_2d() {
    // Ausrundungen R12 zwischen Blatt und seitlichem Auge
    offset(r = -r_kehle) offset(r = r_kehle) {
        blatt_roh_2d();
        translate([x_auge, y_auge]) circle(d = d_auge);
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
    // unterer Bereich (bis Oberkante des unteren Klotzes): Rueckseite 2,5 weiter hinten, ganz unten auch die Vorderseite 1,5 weiter vorn
    translate([0, 0, z_hint_u]) linear_extrude(t_blatt / 2 - z_hint_u)
        intersection() { blatt_2d(); translate([-50, -40]) square([100, 40 + y_kl[1] + h_kl_fuss / 2]); }
    translate([0, 0, 0]) linear_extrude(z_vorn_u)
        intersection() { blatt_2d(); translate([-50, -40]) square([100, 40 + y_fuehr0]); }
    // Ring D30 um die oberste Bohrung 13 F8: 20 h11 dick, steht beidseitig 2 ueber das 16 dicke Blatt
    // (0,01 kleiner als der Blattumriss, damit keine deckungsgleichen Flaechen entstehen)
    translate([x_lasche, y_lasche, -t_lasche / 2]) cylinder(d = d_lasche - 0.01, h = t_lasche);
    // seitliches Auge 20 dick
    translate([x_auge, y_auge, -t_auge / 2]) cylinder(d = d_auge, h = t_auge);
    // Zunge links
    // oben und unten mit r_zunge_k in die Blattkante ausgerundet
    translate([0, 0, -t_zunge / 2]) linear_extrude(t_zunge)
        intersection() {
            offset(r = -r_zunge_k) offset(r = r_zunge_k) {
                blatt_roh_2d();
                hull() {
                    translate([x_zunge, y_zunge]) circle(r = r_zunge);
                    translate([-b_unten / 2 + 3, y_zunge - r_zunge]) square([1, 2 * r_zunge]);
                }
            }
            translate([x_zunge - r_zunge - 1, y_zunge - r_zunge - 2 * r_zunge_k]) square([-x_zunge + r_zunge + 1 - 20, 2 * r_zunge + 4 * r_zunge_k]);
        }
    // Nabe
    translate([0, 0, z_vorn_u - 0.01]) cylinder(d = d_nabe, h = l_nabe - 2 + 0.01, $fn = 160);
    translate([0, 0, z_vorn_u + l_nabe - 2]) cylinder(d1 = d_nabe, d2 = d_nabe - 3, h = 2, $fn = 160);
    // Fuehrungskloetze hinten
    klotz(y_kl[0], -t_blatt / 2);
    klotz(y_kl[1], z_hint_u);
    // Nocken vorn
    hull() {
        translate([0, 0, t_blatt / 2 - 0.01]) linear_extrude(0.01)
            rundrechteck(nk_x[0], nk_x[1], nk_y[0], nk_y[1], 2);
        translate([0, 0, t_blatt / 2 + nk_l - 0.01]) linear_extrude(0.01)
            rundrechteck(nk_x[0] + 2, nk_x[1] - 2, nk_y[0], nk_y[1] - 3, 2);
    }
}

module senkbohrung(d, t, vorn, hinten) {
    // Bohrung in Z mit 60-Grad-Ansenkung 1 tief; t = Dicke an der Stelle
    cylinder(d = d, h = 100, center = true, $fn = 64);
    e = 2 * tan(30);
    if (vorn) translate([0, 0, t / 2 - 1]) cylinder(d1 = d, d2 = d + e * 1.01, h = 1.01, $fn = 64);
    if (hinten) translate([0, 0, -t / 2 - 0.01]) cylinder(d1 = d + e * 1.01, d2 = d, h = 1.01, $fn = 64);
}

module stellhebel_2260101() {
    difference() {
        koerper();
        // Nabenbohrung
        translate([0, 0, z_hint_u - 1]) cylinder(d = d_bohr, h = 100, $fn = 128);
        // Schlitz 20 F8 x 115 durch das Blatt
        translate([-b_schlitz / 2, y_schl0, -30]) cube([b_schlitz, l_schl, 60]);
        // Nut der Fuehrungskloetze
        translate([-b_schlitz / 2, y_kl[0] - 20, z_kl_kopf - 1]) cube([b_schlitz, 40, t_nut_ob + 1]);
        translate([-b_schlitz / 2, y_kl[1] - 20, z_kl_kopf - 1]) cube([b_schlitz, 40, 40]);
        // M8 in den Zinken
        for (yc = y_kl, s = [-1, 1]) translate([s * a_m8, yc, z_kl_kopf - 0.01])
            cylinder(d = d_m8, h = t_m8, $fn = 32);
        // Bohrungen
        translate([x_auge, y_auge, 0]) senkbohrung(d_auge_b, t_auge, true, true);
        translate([x_lasche, y_lasche, 0]) senkbohrung(d_lasche_b, t_lasche, false, true);
        if (!mit_oese) translate([x_b13, y_b13, 0]) senkbohrung(d_b13, t_blatt, false, true);   // entfaellt mit Oese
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

// --- Oese 2260201 (ohne Zapfen), in den Koordinaten des Stellhebels ---
oe_hoehe  = 22;     // quer zum Hebel (X)
oe_dicke  = 15;     // laengs des Hebels (Y)
oe_l_kopf = 33.5;   // Hoehe ueber der Blattvorderseite (Z)
oe_d_loch = 11;     // Bohrung fuer die Spannschraube, laengs des Hebels
oe_a_loch = 23.5;   // Bohrungsmitte ueber der Blattvorderseite
oe_kl_lang = 8;     // schraeger Ausschnitt: 8 hoch ab der Blattvorderseite,
oe_kl_tief = 6;     //   6 in der Dicke (an der linken Stirnseite von der oberen Kante aus),
oe_kl_hoch = 10;    //   10 in der Hoehe (an der oberen Kante von der linken Ecke aus)
oe_dreh    = 3.5;   // Drehung um die Zapfenachse in Grad, im Uhrzeigersinn in der Ansicht auf die Nabenseite.
                    // Aus 2261 abgegriffen: Achse der Feder 3,6 Grad; rechnerisch zur Federoese am Kuppelhebel 3,4 Grad
oe_einb    = 0.5;   // so weit reicht der Kopf ins Blatt (nur damit beide Teile sicher verschmelzen)

module oese_2260201_ohne_zapfen() {
    x0 = x_b13 - oe_hoehe / 2;  y1 = y_b13 + oe_dicke / 2;  z0 = t_blatt / 2;
    difference() {
        translate([x0, y_b13 - oe_dicke / 2, z0 - oe_einb]) cube([oe_hoehe, oe_dicke, oe_l_kopf + oe_einb]);
        translate([x_b13, y_b13, z0 + oe_a_loch]) rotate([90, 0, 0]) cylinder(d = oe_d_loch, h = oe_dicke + 2, center = true);
        // Ausschnitt an der Ecke oben links, direkt ueber dem Blatt
        translate([0, 0, z0 - oe_einb - 1]) linear_extrude(oe_kl_lang + oe_einb + 1)
            polygon([[x0 - 1, y1 + 1], [x0 - 1, y1 - oe_kl_tief - oe_kl_tief / oe_kl_hoch],
                     [x0 + oe_kl_hoch + oe_kl_hoch / oe_kl_tief, y1 + 1]]);
    }
}

module druckteil() {
    difference() {
        stellhebel_2260101();
        // Handgriff weg: alles oberhalb der Oberseite des Bunds
        if (ohne_griff) translate([-100, y_bund + h_bund, -100]) cube([200, 400, 200]);
        if (ohne_griff && stab_d > 0) translate([0, y_bund + h_bund + 1, 0]) rotate([90, 0, 0])
            cylinder(d = stab_d * massstab, h = stab_tief * massstab + 1, $fn = 48);
    }
    if (mit_oese) translate([x_b13, y_b13, 0]) rotate([0, 0, -oe_dreh]) translate([-x_b13, -y_b13, 0]) oese_2260201_ohne_zapfen();
}

rotate([0, haelfte == "hinten" ? 180 : 0, 0]) scale(1 / massstab) difference() {
    druckteil();
    // Teilung in der Mittelebene des Blatts
    if (haelfte == "vorn")   translate([-200, -100, -200]) cube([400, 900, 200]);
    if (haelfte == "hinten") translate([-200, -100, 0]) cube([400, 900, 200]);
}
