// Weichenhebel - Koziolek dzwigni (Hebelbock) 2260161, Zeichnung 226241
// DRUCKVERSION im Massstab 1:2,5, in drei Teile zerlegt:
//   Grundplatte, linke (kurze) Wange, rechte (hohe) Wange
// Abgeleitet von Weichenhebel_Bock_2260161.scad (Massstab 1:1). Die Geometrie des Bocks ist
// unveraendert; neu sind nur der Abschnitt "Druckversion" direkt hier unten und die Module
// am Ende der Datei.
//
// Trennung: an der Oberseite der Grundplatte (h = 20 im Original, 8 mm im Druck).
// Jede Wange hat unten zwei rechteckige Zapfen, die Grundplatte die passenden Taschen.
// Die Taschen sind ringsum um "spiel" groesser als die Zapfen (zum Verkleben).
//
// Auswahl des Teils ueber die Variable "teil":
//   "grundplatte", "wange_links", "wange_rechts"  -> Einzelteile (in Einbaulage)
//   "zusammen"                                   -> alle drei Teile zusammengesetzt (Kontrolle)
//   "explosion"                                  -> Wangen angehoben (Ansicht)
//
// Alle Masse in diesem Abschnitt sind DRUCKMASSE in mm (also bereits im Massstab 1:2,5).
teil       = "zusammen";
massstab   = 2.5;       // 1 : 2,5
spiel      = 0.10;      // Luft zwischen Zapfen und Tasche, je Seite
spiel_tief = 0.40;      // Tasche um so viel tiefer als der Zapfen lang ist (Platz fuer Kleber)
zapfen_l   = 12;        // Laenge des Zapfens (laengs der Wange)
zapfen_d   = 3.2;       // Dicke des Zapfens (quer zur Wange; Wangen sind 6,0 und 5,6 dick)
zapfen_t   = 5;         // Tiefe: so weit ragt der Zapfen in die 8 dicke Grundplatte
zapfen_fase = 0.4;      // Fase an der Zapfenspitze (erleichtert das Einsetzen)
zapfen_s   = [-22, 22]; // Lage der Zapfenmitten laengs der Wange (Koordinate s der Seitenansicht)
explosion_h = 12;       // Anhebung der Wangen in der Ansicht "explosion"

// ---------------------------------------------------------------------------------------------
// Ab hier das unveraenderte Modell im Massstab 1:1 (Masse in mm des Originals)
// ---------------------------------------------------------------------------------------------
//
// Lage des Modells: linke Zeichnungsansicht = Ansicht von vorn,
// rechte Zeichnungsansicht = Ansicht von links.
//   X = Breite in der Vorderansicht (0..120), kurze Wange links, hohe Wange rechts
//   Y = Tiefe (Hauptachse bei Y = 0, Grundplatte von Y = -96 bis +94)
//   Z = Hoehe (0 = Aufstandsflaeche)
//
// Intern wird in den Koordinaten der Seitenansicht gebaut (s nach rechts, h nach oben,
// w = Breite der Vorderansicht) und am Ende umgerechnet: X = w, Y = -s, Z = h.
//
// VEREINFACHT: Tasche im Horn, Oelnuten und Tasche 8,5 tief aussen an der Hauptachse
// fehlen. Die beiden Nasen sind einheitlich 12 hoch modelliert (ohne Hinterschnitt).
$fn = 120;

// --- Grundplatte ---
gp_s0 = -94;  gp_s1 = 96;  gp_t = 120;  gp_h = 20;
gp_frei   = 3;                                  // Freimachung unten, 3 tief
gp_kanal  = [[-82, -41], [-29, 28], [40, 84]];  // Fuesse 12 / 12 / 12 / 12 dazwischen
r_frei    = 3;                                  // Ausrundung der Freimachungen
r_fuss    = 1.5;                                // Rundung der Fusskanten
gp_loch_s = [-55, 55];  gp_loch_w = 65;  gp_loch_d = 23;    // fuer M20
schl_w    = [37, 59];                           // schraeger Durchbruch, 22 breit
schl_unten = [-32.5, 20];  schl_oben = [-21, 31];
// --- Hauptachse ---
h_achse   = 420;        // 225 + 195
d_achse   = 28;         // UNSICHER: aus der Zeichnung nicht sicher lesbar (25...28)
// --- unteres Auge (Achse 2260171) ---
s_auge = -45;  h_auge = 225;  d_auge_b = 25;    // 25 F8
r_auge = 30;                                    // Woelbung des linken Fluegels um das Auge
r_auge_ueb = 30;                                // Uebergangsradius Woelbung/Gerade (aus der Zeichnung abgegriffen)
d_ring_i = 35;  d_ring_a = 45;                  // bearbeitete Ringflaechen
// --- Nasen innen am rechten Fluegel ---
t_nase  = 12;                   // 12 ueber der normalen Innenflaeche
na_r = 5;  na_R = 25;           // Spitzen- und Eckenradius, Bogenradius
na_w_flaeche = -31.5;           // gerade Flaeche 31,5 neben dem Mittelstrahl (bzw. 41,5 von der Sehne)
no_u_flaeche = 64;              // obere Nase: Flaeche beginnt 9 ueber der Schlitzstufe (55 + 9)
nu_l_flaeche = 12;              // untere Nase: gerade Flaeche 12 lang, gemessen vom Bogen R25 her
nu_r_absatz  = 1;               // untere Nase: kleiner Radius am Absatz (abgegriffen)
no_t = [-sqrt(65 * 65 - 15 * 15), 15];          // obere Nase: Unterkante 10 ueber der Achse, T also bei 15, auf R65
no_e = no_t + [-(na_R - na_r), 0];              // Ecke links daneben: Unterkante waagerecht (aus der Zeichnung)
nu_s_t = -0.35;                                 // untere Nase: Mitte des Spitzenbogens R5, 0,35 links der Mittellinie (an der Zeichnung abgegriffen)
nu_t = [nu_s_t, -sqrt(65 * 65 - nu_s_t * nu_s_t)];       // T auf R65
nu_e = [-6, nu_t[1] - sqrt(pow(na_R - na_r, 2) - pow(nu_t[0] + 6, 2))];   // Ecke: Mitte 6 links der Mittellinie, 20 von T
r_ausspar = 29;  a_ausspar = 32;  t_ausspar = 8; // Aussparung aussen am rechten Fluegel
// --- Putzen D40 ---
s_putz = 23;  h_putz = 150;  d_putz = 40;  t_putz = 2.5;
// --- kurze Wange (links) ---
kw_u = [4, 19];         // unten 15 dick, 4 von der Plattenkante
kw_o = [6, 19];         // oben 13 dick: Aussenseite um 2 zurueckgesetzt, Innenseite durchgehend
kw_h_ueb = [175, 256];  // Uebergang 15 -> 13 auf der Aussenseite zwischen diesen Hoehen (aus der Vorderansicht)
kw_kante  = 9;          // Wangenplatte endet 9 unter der Achse
kw_neig_l = 5.40;       // Neigung der linken Kante in Grad (aus der Zeichnung abgegriffen)
kw_neig_r = 5.74;       // Neigung der rechten Kante
r_fuss_k  = 80;         // Auslauf in die Plattenenden
r_kopf_k  = 45;         // Kopf R45, 9 dick, innen
w_kopf_k  = [17, 26];
d_bund_k  = 75;         // bearbeitete Flaeche D75, 1 vorstehend
r_nabe_k  = 25;         // Nabe D50 aussen, 11 dick
d_stift   = 6;          // Querbohrung fuer Stift 6 x 60, 6,5 von der Aussenflaeche
// Nut oben in der Nabe (Vorderansicht: U-foermig neben der Kopfschicht, Masse 7 und 4; Seitenansicht: gestrichelter Kreis)
nut_k_rand = 4;         // aussen bleibt ein Rand von 4 stehen: Nut 7 breit (Mass 7)
nut_k_r    = 21;        // Nutgrund R21, also 4 tief (Mass 4)
nut_k_h    = 7.5;       // Endflaeche der Nut 7,5 ueber der Achse (Seitenansicht 220251: 7,4 links, 7,0 rechts; Vorderansicht 7,4).
                        // Auf 226241 endet die Nut hoeher (abgegriffen 11 bis 12); beide Boecke sind hier gleich modelliert.
