// Weichenhebel - Tarcza linkowa (Seilscheibe) 2260071, Zeichnung 226221
// Gussteil Zl 14, Aussen-D333, Gesamtbreite 70, Nabe 53 lang mit Bohrung D56 G7
// Massstab 1:1, Masse in mm, Drehachse = Z
// Z = 0: freies Ende der Trommel (= Stirnseite der Nabe); die Seilrille liegt bei z = 29..58.
// X/Y wie in der Hauptansicht der Zeichnung, Blick von +Z (Seite der Seilrille).
//
// Der Grundkoerper folgt dem Schnitt A-A (untere Haelfte = regelmaessiger Querschnitt).
// In den Kommentaren ist "zd" die Lage wie im Schnitt A-A gemessen: zd = 0 an der linken
// Stirnflaeche des Seilkranzes, zd = 58 am freien Ende der Trommel; z = 58 - zd.
//
// NOCH VEREINFACHT / OFFEN: Firmenschildflaeche (bewusst weggelassen); die Langloecher
// fuer das Seil haben einen ebenen statt eines ausgerundeten Bodens.

b_ges     = 58;         // Breite des Grundkoerpers (Kranz 29 + Trommel 29)
function zm(zd) = b_ges - zd;

// --- Seilkranz ---
d_aussen  = 333;        // Bordscheiben der Seilrille
d_rille   = 318;        // Rillengrund
b_bord    = 7;
b_rille   = 15;         // an der Aussenkante; am Grund 14 (0,5 Schraege je Seite)
b_rille_g = 14;
b_kranz   = 2 * b_bord + b_rille;       // 29
d_kranz_i = 302;        // Innen-D des Kranzes auf der Rillenseite
zd_kranz_i = 14;        // bis hier (von der Stirnflaeche) laeuft der Innen-D 302 gerade, dann beginnt die Rundung R5
zd_ecke   = 17.5;      // gedachte Ecke zwischen Innen-D 302 und schraeger Wand (so dass die Rundung bei 14 beginnt)
r_schraeg = 5;          // Rundungen an der schraegen Wand
// --- Steg ---
zd_steg   = 26;         // linke Stegflaeche
t_steg    = 7;
r_steg_a  = 127;        // dort trifft die schraege Wand die linke Stegflaeche
// --- Trommel ---
d_tromm   = 287;        // Trommel, die ersten 20 hinter dem Kranz
d_tromm_e = 290;        // die letzten 9 am freien Ende
l_tromm_e = 9;
t_tromm   = 20;         // radiale Dicke des Trommelrings am freien Ende (R145 bis R125): Wand 3 + Nut 14 + Wand 3
r_kehle   = 3;          // Kehle zwischen Kranz und Trommel, Kehle innen am Steg
// Nut in der Stirnflaeche der Trommel: 14 breit (R128 .. R142), 11 tief; beide Waende an der
// Stirnflaeche gleich dick (3), wie die gestrichelten Kreise der Hauptansicht (Form der Nut abgegriffen)
nut = [[58.2, 128], [53, 129.5], [49.5, 131.5], [47.4, 134], [47, 135.5], [47.5, 137],
       [50, 138.8], [54, 140.6], [58.2, 142]];        // [zd, r]
