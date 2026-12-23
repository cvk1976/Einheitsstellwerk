// Weichenhebel - Dzwignia zwrotnicowa (Gesamtzusammenbau) 2261, Zeichnung 2261
// Alle modellierten Teile (226xxxx und die vom Signalhebel uebernommenen 220xxxx) in ihrer Einbaulage.
// Die Teile werden als STL aus demselben Ordner eingelesen.
// Massstab 1:1, Masse in mm
//
// Koordinaten wie beim Bock 2260161: X = Breite (0..120, kurze Wange bei kleinem X), Y = Tiefe, Z = Hoehe;
// Hauptachse parallel X bei Y = 0, Z = 420. Die Hauptansicht der Zeichnung 2261 blickt von -X.
// Der Stellhebel steht wie in der Hauptansicht 38 Grad nach links geneigt (Grundstellung), die Klinke ist eingefallen.
//
// Nicht enthalten: Normteile (Schrauben, Muttern, Splinte, Kerbstifte, Niete), die Schildschrauben 2200211,
// die Fussschrauben 2200341/351/361, die Scheibe 2260121 und die Teile des Hebelwerks unter dem Antriebshebel.

w_hebel = 38;           // Neigung des Stellhebels gegen die Senkrechte (Anschlaege des Bocks: 38 Grad)
y0_ks   = -18.5;        // Lage der unteren Bohrung der Klinkenstange auf der Hebelachse (Klinke eingefallen; abgegriffen)
k_feder = 1;            // wird unten aus der Lage der Federenden bestimmt
farben  = true;

