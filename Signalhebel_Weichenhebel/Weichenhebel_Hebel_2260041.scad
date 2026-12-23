// Weichenhebel - Dzwigienka (kleiner Hebel) 2260041, Zeichnung 226211
// Schmiedeteil St2
// Nabe D38 x 24 mit Bohrung D20 F8, gebogener Arm (R80 / R40) zum Auge D26
// mit Bohrung D13 W7 (Abstand 69,5, 39,5 tiefer), nach links der Klinkenschwanz
// (70 lang) mit Rastzaehnen und Klotz 18 x 9 x 14
// Massstab 1:1, Masse in mm
// X/Y wie in der Hauptansicht der Zeichnung (Nabenmitte = Ursprung),
// Z = Dickenrichtung, z = 24 ist die dem Betrachter zugewandte Seite (Vorderseite)
$fn = 128;

// --- Nabe ---
d_nabe   = 38;
h_nabe   = 24;
r_nabe_h = 1.5;     // Kantenrundung der Nabe hinten (z = 0), aus der Draufsicht abgegriffen
r_nabe_v = 1;       // Kantenrundung der Nabe vorn (z = 24), abgegriffen
d_bohr   = 20;
d_oel    = 4;       // Oelbohrung oben im Nabenscheitel, 12 von der Nabenstirn
z_oel    = 12;
t_oelsenk = 2;      // 90-Grad-Senkung, 2 tief
y_oben   = 21;      // die 8-Grad-Linie der Schwanz-Oberkante laeuft 21 ueber der Nabenmitte (2 ueber dem Scheitel)
x_ob_ende = -10;    // dort endet die Schwanz-Oberkante und faellt schraeg auf den Nabenkreis ab
x_ob_nabe = -8.8;   // ... den sie hier trifft (abgegriffen)
// --- Auge und Arm ---
r_auge_m = 69.5;    // Abstand Auge - Nabe
dy_auge  = 39.5;
d_auge   = 26;
d_auge_b = 13;      // 13 W7
d_senk   = 19;      // Senkung 90 Grad, 3 tief (Schweissfase fuer Zapfen 2260021)
t_senk   = 3;
f_auge   = 1;       // Fase auf der anderen Seite
z_arm0   = 1;       // Arm liegt 1 unter der Nabenstirn
t_arm    = 9;
t_auge   = 10;      // Auge: Armdicke 9 + 1, es steht nur nach vorn 1 ueber den Arm vor (Draufsicht)
r_aussen = 80;      // Aussenbogen, beruehrt Nabe und Auge von aussen umschliessend
r_innen  = 40;      // Innenbogen, beruehrt Nabe und Auge
r_loch   = 41;      // kleines Loch D3 auf R41, 8 unter der Mittellinie
dy_loch  = 8;
d_loch   = 3;
// --- Schwanz ---
w_ob     = 8;       // Oberkante steigt mit 8 Grad, Ausgangspunkt 150 links der Nabe
x_150    = -150;
x_abs    = -32;     // links davon ist die Oberkante 3 tiefer
abs_ob   = 3;
x_spitze = -70;
r_spitze = 7;       // Rundung am Hakenende; sie geht ohne Ecke in die schraege Stirn ueber

x_z1     = -66;  x_z2 = -59;  x_z3 = -52;  x_k0 = -48;  x_k1 = -30;
y_zahn   = -8;       // links der Luecke reicht der Haken 8 unter die Mittellinie
y_zahn_r = -6.5;     // rechts der Luecke nur 6,5
y_klotz  = -15.5;
y_klotz_o = -6.5;   // Oberkante des Klotzes
z_steg0  = 14;      // Schwanz hinten bei z = 14 (Oberkante des Klotzes)
z_duenn0 = 17;      // links vom Klotz (x < -48) ist der Schwanz nur 7 dick: z = 17..24
x_flaeche = -40;    // zwischen x = -40 und der Nabe liegt die bearbeitete Vorderflaeche 1 tiefer (z = 23, Dicke 9);
t_flaeche = 1;      // die Nabe steht dort vorn also 1 vor. Links von x = -40 ist die Vorderflaeche buendig mit der Nabe.
t_klotz  = 14;      // Klotz z = 0..14

function f_ob(x) = (x - x_150) * tan(w_ob);
// Lage des schraegen Absatzes auf der Rueckseite (7 dicker Teil links davon)
x_duenn_o = -46;    // an der Oberkante
y_duenn_o = f_ob(x_duenn_o) - abs_ob;
function x_abs_duenn(y) = x_k0 + (y - y_zahn_r) * (x_duenn_o - x_k0) / (y_duenn_o - y_zahn_r);
function einh(v) = v / norm(v);
// Schnittpunkt zweier Kreise (Loesung links unten)
function kk(p1, r1, p2, r2) = let (d = norm(p2 - p1), a = (r1 * r1 - r2 * r2 + d * d) / (2 * d),
    h = sqrt(r1 * r1 - a * a), e = (p2 - p1) / d) p1 + a * e - h * [-e[1], e[0]];
function bogen(c, r, w0, w1, n) = [for (i = [0 : n]) let (w = w0 + (w1 - w0) * i / n)
    c + r * [cos(w), sin(w)]];
function wink(v) = atan2(v[1], v[0]);

H  = [0, 0];
B  = [sqrt(r_auge_m * r_auge_m - dy_auge * dy_auge), -dy_auge];
c1 = kk(H, r_aussen - d_nabe / 2, B, r_aussen - d_auge / 2);   // Mitte Aussenbogen
c2 = kk(H, r_innen + d_nabe / 2, B, r_innen + d_auge / 2);     // Mitte Innenbogen

