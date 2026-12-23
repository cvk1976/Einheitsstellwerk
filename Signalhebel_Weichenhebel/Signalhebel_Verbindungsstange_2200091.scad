// Signalhebel - Lacznik (Verbindungsstange) 2200091, Zeichnung 220221
// Schmiedeteil St 2: flaches Auge links, gekroepfte Rundstange D20, schraeg stehender Gabelkopf rechts
// Massstab 1:1, Masse in mm
//
// Lage: obere Zeichnungsansicht = Draufsicht (Blick auf +Z), untere = Seitenansicht (Blick auf -Y... X/Z-Ebene).
// Ursprung in der Mitte des linken Auges, X entlang der Mittellinie nach rechts,
// Bohrung des linken Auges parallel Z, Bohrung des Gabelkopfs parallel Y.
$fn = 64;

// --- linkes Auge und Zunge ---
d_bohr   = 16;      // 16 F8 (beide Bohrungen)
r_auge   = 15;      // Auge R15 (15 vom linken Ende)
t_auge   = 14;      // Dicke der flachen Zunge (Seitenansicht, abgegriffen 14,4)
x_flach  = 26;      // die Zunge ist bis hier flach (291 - 38 - 204 - 22, abgegriffen 26)
l_konus  = 22;      // dann wird sie auf 22 Laenge keilfoermig dicker bis D20
// --- Stange ---
d_st     = 20;      // Rundstange D20
x_knick  = 70;      // 70: hier beginnt der gerade schraege Teil (innere Kante)
l_schr   = 148;     // Laenge des schraegen Teils in X. Masszahl schwer lesbar (164 oder 148), abgegriffen 148
w_links  = -22.9;   // Richtung der Zunge in der Draufsicht, Grad (abgegriffen)
w_keil   = 3.7;     // halber Keilwinkel der Zungenkanten (abgegriffen: Kanten bei -26,6 und -19,2 Grad)
w_rechts = 5.9;     // Richtung des schraegen Stangenteils (abgegriffen); er endet auf der Mittellinie
n_bogen  = 12;      // Teilung des Bogens in der Kroepfung
// --- Gabelkopf ---
x_gabel  = 291;     // Achsabstand 291 +-0,1
z_gabel  = 17;      // Gabelbohrung 17 ueber der Stangenachse
w_kopf   = 16.6;    // Neigung des Kopfs: folgt aus 17, 38 und der Kopfhoehe 30 (abgegriffen 16 bis 17)
l_kopf   = 53;      // Kopflaenge
h_kopf   = 30;      // Kopfhoehe, vorn mit R15 gerundet
b_kopf   = 36;      // Kopfbreite 36 h11
b_schl   = 20;      // Schlitz 20 D10, Wangen je 8
l_schl   = 43;      // Schlitztiefe ab der Kopfspitze
r_kehle  = 13;      // Ausrundung R13 oben zwischen Stange und Kopf

x_hals = x_knick + l_schr;              // ab hier liegt die Stange auf der Mittellinie
ul = [cos(w_links), sin(w_links)];   nl = [-ul[1], ul[0]];
ur = [cos(w_rechts), sin(w_rechts)]; nr = [-ur[1], ur[0]];
// Schnittpunkt der beiden Achsen (Knickpunkt)
tb = (x_hals * ur[1]) / (ul[0] * ur[1] - ul[1] * ur[0]);
B  = tb * ul;
// Bogen: endet dort, wo die innere Kante bei x_knick tangiert
tl = (x_knick + (d_st / 2) * sin(w_rechts) - B[0]) / cos(w_rechts);
rc = tl / tan((w_rechts - w_links) / 2);
S  = B - tl * ul;                       // Bogenanfang
M  = S + rc * nl;                       // Bogenmitte
r_s = r_auge - norm(S) * sin(w_keil);   // halbe Breite am Bogenanfang
function bp(i) = let (w = w_links - 90 + (w_rechts - w_links) * i / n_bogen) M + rc * [cos(w), sin(w)];
function br(i) = max(d_st / 2, r_s + (d_st / 2 - r_s) * i / (0.6 * n_bogen));   // nach 60 % des Bogens ist D20 erreicht