c = cos(w_hebel);  s = sin(w_hebel);
function einh(v) = v / norm(v);
function kreuz(a, b) = [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
// Schnitt zweier Kreise in der Ebene (Loesung rechts von der Richtung p1 -> p2)
function kk(p1, r1, p2, r2) = let (d = norm(p2 - p1), a = (r1 * r1 - r2 * r2 + d * d) / (2 * d),
    h = sqrt(r1 * r1 - a * a), e = (p2 - p1) / d) p1 + a * e - h * [-e[1], e[0]];
function wink(v) = atan2(v[1], v[0]);

// Hebelsystem (x, y wie in der Ansicht des Stellhebels, z zur Nabenseite) -> Welt
module im_hebel() multmatrix([[0, 0, -1, 89.5], [-c, s, 0, 0], [s, c, 0, 420], [0, 0, 0, 1]]) children();
// Hauptansicht (s nach rechts, h nach oben ab Hauptachse, t zum Betrachter; t = 0 bei X = x0) -> Welt
module in_ansicht(x0) multmatrix([[0, 0, -1, x0], [-1, 0, 0, 0], [0, 1, 0, 420], [0, 0, 0, 1]]) children();
function hebel_sh(p) = [p[0] * c - p[1] * s, p[0] * s + p[1] * c];      // Punkt im Hebelsystem -> (s, h)
// Koerper so legen, dass seine Z-Achse von p0 nach p1 zeigt und seine X-Achse moeglichst nach xh
module laengs(p0, p1, xh) {
    ez = einh(p1 - p0);  ex = einh(xh - (xh * ez) * ez);  ey = kreuz(ez, ex);
    multmatrix([[ex[0], ey[0], ez[0], p0[0]], [ex[1], ey[1], ez[1], p0[1]], [ex[2], ey[2], ez[2], p0[2]], [0, 0, 0, 1]]) children();
}
nur = "";               // nur dieses eine Teil darstellen (Dateiname ohne Endung); leer = alle
module teil(name, farbe) {
    if (nur == "" || nur == name) { if (farben) color(farbe) import(str(name, ".stl"), convexity = 10); else import(str(name, ".stl"), convexity = 10); }
}

guss    = [0.42, 0.44, 0.47];
stahl   = [0.62, 0.66, 0.72];
hebelf  = [0.30, 0.42, 0.60];
blank   = [0.80, 0.80, 0.78];
feder   = [0.25, 0.25, 0.28];
gelb    = [0.85, 0.65, 0.20];
rot     = [0.80, 0.15, 0.12];
weiss   = [0.93, 0.93, 0.90];
gruen   = [0.25, 0.50, 0.35];

// ---------- Punkte im Hebelsystem ----------
A   = [23, 436];                    // Bohrung 13 F8 am Stellhebel: Drehpunkt des Klinkengriffs
K   = [0, y0_ks + 329];             // obere Bohrung der Klinkenstange
B   = kk(A, 61, K, 121.1);          // zweite Bohrung des Klinkengriffs = oberes Ende der Lasche
P16 = [-42, 260];                   // Bolzen 2200161 in der Zunge des Stellhebels
HK  = [40, 195];                    // seitliches Auge: Drehpunkt des Kuppelhebels
T   = [HK[0] - 55.5, HK[1]];        // Luecke im Schwanz des Kuppelhebels: dort haengt die Feder 2260151
OE  = [-3, 408];                    // Bohrung 13 N7 fuer die Oese 2260201
y_auge_sp = 375;                    // Augenmitte der Spannschraube (abgegriffen)
z_feder   = 31.5;                   // Federachse vor der Blattmitte (Bohrung der Oese)
E   = [OE[0], y_auge_sp - 6.6];     // dort liegt der obere Federhaken im Auge der Spannschraube

// ---------- Bock und Lagerung ----------
teil("Weichenhebel_Bock_2260161", guss);
translate([6, 0, 420]) rotate([90, 0, 0]) teil("Signalhebel_Scheibenachse_2200281", blank);
translate([27.2, 0, 420]) teil("Signalhebel_Buchse_2200251", gelb);
// Seilscheibe: Lage wie in ihrer Hauptansicht, Nabe auf der Nabe des Stellhebels (X = 27..80)
in_ansicht(80) {
    teil("Weichenhebel_Seilscheibe_2260071", guss);
    // Anzeiger im Bordausschnitt auf der Linie A-A (128,4 Grad), Bohrungen auf dem Teilkreis R155,5
    w_aa = 128.4;
    er = [cos(w_aa), sin(w_aa)];  et = [sin(w_aa), -cos(w_aa)];
    multmatrix([[et[0], er[0], 0, 149.5 * er[0] - 20 * et[0]], [et[1], er[1], 0, 149.5 * er[1] - 20 * et[1]], [0, 0, 1, 55], [0, 0, 0, 1]])
        teil("Weichenhebel_Anzeiger_2260191", rot);
}

// ---------- Stellhebel mit allem, was an ihm sitzt ----------
im_hebel() {
    teil("Weichenhebel_Stellhebel_2260101", hebelf);
    // Kuppelhebel auf dem Bolzen 2260081 im seitlichen Auge, Rolle in der Rast der Seilscheibe
    translate([HK[0], HK[1], 10]) teil("Weichenhebel_Kuppelhebel_2260011", stahl);
    multmatrix([[-1, 0, 0, HK[0]], [0, 1, 0, HK[1]], [0, 0, -1, 49], [0, 0, 0, 1]]) teil("Weichenhebel_Bolzen_2260081", blank);
    multmatrix([[-1, 0, 0, HK[0]], [0, 1, 0, HK[1]], [0, 0, -1, 46.5], [0, 0, 0, 1]]) teil("Weichenhebel_Ring_2260141", blank);
    // Klinkenstange in den Fuehrungskloetzen auf der Rueckseite, gehalten von den Platten 2200171
    multmatrix([[0, 0, 1, -10], [1, 0, 0, y0_ks], [0, 1, 0, -52.5], [0, 0, 0, 1]]) teil("Weichenhebel_Klinkenstange_2260181", stahl);
    for (yk = [125, 281]) translate([-23, yk - 11, -45.5]) teil("Signalhebel_Platte_2200171", blank);
    // Bolzen 2200241 in der unteren Gabel der Klinkenstange (traegt den Gleitstein)
    multmatrix([[0, -1, 0, 0], [0, 0, 1, y0_ks], [-1, 0, 0, -25], [0, 0, 0, 1]]) teil("Signalhebel_Bolzen_2200241", blank);
    // Klinkengriff: obere Bohrung auf A, untere auf B
    translate([B[0], B[1], 0]) rotate([0, 0, wink(A - B) - 90]) teil("Signalhebel_Klinkengriff_2200311", gruen);
    multmatrix([[0, 0, 1, A[0]], [0, 1, 0, A[1]], [-1, 0, 0, 17], [0, 0, 0, 1]]) teil("Signalhebel_Bolzen_2200321", blank);
    multmatrix([[0, 0, 1, B[0]], [0, 1, 0, B[1]], [-1, 0, 0, 17], [0, 0, 0, 1]]) teil("Signalhebel_Bolzen_2200331", blank);
    // Lasche von B zur oberen Gabel der Klinkenstange, dort der Bolzen 2200231
    e = einh(K - B);  f = [e[1], -e[0]];
    multmatrix([[e[0], f[0], 0, B[0] - 12.9 * e[0]], [e[1], f[1], 0, B[1] - 12.9 * e[1]], [0, 0, -1, -15], [0, 0, 0, 1]]) teil("Signalhebel_Lasche_2200271", stahl);
    multmatrix([[0, 0, 1, K[0]], [0, 1, 0, K[1]], [-1, 0, 0, -18], [0, 0, 0, 1]]) teil("Signalhebel_Bolzen_2200231", blank);
    // Klinkenfeder zwischen Bolzen 2200161 und der Federschraube 2200221, die mit ihrem Auge auf B sitzt
    multmatrix([[0, 0, 1, P16[0]], [0, 1, 0, P16[1]], [-1, 0, 0, 14], [0, 0, 0, 1]]) teil("Signalhebel_Bolzen_2200161", blank);
    laengs([P16[0], P16[1], 6], [B[0], B[1], 0], [1, 0, 0]) translate([0, 0, 13]) teil("Signalhebel_Klinkenfeder_2200301", feder);
    translate([B[0], B[1], 0]) rotate([0, 0, wink(P16 - B)]) teil("Signalhebel_Federschraube_2200221", blank);
    // Oese im Stellhebel, Spannschraube durch die Oese, grosse Feder zwischen Spannschraube und Kuppelhebel
    multmatrix([[0, 0, -1, OE[0] + 11], [0, -1, 0, OE[1] + 7.5], [-1, 0, 0, 41.5], [0, 0, 0, 1]]) teil("Weichenhebel_Oese_2260201", stahl);
    translate([OE[0], y_auge_sp, z_feder]) rotate([0, 0, 90]) teil("Weichenhebel_Spannschraube_2260111", blank);
    laengs([T[0], T[1], 30.5], [E[0], E[1], z_feder], [0, 0, 1]) scale([1, 1, norm([E[0] - T[0], E[1] - T[1], z_feder - 30.5]) / 155])
        translate([0, 0, 21]) teil("Weichenhebel_Feder_2260151", feder);
    // Schildhalter hinter dem Blatt (Bohrungen 6,4 auf den Bohrungen des Stellhebels), aussen an den Lappen je ein Schild
    translate([-19, 367, -8]) {
        teil("Signalhebel_Schildhalter_2200371", stahl);
        w_l = asin(7 / 110);
        for (m = [0, 1]) mirror([m, 0, 0]) translate([56, 0, 0]) rotate([0, 0, -90 + w_l])
            multmatrix([[0, 1, 0, 55], [0, 0, 1, 3], [1, 0, 0, 8], [0, 0, 0, 1]]) teil("Weichenhebel_Schild_2260091", weiss);
    }
}

// ---------- Antrieb des Hebelwerks: Achse im unteren Auge des Bocks ----------
pin_sh = hebel_sh([0, y0_ks]);                  // Bolzen 2200241 in der Hauptansicht
nabe   = [-45, -195];                           // unteres Auge des Bocks
P_ah   = [-185.59, 33.0];                       // Rahmenpunkt P im Antriebshebel
w_ah   = wink(pin_sh - nabe) - wink(P_ah);      // Drehung des Antriebshebels: Rahmen umfasst den Gleitstein
w_fen  = atan2(sqrt(34 * 34 - 21 * 21), -21) + w_ah;     // Richtung des Fensters
in_ansicht(109) translate([nabe[0], nabe[1], 0]) rotate([0, 0, w_ah]) teil("Signalhebel_Antriebshebel_2200291", gruen);
// Gleitstein auf dem Bolzen 2200241, im Fenster des Antriebshebels
in_ansicht(129) translate([pin_sh[0], pin_sh[1], 0]) rotate([0, 0, w_fen])
    multmatrix([[1, 0, 0, -10.5], [0, 0, 1, -11.5], [0, -1, 0, 5.5], [0, 0, 0, 1]]) teil("Signalhebel_Fuehrung_2200201", gelb);
// Achse, Ring und Kegelstift; die Stiftbohrungen liegen in der Richtung der Bohrung in der Nabe
w_st = w_ah - 90;
D    = [0, -cos(w_st), sin(w_st)];
translate([6, 45, 225]) multmatrix([[0, 0, 1, 0], [D[1], -D[2], 0, 0], [D[2], D[1], 0, 0], [0, 0, 0, 1]]) teil("Weichenhebel_Achse_2260171", blank);
translate([75, 45, 225]) multmatrix([[0, 0, 1, 0], [D[1], -D[2], 0, 0], [D[2], D[1], 0, 0], [0, 0, 0, 1]]) teil("Weichenhebel_Ring_2260061", stahl);
translate([130, 45, 225] - 27.5 * D) multmatrix([[1, 0, 0, 0], [0, D[2], D[1], 0], [0, -D[1], D[2], 0], [0, 0, 0, 1]]) teil("Weichenhebel_Kegelstift_2260131", rot);