nut_k_w    = 36;        // runder Auslauf: bis 36 Grad ueber der Waagerechten folgt der Nutgrund dem Kreis R21,
                        // darunter laeuft er tangential gerade weiter nach aussen (Seitenansicht 220251, abgegriffen)
nut_k_b    = 7;         // Breite der Nut (Mass 7 auf 226241)
nut_k_rq   = 2.5;       // Rundung im Querschnitt: Grund und Endflaechen laufen rund in die Waende (Vorderansicht: U mit
                        // rundem Boden; abgegriffen 2,2 auf 220251 und 2,9 auf 226241)
nut_k_n    = 24;        // Anzahl der Scheiben fuer diese Rundung
nut_k_re   = 2;         // ... und geht mit R2 in die waagerechte Endflaeche ueber (abgegriffen)
// --- hohe Wange (rechts) ---
hw_u = [101, 115];      // unten 14 dick, 5 von der Plattenkante
hw_o = [101, 115];      // oben gleich (Fluegel steht senkrecht)
h_absatz1 = 175;        // darueber t_dicker dicker (19)
t_dicker  = 5;          // Zone zwischen h_absatz1 und h_absatz2: 5 dicker als normal (Vorderansicht, abgegriffen 4,9)
h_absatz2 = 266;        // darueber 7 dicker (21, wie im Schnitt A-A)
r_frei_h  = 60;         // innerhalb R60 um die Hauptachse nur normale Dicke
r_segm    = 75;         // Segment R75 -0,5
w_segm    = 38;         // Grad: Richtung der Anschlaege gegen die Senkrechte
a_sehne   = 10;         // Segment beginnt 10 neben dem Mittelstrahl
u_stufe   = 55;         // Anschlagstufen 55 von der Mitte
w_schlitz = -12;        // Wand des unteren Schlitzes: Schlitz 22 breit wie oben
r_horn    = 32;         // Hornkreis oben links
hw_horn   = [-65.4, 11.9];      // Mitte des Hornkreises relativ zur Hauptachse (abgegriffen)
hw_knick_s = -81.3;     // Lage des Knicks der linken Kante bei h = 266
hw_fuss_s  = -80.4;     // untere linke Gerade (fast senkrecht)
hw_neig_r = 9.6;        // Neigung der rechten Kante in Grad (abgegriffen)
hw_punkt_r = [56.9, 230.6];     // Punkt auf der rechten Kante
r_fuss_h  = 80;         // Auslauf in die Plattenenden
b_schraeg = 4;          // Breite der Schraege entlang der linken Kante
h_schraeg_anf = 6;      // Schraege beginnt so weit ueber dem Knick (abgegriffen)
w_schraeg_ende = 102;   // ... und endet am Hornkreis bei diesem Winkel (obere Spitze der oberen Nase)
r_ecke_h  = 5;          // Rundung am Uebergang zur Schlitzwand (ANNAHME)
d_bund_h  = 50;  t_bund_h = 1;        // bearbeitete Flaeche D50 innen
t_ring_h  = 3;          // Ring D35 innen am unteren Auge des rechten Fluegels: 3 hoch (Vorderansicht)
d_ring_h_fuss = 39;     // ... am Fuss D39, die Flanke laeuft schraeg auf D35 zu (abgegriffen)