// --- Nabe ---
d_nabe    = 82;
l_nabe    = 53;
d_bohr    = 56;         // 56 G7
d_bohr_e  = 60;         // Eindrehung D60, 2 tief, am freien Ende
t_bohr_e  = 2;
r_nabe    = 2;          // Kantenrundung der Nabe an beiden Enden
// --- Nase an der Nabe mit der Schmierbohrung M8x1 (Schnitt B-B), auf der Rillenseite des Stegs ---
w_nase    = 71;         // Lage in der Hauptansicht: 19 Grad neben der senkrechten Mittellinie
b_nase    = 20;         // Breite (10 beiderseits ihrer Mittellinie), Seiten parallel
r_nase_st = 53;         // Hoehe am Steg: 53 von der Achse; faellt zum Nabenende auf den Nabenradius 41 ab
d_schmier = 8;          // M8x1, als glatte Bohrung, 12 tief
l_schmier = 12;
d_schmier_k = 6.75;     // Kernbohrung D6,75 bis in die Nabenbohrung
w_schmier = 60;         // Bohrung 60 Grad zur Achse geneigt
zd_schmier = 29;        // sie trifft die Nabenbohrung 24 vom Nabenende (zd = 5 + 24)
// --- Fenster im Steg mit Rahmen und Rippen auf der Trommelseite ---
fen_w     = [47, 198, 308];     // Winkel (aus der Hauptansicht abgegriffen; A-A laeuft durch das Fenster bei 308)
fen_r     = 110.3;      // Mitte des Fensters (im Schnitt A-A: 104 .. 116,6)
fen_l     = 53;  fen_b = 12.6;
rahmen    = 8;          // Rahmen um das Fenster, 8 breit
h_rahmen  = 11;         // 11 hoch ueber der rechten Stegflaeche (zd = 33 .. 44)
b_rippe   = 10;         // Rippe von der Nabe zum Rahmen, 10 breit
zd_rippe_n = 56;        // Hoehe der Rippe an der Nabe (abgegriffen), faellt bis zum Rahmen auf dessen Hoehe
// --- Augen M10 auf der Rillenseite des Stegs ---
y_m10     = 82;  d_m10_auge = 30;  d_m10_kopf = 20;  h_m10_auge = 8;  h_m10_kegel = 5;  d_m10 = 10;
// --- Ansatz mit der runden Rast oben (Klinkensegment), ueber der Trommel direkt hinter dem Kranz ---
// Zwei Hoecker, dazwischen die runde Rast R17,5 fuer die Gleitrolle D35 (2260031).
r_rast_m  = 183;        // die Mitte der Rast liegt auf R183
r_rast    = 17.5;       // Rast R17,5 (Grund bei R165,5, also knapp unter dem Kranz-Aussen-D)
w_rast    = 96;         // Winkel der Rastachse (aus der Hauptansicht abgegriffen)
a_rast    = 19.5;       // die inneren Ecken der beiden Hoecker liegen je 19,5 seitlich der Rastachse
r_hoecker = 176;        // Oberkante der Hoecker (abgegriffen: 175,7)
r_ecke    = 4;          // Eckenrundungen R4
w_fl_r    = 86.2;       // rechter Hoecker: aeussere Ecke (Winkel) ...
n_fl_r    = 37.2;       // ... und Neigung der rechten Flanke gegen die Senkrechte (abgegriffen)
w_fl_l    = 104.3;      // linker Hoecker: aeussere Ecke (obere Flaeche etwa 6 lang) ...
n_fl_l    = 23.0;       // ... und Neigung der linken Flanke (abgegriffen)
b_segm    = 15;         // Breite 15 (Ansicht von rechts)
s_segm    = 1;          // Spalt 1 zwischen dem Rastansatz und der hinteren Bordscheibe (Schnitt C-C: 11 - 15 - 1)
r_segm_sp = 164.2;      // der Spalt ist nur oberhalb dieses Radius offen; darunter sind Ansatz und Bordscheibe
                        // verbunden (C-C durchgehend schraffiert; abgegriffen). Fuer einen ganz offenen Spalt: 0
zd_segm   = b_kranz + s_segm;

// --- Bogenfoermige Leiste auf der Seilrillenseite (links in der Hauptansicht), ergibt die Gesamtbreite 70 ---
r_leiste_i = 140;       // Innenradius
b_leiste   = 18;        // radiale Breite (bis R158)
y_leiste   = 100;       // Enden 100 ueber und unter der Mittellinie (aeussere Ecke)
y_leiste_i = 84;        // innere Ecke der schraegen Endflaeche (abgegriffen)
h_leiste_e = 12;        // Hoehe an beiden Enden
h_leiste_m = 5;         // Hoehe im mittleren Teil (12 - 7)
y_absatz   = 70;        // Oberkante der Schraege zwischen Ende und Mitte: 70 ueber/unter der Mittellinie (am Aussenradius)
b_absatz   = 3;         // die Schraege ist im Grundriss 3 breit

// --- Bananenfoermiges Teil unter der Leiste, mit einem Haken an jedem Ende ---
// Im Grundriss wie die Leiste (R140 .. R158); an den Enden laeuft die Aussenkante mit R37 und die
// Innenkante mit R22 nach innen, die Spitze ist mit R3 gerundet. Lage der Haken aus der
// Hauptansicht abgegriffen (Winkel der Bogenmitten, von +X gezaehlt).
r_haken_a  = 37;        // Aussenradius des Hakens; beruehrt den Rillengrund R159 von innen, damit das Seil
                        // am Ende des Langlochs buendig aus der Rille auf den Haken laeuft (am Original gemessen)
r_haken_i  = 22;        // Innenradius des Hakens (beruehrt R140 von innen)
w_haken_o  = [144.0, 148.3];    // oberer Haken: Winkel der Mitten von R22 und R37
w_haken_u  = [136.2, 140.0];    // unterer Haken (gespiegelt gezaehlt): das Teil ist unten laenger
w_spitze   = 12;        // Lage der Spitze: 12 Grad vor der engsten Stelle zwischen R37 und R22 (abgegriffen)
zd_banane  = 5;         // Oberkante 5 unter der Stirnflaeche des Kranzes (an den Haken); reicht 21 tief bis zum Steg