module arm_2d() {
    polygon(concat(
        bogen(c1, r_aussen, wink(H - c1), wink(B - c1), 40),
        bogen(c2, r_innen, wink(B - c2), wink(H - c2), 40)
    ));
}

// Die 18 breite Unterflaeche des Klotzes geht mit R3 in die Schwanz-Unterkante ueber:
// Bogenmitte auf Hoehe der Unterflaeche, 3 rechts von deren Ende; die Unterkante ist die
// gemeinsame Tangente an diesen Bogen und an den Nabenkreis.
r_klotz = 3;
c_k  = [x_k1 + r_klotz, y_klotz];
w_n  = wink(c_k) - acos(-(d_nabe / 2 + r_klotz) / norm(c_k)) + 360;   // Richtung der Normalen der Unterkante
p_t  = -d_nabe / 2 * [cos(w_n), sin(w_n)];                             // Beruehrpunkt an der Nabe
c_sp = [x_spitze + r_spitze, f_ob(x_spitze + r_spitze) - abs_ob - r_spitze / cos(w_ob)];
// die schraege Stirn ist die Tangente vom Fuss des ersten Zahns an diese Rundung
v_sp = c_sp - [x_z1, y_zahn];
w_sp = wink(v_sp) + asin(r_spitze / norm(v_sp)) + 90;    // Endwinkel des Bogens

module schwanz_2d() {
    polygon(concat(
        [[0, 0], [x_ob_nabe, sqrt(d_nabe * d_nabe / 4 - x_ob_nabe * x_ob_nabe) - 0.1], [x_ob_ende, f_ob(x_ob_ende)],
         [x_abs, f_ob(x_abs)], [x_abs - 1.5, f_ob(x_abs - 1.5) - abs_ob]],
        bogen(c_sp, r_spitze, 90 + w_ob, w_sp, 24),
        [[x_z1, y_zahn], [x_z2, y_zahn], [x_z2, 0], [x_z3, 0],
         [x_z3, y_zahn_r], [x_k0, y_zahn_r], [x_k0, y_klotz]],
        bogen(c_k, r_klotz, 180, w_n, 16),
        [p_t]
    ));
}

module hebel_2260041() {
    difference() {
        union() {
            // Nabe mit leicht gerundeten Kanten
            rotate_extrude($fn = 180) hull() {
                square([1, h_nabe]);
                translate([d_nabe / 2 - r_nabe_h, r_nabe_h]) circle(r = r_nabe_h, $fn = 32);
                translate([d_nabe / 2 - r_nabe_v, h_nabe - r_nabe_v]) circle(r = r_nabe_v, $fn = 32);
            }
            // Arm und Auge
            translate([0, 0, z_arm0]) linear_extrude(t_arm) arm_2d();
            translate([B[0], B[1], z_arm0]) cylinder(d = d_auge, h = t_auge);
            // Schwanz
            difference() {
                translate([0, 0, z_steg0]) linear_extrude(h_nabe - z_steg0) schwanz_2d();
                // bearbeitete Flaeche zwischen x = -40 und der Nabe, 1 tiefer als die Nabenstirn
                translate([x_flaeche, -50, h_nabe - t_flaeche]) cube([100, 100, 2]);
                // links vom Klotz nur 7 dick; der Absatz laeuft leicht schraeg: oben an der Oberkante
                // 46 von der Nabenmitte, unten am Klotz 48 (gestrichelte Linie in der Hauptansicht)
                translate([0, 0, z_steg0 - 1]) linear_extrude(z_duenn0 - z_steg0 + 1)
                    polygon([[-200, 60], [x_abs_duenn(60), 60], [x_abs_duenn(-60), -60], [-200, -60]]);
            }
            // Klotz
            translate([x_k0, y_klotz, 0]) cube([x_k1 - x_k0, y_klotz_o - y_klotz, t_klotz + 0.01]);
        }
        // Nabenbohrung
        translate([0, 0, -1]) cylinder(d = d_bohr, h = h_nabe + 2);
        // Oelbohrung mit Senkung
        translate([0, 0, z_oel]) rotate([-90, 0, 0]) cylinder(d = d_oel, h = d_nabe / 2 + 1, $fn = 32);
        translate([0, d_nabe / 2 - t_oelsenk, z_oel]) rotate([-90, 0, 0])
            cylinder(d1 = d_oel, d2 = d_oel + 2 * t_oelsenk + 0.2, h = t_oelsenk + 0.1, $fn = 32);
        // Augenbohrung: Senkung D19 auf der Armseite (z klein), Fase gegenueber
        translate([B[0], B[1], 0]) {
            cylinder(d = d_auge_b, h = 40, $fn = 64);
            translate([0, 0, z_arm0 - 0.01])
                cylinder(d1 = d_senk, d2 = d_auge_b, h = t_senk, $fn = 64);
            translate([0, 0, z_arm0 + t_auge - f_auge])
                cylinder(d1 = d_auge_b, d2 = d_auge_b + 2 * f_auge + 0.02, h = f_auge + 0.01, $fn = 64);
        }
        // kleines Loch D3
        translate([sqrt(r_loch * r_loch - dy_loch * dy_loch), -dy_loch, -1])
            cylinder(d = d_loch, h = 20, $fn = 32);
    }
}

hebel_2260041();