// Querschnitt der Nabennut (um die Hauptachse), Auslauf wie in der Seitenansicht
module nut_k_2d() {
    p = nut_k_r * [cos(nut_k_w), sin(nut_k_w)];
    q = p + 40 * [sin(nut_k_w), -cos(nut_k_w)];
    offset(r = nut_k_re) offset(r = -nut_k_re) difference() {
        intersection() { circle(r = r_nabe_k + 10); translate([-60, nut_k_h]) square([120, 60]); }
        circle(r = nut_k_r, $fn = 240);
        polygon([p, q, [-q[0], q[1]], [-p[0], p[1]]]);
    }
}
function dreh(w, u) = [w * cos(w_segm) - u * sin(w_segm), h_achse + w * sin(w_segm) + u * cos(w_segm)];
function A(p) = [p[0], h_achse + p[1]];     // Punkt relativ zur Hauptachse

// --- Umriss des linken (kurzen) Fluegels in der Seitenansicht ---
// Beide Seiten sind Geraden, tangential am Kopfkreis R45; unten laufen sie mit R80
// in die Enden der Grundplatte aus. Links woelbt sich der Umriss um das untere Auge (R30).
function kreis_bogen(c, r, w0, w1, n) = [for (i = [0 : n]) let (w = w0 + (w1 - w0) * i / n) c + r * [cos(w), sin(w)]];
// Ausrundung: Kreis mit Radius r, tangential an der Geraden (p, Richtung d), durch den Punkt e;
// n = Normale der Geraden nach aussen. Ergebnis: Punkte vom Tangentenpunkt bis e.
function fuss_bogen(p, d, n, e, r) =
    let (o = p + r * n - e,
         b = 2 * (o * d), c = o * o - r * r,
         t = (-b - sqrt(b * b - 4 * c)) / 2,
         m = p + t * d + r * n,
         tp = p + t * d,
         w0 = atan2(tp[1] - m[1], tp[0] - m[0]),
         w1r = atan2(e[1] - m[1], e[0] - m[0]),
         dw = w1r - w0,
         w1 = w0 + (dw > 180 ? dw - 360 : dw < -180 ? dw + 360 : dw))
    kreis_bogen(m, r, w0, w1, 24);

kw_tl = [0, h_achse] + r_kopf_k * [-cos(kw_neig_l), sin(kw_neig_l)];    // Tangentenpunkt links
kw_tr = [0, h_achse] + r_kopf_k * [ cos(kw_neig_r), sin(kw_neig_r)];    // Tangentenpunkt rechts
kw_dl = [-sin(kw_neig_l), -cos(kw_neig_l)];                             // Richtung der linken Geraden (abwaerts)
kw_dr = [ sin(kw_neig_r), -cos(kw_neig_r)];
kw_bl = fuss_bogen(kw_tl, kw_dl, [-cos(kw_neig_l), sin(kw_neig_l)], [gp_s0, gp_h], r_fuss_k);
kw_br = fuss_bogen(kw_tr, kw_dr, [ cos(kw_neig_r), sin(kw_neig_r)], [gp_s1, gp_h], r_fuss_k);
function umgekehrt(v) = [for (i = [len(v) - 1 : -1 : 0]) v[i]];

module kw_umriss_2d() {
    // Geraden mit den Fussausrundungen
    polygon(concat([kw_tl], kw_bl, umgekehrt(kw_br), [kw_tr]));
    // Kopf
    translate([0, h_achse]) circle(r = r_kopf_k, $fn = 180);
    // Woelbung um das untere Auge mit ausgerundeten Uebergaengen
    offset(r = -r_auge_ueb, $fn = 90) offset(r = r_auge_ueb, $fn = 90) {
        polygon([kw_tl, kw_bl[0], kw_br[0], kw_tr]);
        translate([s_auge, h_auge]) circle(r = r_auge, $fn = 180);
    }
}
module kw_2d() {        // Wangenplatte, endet 9 unter der Achse
    intersection() { kw_umriss_2d(); translate([-200, 0]) square([400, h_achse - kw_kante]); }
}
// Kopfschicht (9 breit) innen: ihre Unterkante liegt in der Seitenansicht links und rechts des
// Bundes D75 verschieden hoch: links (hinten) 9 + 8 = 17, rechts (vorn) 9 + 17 = 26 unter der Achse
kw_kopf_unten_l = 17;
kw_kopf_unten_r = 26;
kw_kopf_r     = 3;      // Rundung an ihrer unteren Innenkante (abgegriffen)
// eine Haelfte der Kopfschicht: s zwischen s0 und s1, Unterkante "unten" unter der Achse
module kw_kopf_haelfte(s0, s1, unten) {
    intersection() {
        translate([0, 0, w_kopf_k[0]]) linear_extrude(w_kopf_k[1] - w_kopf_k[0])
            intersection() { kw_umriss_2d(); translate([s0, h_achse - unten]) square([s1 - s0, 200]); }
        hull() {
            translate([-150, h_achse - unten + kw_kopf_r, w_kopf_k[0]]) cube([300, 200, w_kopf_k[1] - w_kopf_k[0]]);
            translate([-150, h_achse - unten, w_kopf_k[0]]) cube([300, 1, w_kopf_k[1] - w_kopf_k[0] - kw_kopf_r]);
            translate([-150, h_achse - unten + kw_kopf_r, w_kopf_k[1] - kw_kopf_r]) rotate([0, 90, 0]) cylinder(r = kw_kopf_r, h = 300, $fn = 48);
        }
    }
}
module kw_kopf() {
    kw_kopf_haelfte(-200, 0.01, kw_kopf_unten_l);
    kw_kopf_haelfte(0, 200, kw_kopf_unten_r);
}
// --- Umriss des rechten (hohen) Fluegels in der Seitenansicht ---
// Links: Auslauf R80 vom Plattenende, Gerade, Knick bei h = 266, Gerade, oben Kreis R32 (Horn).
// Rechts: Auslauf R80, dann Gerade bis zur Wand des unteren Schlitzes.
function tangente_punkt_kreis(p, m, r, sgn) =     // Tangentenpunkt von p an den Kreis (m, r)
    let (v = m - p, d = norm(v), w = atan2(v[1], v[0]), a = asin(r / d))
    p + sqrt(d * d - r * r) * [cos(w + sgn * a), sin(w + sgn * a)];