// --- Ausschnitt im Trommelring (mit der Stirnnut) an der Schnittlinie A-A ---
w_aa      = 128.4;      // Winkel der Schnittlinie A-A (obere Haelfte) in der Hauptansicht
a_schnitt = 19;         // der obere Teil des Rings ist beiderseits bis 19 neben der Linie A-A weggeschnitten
r_lippe   = 3.5;        // er laeuft beiderseits in eine duenne Lippe aus, Ende mit R3,5 (Lippe 7 dick: R125 .. R132)
h_lippe   = 10;         // Hoehe der Lippe und Tiefe des Ausschnitts vom freien Ende her (Schnitt A-A, "10");
                        // der Grundring darunter laeuft durch
r_lippe_k = 8;          // kleine Nut R8 an der Wurzel der Lippe ...
t_lippe_nut = 1.5;      // ... 1,5 tief in der Aussenflaeche der Lippe
a_nut     = 62;         // die Nut endet rund, 62 neben der Linie A-A
// Der volle Ring endet beiderseits an einer schraegen Linie (gestrichelt in der Hauptansicht).
// Beide Linien sind aus der Zeichnung abgegriffen: je zwei Punkte [x, y] in der Hauptansicht.
ringende_r = [[-34.0, 139.4], [-39.1, 130.3]];      // rechts von A-A (zum Ansatz mit der Rast hin)
ringende_l = [[-126.8, 66.8], [-115.5, 68.9]];      // links von A-A

function einh(v) = v / norm(v);
// Punkte einer Eckenrundung: Ecke b zwischen a und c, Radius r
function rund(a, b, c, r, n = 8) =
    let (u = einh(a - b), v = einh(c - b), w = acos(u * v), d = r / tan(w / 2),
         t1 = b + d * u, t2 = b + d * v, m = b + einh(u + v) * (r / sin(w / 2)),
         a1 = atan2(t1[1] - m[1], t1[0] - m[0]), a2r = atan2(t2[1] - m[1], t2[0] - m[0]),
         da = (a2r - a1 > 180) ? a2r - a1 - 360 : ((a2r - a1 < -180) ? a2r - a1 + 360 : a2r - a1))
    [for (i = [0 : n]) m + r * [cos(a1 + da * i / n), sin(a1 + da * i / n)]];
// Punkt [r, z] aus [zd, r]
function p(zd, r) = [r, zm(zd)];

ra  = d_aussen / 2;   rg = d_rille / 2;   ri = d_kranz_i / 2;
rt  = d_tromm / 2;    rte = d_tromm_e / 2;   rti = d_tromm_e / 2 - t_tromm;
rn  = d_nabe / 2;     rb = d_bohr / 2;
zd_sr = zd_steg + t_steg;      // rechte Stegflaeche, 33

module querschnitt() {
    difference() {
        union() {
            // Steg, schraege Wand, Kranz mit Seilrille und Trommelring in einem Zug
            polygon(concat(
                [p(zd_steg, rn - 1)],
                rund(p(zd_steg, rn - 1), p(zd_steg, r_steg_a), p(zd_ecke, ri), r_schraeg),
                rund(p(zd_steg, r_steg_a), p(zd_ecke, ri), p(0, ri), r_schraeg),
                [p(0, ri), p(0, ra), p(b_bord, ra),
                 p(b_bord + (b_rille - b_rille_g) / 2, rg), p(b_bord + b_rille - (b_rille - b_rille_g) / 2, rg),
                 p(b_bord + b_rille, ra), p(b_kranz, ra)],
                rund(p(b_kranz, ra), p(b_kranz, rt), p(b_ges - l_tromm_e, rt), r_kehle),
                [p(b_ges - l_tromm_e, rt), p(b_ges - l_tromm_e, rte), p(b_ges, rte), p(b_ges, rti)],
                rund(p(b_ges, rti), p(zd_sr, rti), p(zd_sr, rn - 1), r_kehle),
                [p(zd_sr, rn - 1)]
            ));
            // Nabe: Kanten an beiden Enden gleich gerundet
            polygon(concat(
                [p(b_ges - l_nabe, rb)],
                rund(p(b_ges - l_nabe, rb), p(b_ges - l_nabe, rn), p(b_ges, rn), r_nabe),
                rund(p(b_ges - l_nabe, rn), p(b_ges, rn), p(b_ges, d_bohr_e / 2), r_nabe),
                [p(b_ges, d_bohr_e / 2), p(b_ges - t_bohr_e, d_bohr_e / 2), p(b_ges - t_bohr_e, rb)]
            ));
        }
        // Nut in der Stirnflaeche der Trommel
        polygon([for (q = nut) p(q[0], q[1])]);
    }
}