module stange_roh() {
    hull() { cylinder(r = r_auge, h = d_st, center = true); translate([S[0], S[1], 0]) sphere(r = r_s); }
    for (i = [0 : n_bogen - 1]) hull() {
        translate([bp(i)[0], bp(i)[1], 0]) sphere(r = br(i));
        translate([bp(i + 1)[0], bp(i + 1)[1], 0]) sphere(r = br(i + 1));
    }
    hull() { translate([bp(n_bogen)[0], bp(n_bogen)[1], 0]) sphere(d = d_st); translate([x_hals, 0, 0]) sphere(d = d_st); }
    hull() { translate([x_hals, 0, 0]) sphere(d = d_st); translate([x_gabel - 25, 0, 0]) sphere(d = d_st); }
}
// Dicke in der Seitenansicht: 14 flach, Keil auf 20
module dicke() {
    rotate([90, 0, 0]) linear_extrude(100, center = true)
        // die Keilflaechen laufen ueber D20 hinaus weiter und treten so von selbst aus der Rundstange aus
        polygon([[-30, -t_auge / 2], [x_flach, -t_auge / 2], [x_flach + 3 * l_konus, -t_auge / 2 - 3 * (d_st - t_auge) / 2], [400, -30],
                 [400, 30], [x_flach + 3 * l_konus, t_auge / 2 + 3 * (d_st - t_auge) / 2], [x_flach, t_auge / 2], [-30, t_auge / 2]]);
}
// Kehle R13 oben zwischen Stange und Kopf: der Bogen tangiert die Stangenoberkante und
// endet an der oberen hinteren Kopfecke (so gezeichnet)
uk = [cos(w_kopf), sin(w_kopf)];  nk = [-uk[1], uk[0]];
Ck = [x_gabel, z_gabel];
K  = Ck - (l_kopf - h_kopf / 2) * uk + (h_kopf / 2) * nk;     // obere hintere Kopfecke
xk = K[0] - sqrt(r_kehle * r_kehle - pow(d_st / 2 + r_kehle - K[1], 2));    // Beginn der Kehle auf der Stange
// Die Kehle ist die Rundstange selbst, die entlang des Bogens nach oben in den Kopf hineinlaeuft:
// Kugeln vom Stangenradius auf einem Bogen R13 + 10 um die Kehlenmitte. Oben entsteht so genau R13,
// seitlich bleibt die Stangenbreite, es gibt keinen Absatz zur Stange.
n_kehle = 20;
w_kehle_e = atan2(K[1] - (d_st / 2 + r_kehle), K[0] - xk) + 8;     // etwas ueber die Kopfecke hinaus
r_kk = d_st / 2 - 0.02;                                            // minimal kleiner, damit nichts genau tangiert
function kp(i) = let (w = -90 + (w_kehle_e + 90) * i / n_kehle) [xk + (r_kehle + r_kk) * cos(w), 0, d_st / 2 + r_kehle + (r_kehle + r_kk) * sin(w)];
module kehle() {
    intersection() {
        // jeweils mit der Stange darunter zu einem Langrund-Querschnitt verbunden (keine Einschnuerung an den Seiten)
        for (i = [0 : n_kehle - 1]) hull() {
            translate(kp(i)) sphere(r = r_kk); translate(kp(i + 1)) sphere(r = r_kk);
            translate([kp(i)[0], 0, 0]) sphere(r = r_kk); translate([kp(i + 1)[0], 0, 0]) sphere(r = r_kk);
        }
        // nur hinter der Kopfrueckseite (1 Ueberlappung in den Kopf) und nur zwischen Kopfunter- und -oberseite
        translate([x_gabel, 0, z_gabel]) rotate([0, -w_kopf, 0]) translate([-200, -50, -h_kopf / 2]) cube([200 - (l_kopf - h_kopf / 2) + 1, 100, h_kopf]);
    }
}
module kopf() {
    translate([x_gabel, 0, z_gabel]) rotate([0, -w_kopf, 0]) difference() {
        rotate([90, 0, 0]) linear_extrude(b_kopf, center = true) hull() {
            translate([-(l_kopf - h_kopf / 2), -h_kopf / 2]) square([1, h_kopf]);
            circle(d = h_kopf, $fn = 120);
        }
        rotate([90, 0, 0]) cylinder(d = d_bohr, h = b_kopf + 2, center = true);
        translate([h_kopf / 2 - l_schl, -b_schl / 2, -h_kopf]) cube([l_schl + 1, b_schl, 2 * h_kopf]);
    }
}

module stange_2200091() {
    difference() {
        union() {
            difference() {
                intersection() { stange_roh(); dicke(); }
                // das Stangenende wird von der Kopfunterseite abgeschnitten
                translate([x_gabel, 0, z_gabel]) rotate([0, -w_kopf, 0]) translate([-100, -50, -h_kopf / 2 - 50]) cube([200, 100, 50]);
            }
            kehle();
            kopf();
        }
        cylinder(d = d_bohr, h = 40, center = true);
        // Schlitz auch durch das Stangenende, soweit es in den Kopf ragt
        translate([x_gabel, 0, z_gabel]) rotate([0, -w_kopf, 0])
            translate([h_kopf / 2 - l_schl, -b_schl / 2, -h_kopf]) cube([l_schl + 1, b_schl, 2 * h_kopf]);
    }
}

stange_2200091();