function ecke_rund(a, e, b, r, n) =               // Ecke e zwischen a und b mit Radius r ausrunden
    let (u = (a - e) / norm(a - e), v = (b - e) / norm(b - e),
         hw = acos(u * v) / 2, t = r / tan(hw),
         m = e + (u + v) / norm(u + v) * (r / sin(hw)),
         p0 = e + t * u, p1 = e + t * v,
         w0 = atan2(p0[1] - m[1], p0[0] - m[0]), w1r = atan2(p1[1] - m[1], p1[0] - m[0]),
         dw = w1r - w0, w1 = w0 + (dw > 180 ? dw - 360 : dw < -180 ? dw + 360 : dw))
    kreis_bogen(m, r, w0, w1, n);
function schnitt(p, d, q, e) =                    // Schnittpunkt der Geraden p + t d und q + k e
    let (det = d[0] * (-e[1]) - d[1] * (-e[0]),
         t = ((q[0] - p[0]) * (-e[1]) - (q[1] - p[1]) * (-e[0])) / det) p + t * d;

hw_horn_m = A(hw_horn);                                   // Mitte des Hornkreises
hw_knick  = [hw_knick_s, h_absatz2];                      // Knick der linken Kante
hw_fuss_l = [hw_fuss_s, 60];                              // Punkt auf der unteren linken Geraden
hw_dl     = (hw_fuss_l - hw_knick) / norm(hw_fuss_l - hw_knick);
hw_bl     = fuss_bogen(hw_knick, hw_dl, [hw_dl[1], -hw_dl[0]], [gp_s0, gp_h], r_fuss_h);
hw_horn_t = tangente_punkt_kreis(hw_knick, hw_horn_m, r_horn, 1);
// Hornkreis in (w,u): Schnitt mit der oberen Stufe u = u_stufe
hw_horn_wu = [ (hw_horn[0]) * cos(w_segm) + hw_horn[1] * sin(w_segm), -(hw_horn[0]) * sin(w_segm) + hw_horn[1] * cos(w_segm)];
hw_horn_e  = dreh(hw_horn_wu[0] + sqrt(r_horn * r_horn - pow(u_stufe - hw_horn_wu[1], 2)), u_stufe);
// rechte Kante
hw_dr     = [sin(hw_neig_r), -cos(hw_neig_r)];
hw_br     = fuss_bogen(hw_punkt_r, hw_dr, [cos(hw_neig_r), sin(hw_neig_r)], [gp_s1, gp_h], r_fuss_h);
hw_ecke_r = schnitt(hw_punkt_r, hw_dr, dreh(w_schlitz, 0), dreh(w_schlitz, 1) - dreh(w_schlitz, 0));

module hw_koerper_2d() {
    w_t0 = atan2(hw_horn_t[1] - hw_horn_m[1], hw_horn_t[0] - hw_horn_m[0]);
    w_t = w_t0 < 0 ? w_t0 + 360 : w_t0;                   // Bogen laeuft oben herum
    w_e = atan2(hw_horn_e[1] - hw_horn_m[1], hw_horn_e[0] - hw_horn_m[0]);
    polygon(concat(
        umgekehrt(hw_bl),                                   // Plattenende links -> untere Gerade
        [hw_knick],
        kreis_bogen(hw_horn_m, r_horn, w_t, w_e, 48),       // Horn R32 bis zur oberen Stufe
        [dreh(a_sehne + 1, u_stufe), dreh(a_sehne + 1, -u_stufe), dreh(w_schlitz, -u_stufe)],
        ecke_rund(dreh(w_schlitz, -u_stufe), hw_ecke_r, hw_br[0], r_ecke_h, 12),
        hw_br                                               // rechte Gerade -> Plattenende rechts
    ));
}
module hw_2d() {
    hw_koerper_2d();
    // Segment R75 rechts der Sehne
    intersection() {
        translate([0, h_achse]) circle(r = r_segm, $fn = 240);
        polygon([dreh(a_sehne, -200), dreh(a_sehne, 200), dreh(300, 200), dreh(300, -200)]);
    }
}

// Fluegel als Platte: unten Lage z_u, oben (bei h_o) Lage z_o (hier beide gleich, senkrecht)
module wange(z_u, z_o, h_o = 500) {
    intersection() {
        translate([0, 0, -1]) linear_extrude(200) children();
        hull() {
            translate([-150, gp_h - 1, z_u[0]]) cube([300, 1, z_u[1] - z_u[0]]);
            translate([-150, h_o, z_o[0]]) cube([300, 1, z_o[1] - z_o[0]]);
        }
    }
}
function hw_innen(h) = hw_u[0] + (hw_o[0] - hw_u[0]) * (h - gp_h) / (500 - gp_h);
// Platte des linken Fluegels: unten 15 dick, zwischen kw_h_ueb laeuft die Aussenseite
// um 2 nach innen, darueber 13 dick
module kw_platte() {
    intersection() {
        translate([0, 0, -1]) linear_extrude(200) kw_2d();
        union() {
            translate([-150, gp_h - 1, kw_u[0]]) cube([300, kw_h_ueb[0] - gp_h + 1, kw_u[1] - kw_u[0]]);
            hull() {
                translate([-150, kw_h_ueb[0] - 0.01, kw_u[0]]) cube([300, 0.01, kw_u[1] - kw_u[0]]);
                translate([-150, kw_h_ueb[1], kw_o[0]]) cube([300, 0.01, kw_o[1] - kw_o[0]]);
            }
            translate([-150, kw_h_ueb[1], kw_o[0]]) cube([300, 400, kw_o[1] - kw_o[0]]);
        }
    }
}
// --- Die beiden Nasen innen am rechten Fluegel (stark gerundete Dreiecke) ---
// Aufbau beider Nasen nach den Zeichnungsmassen:
//   - Spitzenkreis R5 um den Punkt T; er beruehrt den Kreis R60 um die Hauptachse (|T| = 65)
//   - gegenueber ein Bogen R25 um denselben Punkt T
//   - Ecke R5, die innen am Bogen R25 anliegt (Mitte 20 von T entfernt)
//   - gerade Flaeche 31,5 neben dem Mittelstrahl; sie beginnt oben 9, unten 6 ueber der
//     Schlitzstufe und laeuft bis zum Bogen R25
//   - am Ende der Flaeche setzt ein Kreisbogen nach innen an, der in eine Gerade auslaeuft;
//     diese liegt tangential am Spitzenkreis
// Lage: obere Nase mit waagerechter Unterkante 10 ueber der Achse (T bei 15),
// untere Nase T 1 links der Mittellinie und Eckenmitte 6 links der Mittellinie.
function rel_wu(w, u) = [w * cos(w_segm) - u * sin(w_segm), w * sin(w_segm) + u * cos(w_segm)];
function zu_wu(p) = [p[0] * cos(w_segm) + p[1] * sin(w_segm), -p[0] * sin(w_segm) + p[1] * cos(w_segm)];
function wink360(w) = w < 0 ? w + 360 : w;
// untere Nase: Beginn der geraden Flaeche so, dass sie bis zum Bogen R25 genau nu_l_flaeche lang ist
nu_tw = zu_wu(nu_t);
nu_u_flaeche = -(nu_tw[1] - sqrt(na_R * na_R - pow(na_w_flaeche - nu_tw[0], 2))) - nu_l_flaeche;