module rotationskoerper() {
    rotate_extrude($fn = 240) querschnitt();
}

// Fenster (Rechteck quer zum Radius) und sein Rahmen
module fenster_2d(zugabe = 0, r_ecke = 0.01) {
    translate([fen_r, 0]) offset(r = r_ecke) offset(delta = zugabe - r_ecke)
        square([fen_b, fen_l], center = true);
}

module rahmen_und_rippe() {
    z0 = zm(zd_sr + h_rahmen);          // Oberkante des Rahmens
    // Rahmen
    translate([0, 0, z0]) linear_extrude(h_rahmen + 0.01) fenster_2d(rahmen, 4);
    // der Rahmen laeuft aussen in den Trommelring ein
    translate([0, 0, z0]) linear_extrude(h_rahmen + 0.01)
        translate([fen_r, -(fen_l / 2 + rahmen - 4)]) square([rti + 1 - fen_r, fen_l + 2 * rahmen - 8]);
    // Rippe von der Nabe zum Rahmen, Oberkante faellt von der Nabe zum Rahmen
    r0 = rn - 1;  r1 = fen_r - fen_b / 2 - rahmen + 1;
    hull() {
        translate([r0, -b_rippe / 2, zm(zd_rippe_n)]) cube([0.01, b_rippe, zd_rippe_n - zd_sr + 0.01]);
        translate([r1, -b_rippe / 2, z0]) cube([0.01, b_rippe, h_rahmen + 0.01]);
    }
}

// Umriss der Leiste: Ringstueck R140..R158 mit schraegen Endflaechen
module leiste_2d() {
    ra_l = r_leiste_i + b_leiste;
    wa = asin(y_leiste / ra_l);   wi = asin(y_leiste_i / r_leiste_i);
    n = 80;     // beide Boegen genau von Endwinkel zu Endwinkel, damit die Enden oben und unten gleich sind
    polygon(concat([for (i = [0 : n]) let (w = 180 - wa + 2 * wa * i / n) ra_l * [cos(w), sin(w)]],
                   [for (i = [0 : n]) let (w = 180 + wi - 2 * wi * i / n) r_leiste_i * [cos(w), sin(w)]]));
}
// Streifen entlang der radialen Linie unter dem Winkel w (von der -X-Achse nach oben gezaehlt),
// um "versatz" zur Mitte hin parallel verschoben
module leiste_schnitt_2d(w, versatz) {
    intersection() {
        leiste_2d();
        rotate([0, 0, 180 - w]) translate([0, versatz - 0.005]) square([400, 0.01]);
    }
}
module leiste() {
    ra_l = r_leiste_i + b_leiste;
    w_abs = asin(y_absatz / ra_l);            // Lage der Oberkante der Schraege
    z0 = b_ges - 0.01;
    // durchgehender niedriger Teil
    translate([0, 0, z0]) linear_extrude(h_leiste_m + 0.01) leiste_2d();
    for (s = [0, 1]) mirror([0, s, 0]) {
        // hohes Ende
        translate([0, 0, z0]) linear_extrude(h_leiste_e + 0.01) intersection() {
            leiste_2d();
            rotate([0, 0, 180 - w_abs]) translate([0, -200]) square([400, 200]);
        }
        // Schraege vom hohen Ende zum niedrigen Teil
        hull() {
            translate([0, 0, z0]) linear_extrude(h_leiste_e + 0.01) leiste_schnitt_2d(w_abs, 0);
            translate([0, 0, z0]) linear_extrude(h_leiste_m + 0.01) leiste_schnitt_2d(w_abs, b_absatz);
        }
    }
}

// Haken am oberen Ende (der untere ist die Spiegelung mit eigenen Winkeln)
module haken_2d(w) {
    c22 = (r_leiste_i - r_haken_i) * [cos(w[0]), sin(w[0])];
    c37 = (rg - r_haken_a) * [cos(w[1]), sin(w[1])];       // beruehrt den Rillengrund R159 von innen
    e   = einh(c22 - c37);                              // Richtung zur engsten Stelle der Sichel
    we  = atan2(e[1], e[0]) + w_spitze;                 // der Haken endet w_spitze davor
    // Rundung der Spitze fuellt genau die Luecke zwischen den beiden Boegen (ergibt etwa 3)
    r_sp = (r_haken_a - r_haken_i - norm(c22 - c37) * cos(w_spitze)) / 2;
    sp  = c37 + (r_haken_a - r_sp) * [cos(we), sin(we)];
    difference() {
        union() {
            intersection() {
                translate(c37) circle(r = r_haken_a, $fn = 180);
                // nur der Teil der Sichel, der an das Bogenstueck anschliesst
                translate(c37) rotate([0, 0, we]) translate([-100, 0]) square([200, 100]);
            }
            translate(sp) circle(r = r_sp, $fn = 32);
        }
        translate(c22) circle(r = r_haken_i, $fn = 120);
        // innerhalb von R140 nichts vor dem Beruehrpunkt des Innenbogens
        intersection() {
            circle(r = r_leiste_i, $fn = 240);
            polygon([[0, 0], 300 * [cos(w[0]), sin(w[0])], 300 * [cos(w[0] + 40), sin(w[0] + 40)],
                     300 * [cos(w[0] + 80), sin(w[0] + 80)]]);
        }
    }
}
module banane_2d() {
    ra_l = r_leiste_i + b_leiste;
    w0 = w_haken_o[1];  w1 = 360 - w_haken_u[1];  n = 80;
    polygon(concat([for (i = [0 : n]) let (w = w0 + (w1 - w0) * i / n) ra_l * [cos(w), sin(w)]],
                   [for (i = [0 : n]) let (w = w1 - (w1 - w0) * i / n) r_leiste_i * [cos(w), sin(w)]]));
    haken_2d(w_haken_o);
    mirror([0, 1, 0]) haken_2d(w_haken_u);
}
module banane() {
    translate([0, 0, zm(zd_steg) - 0.01]) linear_extrude(zd_steg - zd_banane + 0.01) banane_2d();
    // unter der Leiste (und nur dort) reicht das Teil bis an die Leiste heran
    translate([0, 0, zm(zd_banane) - 0.01]) linear_extrude(zd_banane + 0.02) leiste_2d();
}

function pol(r, w) = r * [cos(w), sin(w)];
function wdiff(a) = (a > 180) ? a - 360 : ((a < -180) ? a + 360 : a);
// Beruehrpunkt der Tangente von k an den Kreis (m, r); gewaehlt wird der naeher an der Scheibenmitte
function tang(k, m, r) = let (v = k - m, d = norm(v), f = atan2(v[1], v[0]), a = acos(r / d),
    p1 = m + r * [cos(f + a), sin(f + a)], p2 = m + r * [cos(f - a), sin(f - a)])
    (norm(p1) < norm(p2)) ? p1 : p2;

// Punkt, an dem die Gerade k + t*d (t > 0) den Kreis mit Radius r um die Achse zuerst erreicht
function fuss(k, d, r) = let (b = k * d, c = k * k - r * r) k + (-b - sqrt(b * b - c)) * d;

module klinke_2d() {
    cm  = pol(r_rast_m, w_rast);                         // Mitte der Rast
    dw  = asin(a_rast / r_hoecker);                      // Winkel der inneren Ecken gegen die Rastachse
    kri = pol(r_hoecker, w_rast - dw);   kli = pol(r_hoecker, w_rast + dw);   // innere Ecken
    kra = pol(r_hoecker, w_fl_r);        kla = pol(r_hoecker, w_fl_l);        // aeussere Ecken
    // Fuesse der beiden Flanken: bis 5 unter die Trommeloberflaeche verlaengert, damit beide sicher einbinden
    fr  = fuss(kra, [sin(n_fl_r), -cos(n_fl_r)], rt - 5);
    fl  = fuss(kla, [-sin(n_fl_l), -cos(n_fl_l)], rt - 5);
    tr  = tang(kri, cm, r_rast);         tl = tang(kli, cm, r_rast);
    a1  = atan2(tr[1] - cm[1], tr[0] - cm[0]);
    da  = wdiff(atan2(tl[1] - cm[1], tl[0] - cm[0]) - a1);
    polygon(concat(
        [fr],
        rund(fr, kra, kri, r_ecke),
        rund(kra, kri, tr, r_ecke),
        [for (i = [0 : 40]) cm + r_rast * [cos(a1 + da * i / 40), sin(a1 + da * i / 40)]],
        rund(tl, kli, kla, r_ecke),
        rund(kli, kla, fl, r_ecke),
        [fl]
    ));
}