// t = Punkt T, e = Mitte der Ecke (beide relativ zur Hauptachse), sp = +1 obere, -1 untere Nase
// u_fl = Beginn der geraden Flaeche (Abstand von der Hauptachse laengs des Mittelstrahls),
// r_st = Radius des Bogens am Absatz (0 = Viertelkreis ueber den ganzen Versatz)
module nase_2d(t, e, sp, u_fl, r_st) {
    tw = zu_wu(t);
    u1 = tw[1] + sp * sqrt(na_R * na_R - pow(na_w_flaeche - tw[0], 2));  // Flaeche trifft Bogen R25
    q1 = rel_wu(na_w_flaeche, u1);
    q2 = rel_wu(na_w_flaeche, sp * u_fl);
    w_e = wink360(atan2(e[1] - t[1], e[0] - t[0]));
    w_q0 = wink360(atan2(q1[1] - t[1], q1[0] - t[0]));
    // Bogen auf dem kuerzeren Weg von der Ecke zur Flaeche
    dw = w_q0 - w_e;
    w_q = w_e + (dw > 180 ? dw - 360 : dw < -180 ? dw + 360 : dw);
    // Uebergang von der Flaeche zur Geraden am Spitzenkreis: am Ende der Flaeche setzt ein
    // Kreisbogen nach innen an (Viertelkreis), der tangential in die Gerade auslaeuft
    a  = na_w_flaeche - tw[0];                  // Abstand der Flaeche von T (quer)
    v0 = u_fl - sp * tw[1];                     // Ende der Flaeche (laengs, von T aus)
    r  = r_st > 0 ? r_st : a - na_r;            // Bogenradius; ohne Angabe = Versatz zwischen Flaeche und Gerade
    // bei kleinerem Radius laeuft der Absatz erst gerade nach innen, dann der Bogen
    lokal = concat(
        [[na_r + r, v0]],
        [for (i = [1 : 12]) let (th = 90 + 90 * i / 12) [na_r + r + r * cos(th), v0 - r + r * sin(th)]],
        [[na_r, 0]]);
    kurve = [for (k = lokal) rel_wu(tw[0] + k[0], tw[1] + sp * k[1])];
    // (das doppelte offset verschmilzt Teilflaechen, die sich nur in einem Punkt beruehren)
    translate([0, h_achse]) offset(delta = -0.02) offset(delta = 0.02) {
        hull() {                                         // Spitzenkreis, Ecke und die Gerade dazwischen
            translate(t) circle(r = na_r, $fn = 64);
            translate(e) circle(r = na_r, $fn = 64);
        }
        // Bogen R25 bis zur Flaeche, Flaeche, Kreisbogen nach innen und Gerade zum Spitzenkreis
        polygon(concat([t], kreis_bogen(t, na_R, w_e, w_q, 48), [q2], kurve));
    }
}
// Bereich rechts neben der oberen Nase (Seite mit der geraden Flaeche): dort hat der Fluegel
// nur normale Dicke; die Grenze folgt der Nasenseite (Gerade am Spitzenkreis, verlaengert)
module frei_nase_oben_2d() {
    tw = zu_wu(no_t);
    // oberhalb der Nase liegt die Grenze in einer Flucht mit der geraden Flaeche der Nase
    polygon([dreh(tw[0], tw[1]), dreh(tw[0] + na_r, tw[1]), dreh(tw[0] + na_r, no_u_flaeche + 2),
             dreh(na_w_flaeche, no_u_flaeche + 2), dreh(na_w_flaeche, 200), dreh(200, 200),
             dreh(200, tw[1] - na_r - 1), dreh(tw[0], tw[1] - na_r - 1)]);
}
// Bereich rechts neben der unteren Nase mit nur normaler Dicke. Die Grenze ist die Gerade der
// Nasenseite (am Spitzenkreis anliegend, in der Zeichnung 3,5 neben der geraden Flaeche), die unter
// der Nase gerade weiterlaeuft, mit R35 in eine Parallele zur rechten Fluegelkante im Abstand 4
// uebergeht und so bis zum Absatz bei h = 175 hinunterlaeuft.
fn_r       = 35;        // Radius des Uebergangs
fn_rand    = 4;         // Abstand der Linie von der rechten Kante
module frei_nase_unten_2d() {
    tw = nu_tw;
    wl = tw[0] + na_r;                                       // Lage der Linie quer
    d1 = rel_wu(0, -1);            n1 = [d1[1], -d1[0]];     // Richtung der Linie, Normale nach links
    n2 = [hw_dr[1], -hw_dr[0]];                              // Normale der rechten Kante nach innen
    p2 = hw_punkt_r + fn_rand * n2;                          // Punkt auf der Parallelen
    m  = schnitt(dreh(wl, 0) + fn_r * n1, d1, p2 + fn_r * n2, hw_dr);   // Mitte des Bogens R35
    e  = p2 + ((p2[1] - h_absatz1) / cos(hw_neig_r)) * hw_dr;           // Ende bei h = 175
    polygon(concat(
        [dreh(tw[0], tw[1] + na_r + 1), dreh(tw[0], tw[1]), dreh(wl, tw[1])],
        kreis_bogen(m, fn_r, w_segm, hw_neig_r, 24),
        [e, [300, h_absatz1], dreh(300, tw[1] + na_r + 1)]));
}
// Schraege im 4 breiten Streifen entlang der rechten Kante (unterhalb des Bogens R35):
// an der Kante normale Dicke, an der Linie (4 weiter innen) die volle Verstaerkung "hub".
// Gilt zwischen den Hoehen h0 und h1.
module randschraege(hub, h0, h1) {
    d1 = rel_wu(0, -1);            n1 = [d1[1], -d1[0]];
    n2 = [hw_dr[1], -hw_dr[0]];
    p2 = hw_punkt_r + fn_rand * n2;
    m  = schnitt(dreh(nu_tw[0] + na_r, 0) + fn_r * n1, d1, p2 + fn_r * n2, hw_dr);
    a  = m - fn_r * n2;                                      // Ende des Bogens R35 auf der Linie
    b  = p2 + ((p2[1] - h_absatz1 + 10) / cos(hw_neig_r)) * hw_dr;      // unterhalb von h = 175
    z1 = hw_u[0];
    intersection() {
        hull() for (p = [a, b]) {
            translate([p[0] - fn_rand * n2[0], p[1] - fn_rand * n2[1], z1 + 1]) cube(0.001, center = true);
            translate([p[0] - fn_rand * n2[0], p[1] - fn_rand * n2[1], z1]) cube(0.001, center = true);
            translate([p[0] + 0.01 * n2[0], p[1] + 0.01 * n2[1], z1 + 1]) cube(0.001, center = true);
            translate([p[0] + 0.01 * n2[0], p[1] + 0.01 * n2[1], z1 - hub]) cube(0.001, center = true);
        }
        translate([-200, h0, 0]) cube([400, h1 - h0, 200]);
    }
}
// Auslauf der Schraege am oberen Ende (am Ende des Bogens R35): dreieckige schraege Flaeche von
// der Kante zur Stufe am Bogen, damit die Schraege nicht mit einer Wand endet
fn_auslauf = 16;        // Grad am Bogen R35, ueber die der Auslauf reicht (etwa 10 mm)
module randschraege_auslauf(hub) {
    d1 = rel_wu(0, -1);            n1 = [d1[1], -d1[0]];
    n2 = [hw_dr[1], -hw_dr[0]];
    p2 = hw_punkt_r + fn_rand * n2;
    m  = schnitt(dreh(nu_tw[0] + na_r, 0) + fn_r * n1, d1, p2 + fn_r * n2, hw_dr);
    a  = m + (fn_r - 0.01) * [cos(hw_neig_r), sin(hw_neig_r)];                        // Ende des Bogens
    c  = m + (fn_r - 0.01) * [cos(hw_neig_r + fn_auslauf), sin(hw_neig_r + fn_auslauf)];  // Punkt weiter oben am Bogen
    k  = a - fn_rand * n2;                                                            // Punkt an der Kante
    z1 = hw_u[0];
    hull() {
        for (z = [z1, z1 + 1]) translate([k[0], k[1], z]) cube(0.001, center = true);
        for (p = [a, c], z = [z1 - hub, z1 + 1]) translate([p[0], p[1], z]) cube(0.001, center = true);
    }
}
module nase_oben_2d()  { nase_2d(no_t, no_e, 1, no_u_flaeche, 0); }
module nase_unten_2d() { nase_2d(nu_t, nu_e, -1, nu_u_flaeche, nu_r_absatz); }