module klinkensegment() {
    translate([0, 0, zm(zd_segm + b_segm)]) linear_extrude(b_segm) klinke_2d();
    // Verbindung zur Bordscheibe unterhalb des Spaltgrunds
    if (r_segm_sp > 0) translate([0, 0, zm(zd_segm) - 0.01]) linear_extrude(s_segm + 0.02)
        intersection() { klinke_2d(); circle(r = r_segm_sp, $fn = 360); }
}

// ---- Ausschnitt im Trommelring ----
module ring_2d(r0, r1) { difference() { circle(r = r1, $fn = 240); circle(r = r0, $fn = 240); } }
// Streifen parallel zur Linie A-A, x0 .. x1 seitlich davon (positiv = zur Rast hin), nur obere Haelfte
module aa_streifen(x0, x1) { rotate([0, 0, w_aa - 90]) translate([x0, 0]) square([x1 - x0, 300]); }
// Halbebene auf der Seite der Linie A-A, begrenzt durch eine der beiden schraegen Endlinien
function aa_ref() = pol(135, w_aa);
module aa_halb(l) {
    d  = einh(l[1] - l[0]);
    n0 = [d[1], -d[0]];
    nr = ((aa_ref() - l[0]) * n0 > 0) ? n0 : -n0;       // zeigt zur Linie A-A
    polygon([l[0] - 300 * d, l[0] + 300 * d, l[0] + 300 * d + 400 * nr, l[0] - 300 * d + 400 * nr]);
}
module aa_bereich_2d() {
    intersection() { aa_halb(ringende_r); aa_halb(ringende_l); aa_streifen(-150, 150); }
}
// was vom Ring weggeschnitten wird: nur der obere Teil mit der Nut (h_lippe tief);
// der Grundring darunter laeuft durch
module ringschnitt() {
    translate([0, 0, -1]) linear_extrude(h_lippe + 1)
        intersection() { ring_2d(rti - 0.5, rte + 1.5); aa_bereich_2d(); }
}
// die beiden Lippen mit gerundetem Ende; an ihrer Wurzel eine kleine Nut R8, 1,5 tief in die
// Aussenflaeche der Lippe, die zugleich an die schraege Endlinie des vollen Rings anschliesst
module lippen_nut_2d(l) {
    rl = rti + 2 * r_lippe;
    d0 = einh(l[1] - l[0]);
    d  = (norm(l[0] + d0) < norm(l[0])) ? d0 : -d0;             // entlang der Endlinie nach innen
    n0 = [d[1], -d[0]];
    nr = ((aa_ref() - l[0]) * n0 > 0) ? n0 : -n0;
    q  = l[0] - 30 * d + r_lippe_k * nr;                        // Parallele zur Endlinie im Abstand R8 (weit aussen begonnen)
    r0 = rl - t_lippe_nut + r_lippe_k;                          // Mitte der Nut liegt auf diesem Radius
    b  = 2 * (q * d);   c = q * q - r0 * r0;
    s  = (-b - sqrt(b * b - 4 * c)) / 2;
    translate(q + s * d) circle(r = r_lippe_k, $fn = 96);
}
module lippen() {
    rl = rti + 2 * r_lippe;                                     // Aussenradius der Lippe
    xm = a_schnitt + r_lippe;                                   // Mitte der Endrundung
    ym = sqrt(pow(rti + r_lippe, 2) - xm * xm);
    linear_extrude(h_lippe) difference() {
        intersection() {
            offset(delta = 0.05) aa_bereich_2d();     // minimal in den vollen Ring hinein, damit beides verschmilzt
            union() {
                intersection() {
                    ring_2d(rti, rl);
                    union() { aa_streifen(xm, 150); aa_streifen(-150, -xm); }
                }
                for (s = [-1, 1]) rotate([0, 0, w_aa - 90]) translate([s * xm, ym]) circle(r = r_lippe, $fn = 48);
            }
        }
        lippen_nut_2d(ringende_r);
        lippen_nut_2d(ringende_l);
    }
}
// die Nut ist zwischen ihren runden Enden (62 beiderseits von A-A) nicht vorhanden.
// Die Endrundung liegt mit ihrer Mitte auf der Mittellinie der Nut und schliesst an beide
// Nutwaende ohne Knick an (Halbkreis ueber die Nutbreite, Durchmesser in radialer Richtung).
module nutfuellung() {
    r0 = nut[0][1];   r1 = nut[len(nut) - 1][1];
    b_nut = r1 - r0;                                            // 14
    rm = (r0 + r1) / 2;                                         // Mittellinie der Nut
    we = asin(a_nut / rm) + (b_nut / 2) / rm * 180 / PI;        // Winkel der Mitte der Endrundung gegen A-A
    linear_extrude(b_ges - nut[4][0] + 1) difference() {
        intersection() {
            ring_2d(r0 - 0.5, r1 + 0.5);
            polygon(concat([[0, 0]], [for (i = [0 : 20]) 300 * [cos(w_aa - we + 2 * we * i / 20), sin(w_aa - we + 2 * we * i / 20)]]));
        }
        for (s = [-1, 1]) translate(pol(rm, w_aa + s * we)) circle(d = b_nut, $fn = 64);
    }
}