// Schraege entlang der linken Kante des rechten Fluegels: an der Kante normale Dicke,
// b_schraeg (4) weiter innen extra dick. Als Abzugskoerper fuer die Verstaerkungsschicht.
module kantenschraege() {
    w_t0 = atan2(hw_horn_t[1] - hw_horn_m[1], hw_horn_t[0] - hw_horn_m[0]);
    w_t  = w_t0 < 0 ? w_t0 + 360 : w_t0;
    d_g  = (hw_horn_t - hw_knick) / norm(hw_horn_t - hw_knick);
    kante = concat([hw_knick + h_schraeg_anf * d_g],                        // Beginn kurz ueber dem Knick
                   kreis_bogen(hw_horn_m, r_horn, w_t, w_schraeg_ende, 40)); // um das Horn bis zur Nasenspitze
    z1 = hw_u[0];           // normale Innenflaeche
    z0 = hw_u[0] - 7;       // Flaeche der Verstaerkung
    st = (z1 - z0) / b_schraeg;
    // Auslauf am unteren Ende: die Schraege laeuft bis zum Knick hinunter keilfoermig aus
    // (der Abzugskoerper verjuengt sich auf eine Spitze; wirksam ist er bis zum Knick)
    f_aus = 1 / (b_schraeg + 1 + 1 / st) + 1 / (z1 - z0 + 1 + st);     // Anteil, ab dem der Keil nichts mehr abtraegt
    n_g   = [d_g[1], -d_g[0]];
    sp    = kante[0] - (h_schraeg_anf / (1 - f_aus)) * d_g;
    hull() {
        translate([kante[0][0] - n_g[0], kante[0][1] - n_g[1], z1 + st]) cube(0.001, center = true);
        translate([kante[0][0] - n_g[0], kante[0][1] - n_g[1], z0 - 1]) cube(0.001, center = true);
        translate([kante[0][0] + (b_schraeg + 1 / st) * n_g[0], kante[0][1] + (b_schraeg + 1 / st) * n_g[1], z0 - 1]) cube(0.001, center = true);
        translate([sp[0] - n_g[0], sp[1] - n_g[1], z0 - 1]) cube(0.001, center = true);
    }
    for (i = [0 : len(kante) - 2]) {
        d = (kante[i + 1] - kante[i]) / norm(kante[i + 1] - kante[i]);
        n = [d[1], -d[0]];                                                  // nach innen
        hull() for (p = [kante[i] - 0.02 * d, kante[i + 1] + 0.02 * d]) {
            translate([p[0] - n[0], p[1] - n[1], z1 + st]) cube(0.001, center = true);
            translate([p[0] - n[0], p[1] - n[1], z0 - 1]) cube(0.001, center = true);
            translate([p[0] + (b_schraeg + 1 / st) * n[0], p[1] + (b_schraeg + 1 / st) * n[1], z0 - 1]) cube(0.001, center = true);
        }
    }
}
function hw_aussen(h) = hw_u[1] + (hw_o[1] - hw_u[1]) * (h - gp_h) / (500 - gp_h);
// Aussparung: Kreis R29 um das Auge, von dort gerade (tangential) zur linken Kante,
// die sie 32 ueber und 32 unter der Augenmitte erreicht
module ausspar_2d() {
    hull() {
        translate([s_auge, h_auge]) circle(r = r_ausspar);
        for (sg = [-1, 1]) translate([hw_knick_s + 0.5, h_auge + sg * a_ausspar]) circle(r = 0.01);
    }
    translate([hw_knick_s - 20, h_auge - a_ausspar]) square([20.6, 2 * a_ausspar]);
}
function kw_innen(h) = kw_u[1] + (kw_o[1] - kw_u[1]) * (h - gp_h) / (500 - gp_h);

module grundplatte() {
    difference() {
        // Platte mit leicht gerundeten Fusskanten
        translate([0, 0, 0]) linear_extrude(gp_t)
            difference() {
                translate([gp_s0 + r_fuss, r_fuss]) offset(r = r_fuss, $fn = 24)
                    square([gp_s1 - gp_s0 - 2 * r_fuss, gp_h - 2 * r_fuss]);
                // Freimachungen mit Ausrundung, Fusskanten gerundet
                for (k = gp_kanal)
                    offset(r = -r_fuss, $fn = 24) offset(r = r_fuss, $fn = 24)
                        hull() {
                            translate([k[0], -5]) square([k[1] - k[0], 5]);
                            translate([k[0] + r_frei, gp_frei - r_frei]) circle(r = r_frei, $fn = 32);
                            translate([k[1] - r_frei, gp_frei - r_frei]) circle(r = r_frei, $fn = 32);
                        }
            }
        for (s = gp_loch_s) translate([s, -1, gp_loch_w]) rotate([-90, 0, 0]) cylinder(d = gp_loch_d, h = gp_h + 2);
        // schraeger Durchbruch
        translate([0, 0, schl_w[0]]) linear_extrude(schl_w[1] - schl_w[0])
            polygon([[schl_unten[0], -1], [schl_unten[1], -1], [schl_oben[1], gp_h + 1], [schl_oben[0], gp_h + 1]]);
    }
}

module bock_zeichnungslage() {
    difference() {
        union() {
            grundplatte();
            // ---------- kurze Wange ----------
            kw_platte();
            // Kopfschicht, Unterkante links und rechts verschieden hoch, untere Innenkante gerundet
            kw_kopf();
            // bearbeitete Flaeche D75 als voller Kreis, 1 vor der Kopfschicht; unterhalb der
            // Kopfschicht steht sie als 8 hoher Bund auf der Platte (Vorderansicht: 13 + 8)
            translate([0, h_achse, kw_o[1] - 0.01]) cylinder(d = d_bund_k, h = w_kopf_k[1] + 1 - kw_o[1] + 0.01, $fn = 180);
            difference() {
                translate([0, h_achse, kw_o[0]]) cylinder(r = r_nabe_k, h = w_kopf_k[0] - kw_o[0] + 0.01);
                // Nut oben in der Nabe, neben der Kopfschicht
                // Querschnitt U-foermig: Nutgrund und Endflaechen gehen mit nut_k_rq in beide Waende ueber
                // (aufgebaut aus ineinanderliegenden Scheiben, Stufen unter 0,1)
                for (i = [0 : nut_k_n]) let (w = 90 * i / nut_k_n, a = nut_k_rq * (1 - cos(w)), d = nut_k_rq * (1 - sin(w)))
                    translate([0, h_achse, kw_o[0] + nut_k_rand + a]) linear_extrude(nut_k_b - 2 * a)
                        offset(r = -d) nut_k_2d();
            }
            // Ring D35 am unteren Auge, 1 vorstehend
            translate([s_auge, h_auge, kw_innen(h_auge) - 2]) cylinder(d = d_ring_i, h = 3);
            // Putzen D40
            translate([s_putz, h_putz, kw_innen(h_putz) - 2]) cylinder(d = d_putz, h = t_putz + 2);
            // ---------- hohe Wange ----------
            wange(hw_u, hw_o) hw_2d();
            // t_dicker (5) dicker zwischen h = 175 und 266
            wange(hw_u - [t_dicker, 0], hw_o - [t_dicker, 0])
                difference() {
                    intersection() { hw_koerper_2d(); translate([-200, h_absatz1]) square([400, h_absatz2 - h_absatz1]); }
                    frei_nase_unten_2d();    // Streifen 4 breit entlang der rechten Kante bleibt normal
                }
            // 7 dicker ("extra dick") oberhalb von h = 266, innerhalb des Kreises R60
            // um die Hauptachse wieder auf normale Dicke zurueckgenommen, ebenso rechts neben der
            // oberen Nase (Grenze = Nasenseite mit der geraden Flaeche)
            // Entlang der linken Kante (4 breit, von kurz ueber h = 266 bis zur oberen Spitze der
            // oberen Nase) steigt die Dicke schraeg von normal auf extra dick an.
            difference() {
                wange(hw_u - [7, 0], hw_o - [7, 0])
                    difference() {
                        intersection() { hw_koerper_2d(); translate([-200, h_absatz2]) square([400, 400]); }
                        translate([0, h_achse]) circle(r = r_frei_h, $fn = 180);
                        frei_nase_oben_2d();     // rechts neben der oberen Nase ebenfalls normal
                        frei_nase_unten_2d();    // rechts neben der unteren Nase und entlang der rechten Kante
                    }
                kantenschraege();
            }
            // Schraege im 4 breiten Streifen entlang der rechten Kante (statt einer Stufe)
            randschraege(7, h_absatz2, 500);
            randschraege_auslauf(7);
            randschraege(t_dicker, h_absatz1, h_absatz2);
            // die beiden Nasen, 12 nach innen
            translate([0, 0, hw_innen(h_achse) - t_nase]) linear_extrude(t_nase + 1) { nase_unten_2d(); nase_oben_2d(); }
            // bearbeitete Flaeche D50 an der Hauptachse
            translate([0, h_achse, hw_innen(h_achse) - t_bund_h]) cylinder(d = d_bund_h, h = t_bund_h + 1);
            // Ring D35 innen am unteren Auge, 3 vorstehend (ueber der dickeren Zone), Flanke schraeg
            translate([s_auge, h_auge, hw_innen(h_auge) - t_dicker - t_ring_h]) {
                cylinder(d1 = d_ring_i, d2 = d_ring_h_fuss, h = t_ring_h);                    // Ring mit schraeger Flanke
                translate([0, 0, t_ring_h - 0.01]) cylinder(d = d_ring_h_fuss, h = t_dicker + 1);       // Anschluss in die Platte
            }
            // Putzen D40
            translate([s_putz, h_putz, hw_innen(h_putz) - t_putz]) cylinder(d = d_putz, h = t_putz + 2);
        }
        // Hauptachse
        translate([0, h_achse, -1]) cylinder(d = d_achse, h = gp_t + 10);
        // Aussparung aussen am rechten Fluegel um das untere Auge: 8 tief,
        // in der Mitte bleibt ein Ring D45 stehen, 1 hoeher als der Grund
        translate([0, 0, hw_aussen(h_auge) - t_ausspar + 1]) linear_extrude(t_ausspar + 5) ausspar_2d();
        translate([0, 0, hw_aussen(h_auge) - t_ausspar]) linear_extrude(1.01)
            difference() { ausspar_2d(); translate([s_auge, h_auge]) circle(d = d_ring_a); }
        // Stiftbohrung 6 quer durch die Nabe der kurzen Wange
        translate([0, h_achse, kw_o[0] + 6.5]) rotate([0, 90, 0])
            cylinder(d = d_stift, h = 2 * r_nabe_k + 4, center = true, $fn = 32);
        // unteres Auge 25 F8
        translate([s_auge, h_auge, -1]) cylinder(d = d_auge_b, h = gp_t + 10);
    }
}