// Nase an der Nabe: Keil vom Nabenende (R41) bis zum Steg (R53), 20 breit
module nase() {
    zd0 = b_ges - l_nabe;                       // Nabenende auf der Rillenseite, zd = 5
    rotate([0, 0, w_nase]) rotate([90, 0, 0]) linear_extrude(b_nase, center = true)
        polygon([[rn - 6, zm(zd0)], [rn, zm(zd0)], [r_nase_st, zm(zd_steg)], [r_nase_st, zm(zd_steg + 0.5)],
                 [rn - 6, zm(zd_steg + 0.5)]]);      // reicht unter die gerundete Nabenkante
}
// Schmierbohrung: von der Nase schraeg in die Nabenbohrung
module schmierbohrung() {
    // Abstand entlang der Bohrungsachse von der Nabenbohrung bis zur schraegen Flaeche der Nase
    zd0 = b_ges - l_nabe;
    st  = (r_nase_st - rn) / (zd_steg - zd0);                   // Steigung der Nasenflaeche
    lf  = (rn + (zd_schmier - zd0) * st - rb) / (sin(w_schmier) + cos(w_schmier) * st);
    rotate([0, 0, w_nase]) translate([rb, 0, zm(zd_schmier)]) rotate([0, w_schmier, 0]) {
        translate([0, 0, -8]) cylinder(d = d_schmier_k, h = 50, $fn = 48);
        translate([0, 0, lf - l_schmier]) cylinder(d = d_schmier, h = 30, $fn = 48);
    }
}

// --- Ausschnitt in der vorderen Bordscheibe an der Linie A-A ---
a_bord    = 23;         // reicht beiderseits 23 neben die Linie A-A, Kanten parallel zu A-A
t_bord    = 3;          // 3 tief in die Stirnflaeche (von den 7 der Bordscheibe bleiben 4)
d_bordb   = 2;          // drei kleine Bohrungen (D abgegriffen, nicht bemasst)
a_bordb   = 14;         // Abstand der Bohrungen (Sehne), die mittlere auf der Linie A-A
r_bordb   = 155.5;      // Teilkreis der Bohrungen (abgegriffen, etwa Mitte zwischen D302 und D318)
zd_bordb  = 14;         // Bohrungen bis hier (im Schnitt A-A enden sie in der Tasche der Seilbefestigung)
module bordausschnitt() {
    translate([0, 0, zm(t_bord)]) linear_extrude(t_bord + 1) intersection() {
        aa_streifen(-a_bord, a_bord);
        ring_2d(d_kranz_i / 2 - 1, d_aussen / 2 + 1);
    }
    wb = 2 * asin(a_bordb / 2 / r_bordb);
    for (i = [-1, 0, 1]) translate(concat(pol(r_bordb, w_aa + i * wb), [zm(zd_bordb)]))
        cylinder(d = d_bordb, h = zd_bordb, $fn = 24);
}

// --- Zwei Langloecher im Rillengrund (Seitenansicht), durch die das Seil zu den Haken laeuft ---
// Der Boden jedes Langlochs ist die Aussenrundung R37 des Hakens; sie geht beruehrend in den
// Rillengrund ueber, so dass das Seil ohne Kante auf den Haken auflaeuft. Laenge vom runden Ende
// bis zu dieser Stelle etwa 65 (am Original gemessen: 65).
b_langl    = 8;         // Breite 8
zd_langl_o = 13.5;      // oberes Langloch: an der hinteren Bordscheibe (zd 13,5 .. 21,5)
zd_langl_u = 7.5;       // unteres Langloch: an der vorderen Bordscheibe (zd 7,5 .. 15,5)
w_langl_o  = 124.8;     // rundes Ende des oberen Langlochs (Winkel, aus der Seitenansicht abgegriffen)
w_langl_u  = 117.1;     // rundes Ende des unteren Langlochs (gespiegelt gezaehlt, abgegriffen)
r_langl_i  = 125;       // so weit nach innen wird freigeschnitten (auch die schraege Wand, wie im Schnitt A-A)
module langloch_2d(w_haken, w_ende) {
    rg1  = rg + 0.3;                                    // knapp ueber dem Rillengrund
    c37  = pol(rg - r_haken_a, w_haken[1]);
    w0   = w_ende + asin(b_langl / 2 / rg);             // Mitte der Endrundung
    w1   = w_haken[1];                                  // hier beruehrt R37 den Rillengrund: Ende des Langlochs
    n    = 24;
    difference() {
        polygon(concat([for (i = [0 : n]) pol(rg1, w0 + (w1 - w0) * i / n)],
                       [for (i = [0 : n]) pol(r_langl_i, w1 - (w1 - w0) * i / n)]));
        translate(c37) circle(r = r_haken_a, $fn = 180);
    }
}
module langloch(w_haken, w_ende, zd0) {
    translate([0, 0, zm(zd0 + b_langl)]) linear_extrude(b_langl) langloch_2d(w_haken, w_ende);
    // rundes Ende (Halbkreis in der Abwicklung)
    w0 = w_ende + asin(b_langl / 2 / rg);
    rotate([0, 0, w0]) translate([r_langl_i, 0, zm(zd0 + b_langl / 2)]) rotate([0, 90, 0])
        cylinder(d = b_langl, h = rg + 0.3 - r_langl_i, $fn = 48);
}
module langloecher() {
    langloch(w_haken_o, w_langl_o, zd_langl_o);
    mirror([0, 1, 0]) langloch(w_haken_u, w_langl_u, zd_langl_u);
}

// --- Schmiernut in der Nabenbohrung (Schnitt B-B) ---
// Geschlossene, schraeg umlaufende Ringnut (liegt in einer geneigten Ebene), 4 breit und 1,5 tief.
// An der Nase (Winkel w_nase) liegt sie 24 vom Nabenende, dort muendet die Schmierbohrung;
// gegenueber 29, auf den beiden Seiten etwa 14 und 36 (aus B-B abgegriffen).
b_oelnut   = 4;         // Breite (quer zur Nut)
t_oelnut   = 1.5;       // Tiefe
oel_oben   = 24;        // Abstand vom Nabenende (Rillenseite) an der Nase
oel_unten  = 29;        // ... gegenueber der Nase (abgegriffen)
oel_seite  = 11;        // Ausschlag zu den Seiten: +-11 um die Mitte (abgegriffen: 14,3 und 36,3)
module schmiernut() {
    zd_m = b_ges - l_nabe + (oel_oben + oel_unten) / 2;         // Mitte der Nut, zd
    c  = (oel_unten - oel_oben) / 2;                            // Anteil in Richtung der Nase
    kx = c / rb;   ky = -oel_seite / rb;                        // Steigungen der Nutebene (z je mm)
    al = atan(norm([kx, ky]));
    h  = b_oelnut / cos(al);                                    // axiale Breite
    // im um w_nase gedrehten System: zur Nase hin steigt z um c, zur Seite (Blickrichtung B-B) um oel_seite
    rotate([0, 0, w_nase]) multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [kx, ky, 1, zm(zd_m)], [0, 0, 0, 1]])
        cylinder(r = rb + t_oelnut, h = h, center = true, $fn = 96);
}

module seilscheibe_2260071() {
    lippen();
    difference() {
        union() {
            rotationskoerper();
            nutfuellung();
            nase();
            klinkensegment();
            leiste();
            banane();
            for (w = fen_w) rotate([0, 0, w]) rahmen_und_rippe();
            // Augen M10 auf der Rillenseite des Stegs: D30, oben kegelig auf D20
            for (s = [-1, 1]) translate([0, s * y_m10, zm(zd_steg) - 0.01]) {
                cylinder(d = d_m10_auge, h = h_m10_auge - h_m10_kegel + 0.01, $fn = 64);
                translate([0, 0, h_m10_auge - h_m10_kegel])
                    cylinder(d1 = d_m10_auge, d2 = d_m10_kopf, h = h_m10_kegel + 0.01, $fn = 64);
            }
        }
        // Ausschnitt im Trommelring an der Linie A-A (der Ansatz mit der Rast bleibt dabei ganz)
        difference() { ringschnitt(); klinkensegment(); }
        schmierbohrung();
        bordausschnitt();
        langloecher();
        schmiernut();
        // Fenster durch Steg und Rahmen
        for (w = fen_w) rotate([0, 0, w]) translate([0, 0, zm(zd_sr + h_rahmen) - 1])
            linear_extrude(h_rahmen + t_steg + 2) fenster_2d();
        // Gewindeloecher M10 (als glatte Bohrung)
        for (s = [-1, 1]) translate([0, s * y_m10, zm(zd_sr) - 1]) cylinder(d = d_m10, h = 30, $fn = 32);
    }
}

seilscheibe_2260071();