// ---------------------------------------------------------------------------------------------
// Druckversion: Zerlegung in Grundplatte und zwei Wangen, Zapfen und Taschen
// (gebaut in den 1:1-Koordinaten der Zeichnungslage; Druckmasse werden mit "massstab" umgerechnet)
// ---------------------------------------------------------------------------------------------
m_ = massstab;
w_trenn  = 60;                                  // Trennebene zwischen linker und rechter Wange (frei)
zw_links  = (kw_u[0] + kw_u[1]) / 2;            // Mitte der linken Wange am Fuss
zw_rechts = (hw_u[0] + hw_u[1]) / 2;            // Mitte der rechten Wange am Fuss

// ein Zapfen (zugabe = 0) bzw. eine Tasche (zugabe = spiel, tiefer = spiel_tief); Druckmasse
module zapfen_koerper(s_mitte, w_mitte, zugabe = 0, tiefer = 0, fase = 0) {
    l = (zapfen_l + 2 * zugabe) * m_;  d = (zapfen_d + 2 * zugabe) * m_;
    t = (zapfen_t + tiefer) * m_;      f = fase * m_;
    translate([s_mitte * m_, gp_h, w_mitte]) hull() {
        translate([-l / 2, -t + f, -d / 2]) cube([l, t - f + 0.5, d]);              // 0,5 Ueberstand nach oben
        translate([-l / 2 + f, -t, -d / 2 + f]) cube([l - 2 * f, t, d - 2 * f]);    // gefaste Spitze
    }
}
module zapfen(w_mitte)  { for (s = zapfen_s) zapfen_koerper(s, w_mitte, 0, 0, zapfen_fase); }
module taschen(w_mitte) { for (s = zapfen_s) zapfen_koerper(s, w_mitte, spiel, spiel_tief, 0); }

module teil_grundplatte() {
    difference() {
        bock_zeichnungslage();
        translate([-300, gp_h, -50]) cube([600, 600, 300]);     // alles oberhalb der Plattenoberseite weg
        taschen(zw_links);
        taschen(zw_rechts);
    }
}
module teil_wange(links) {
    difference() {
        bock_zeichnungslage();
        translate([-300, -10, -50]) cube([600, gp_h + 10, 300]);            // Grundplatte weg
        translate([-300, gp_h - 1, links ? w_trenn : -50]) cube([600, 600, links ? 200 : w_trenn + 50]);    // andere Wange weg
    }
    zapfen(links ? zw_links : zw_rechts);
}

// (s, h, w) -> X = w, Y = -s, Z = h, verkleinert auf den Druckmassstab
module lage() { scale(1 / m_) multmatrix([[0, 0, 1, 0], [-1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children(); }

if (teil == "grundplatte")       lage() teil_grundplatte();
else if (teil == "wange_links")  lage() teil_wange(true);
else if (teil == "wange_rechts") lage() teil_wange(false);
else if (teil == "explosion") {
    lage() teil_grundplatte();
    translate([0, 0, explosion_h]) { lage() teil_wange(true); lage() teil_wange(false); }
}
else { lage() teil_grundplatte(); lage() teil_wange(true); lage() teil_wange(false); }
