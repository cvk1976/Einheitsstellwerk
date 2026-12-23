// Signalhebel - Dzwigienka napedna poprzeczki (Antriebshebel) 2200291, Zeichnung 220261
// Schmiedeteil St2: Nabe D45 x 32 mit Bohrung 25 G7, daran nach unten ein Arm mit Auge (Bohrung 25 F8, 116 tiefer)
// und nach links oben ein Arm mit rechteckigem Rahmen (Fenster 58 x 23 F8)
// Massstab 1:1, Masse in mm
// X/Y wie in der Vorderansicht (Ursprung = Nabenmitte, Y nach oben), Z zum Betrachter,
// z = 0 ist die vordere Stirnflaeche der Nabe (in der Seitenansicht rechts)
$fn = 96;

// --- Nabe ---
d_nabe   = 45;
l_nabe   = 32;          // 32 -0,2
r_nabe   = 2;           // Kanten der Nabe leicht gerundet (abgegriffen, nicht bemasst)
d_bohr_n = 25;          // 25 G7
d_stift  = 6;           // Kegelstift 6 x 55 (duennes Ende D6, Kegel 1:50), mit Teil 2200121 gebohrt
l_stift  = 55;          // der Stift sitzt mittig in der Nabe (ANNAHME): Bohrung D6,1 auf D7,0
z_stift  = 11;          // 11 von der hinteren Stirnflaeche
// --- unterer Arm mit Auge ---
a_auge   = 116;         // Abstand der Bohrungen 116 +-0,1
r_auge   = 20;          // Auge: R20 um die Bohrung (20 bis Unterkante) und R20 um einen Punkt 7 darueber
v_auge   = 7;
d_bohr_a = 25;          // 25 F8
t_arm_u  = 9;           // Armdicke 9, vorn buendig mit der Nabe
t_auge   = 12.8;        // Auge 12,8 dick, steht nach vorn ueber
d_loch   = 3.5;         // zwei kleine Bohrungen (D abgegriffen / unsicher gelesen: 3,5)
x_loch   = 6;           // je 6 neben der Mitte
r_loch   = 23;          // auf Radius 23 um die untere Bohrung
// --- Rahmen ---
r_p1     = 188.5;       // Punkt P des Rahmens: 188,5 von der Nabenmitte ...
r_p2     = 238;         // ... und 238 von der unteren Bohrung
l_pq     = 34;          // zweiter Achspunkt Q: 34 weiter auf der Rahmenachse,
x_pq     = 21;          //   waagerecht gemessen 21 links von P
l_fen    = 58;          // Fenster 58 lang (je 12 ueber P und Q hinaus)
b_fen    = 23;          // 23 F8
l_rahm   = 83;
b_rahm   = 45;          // Laengswaende 11
r_rahm   = 10;          // Aussenecken R10
t_rahm   = 11;          // Rahmen 11 -0,1 dick
z_arm_o  = 6.5;         // oberer Arm beginnt 6,5 hinter... von der hinteren Stirnflaeche der Nabe
t_arm_o  = 9;           // und ist 9 dick; der Rahmen liegt mittig dazu
d_oel    = 3;           // Bohrung D3 durch die linke Laengswand, auf P gerichtet
t_senk   = 2;           // aussen 90 Grad angesenkt, 2 tief
// --- oberer Arm ---
h_arm_o  = 3;           // Oberkante beginnt am Rahmen 3 ueber P
b_arm_o  = 29;          // Unterkante beginnt 29 tiefer

// Punkt P aus den beiden Radien
py = (r_p2 * r_p2 - r_p1 * r_p1 - a_auge * a_auge) / (2 * a_auge);
P  = [-sqrt(r_p1 * r_p1 - py * py), py];
w_r = acos(x_pq / l_pq);                    // Neigung der Rahmenachse
u  = [-cos(w_r), sin(w_r)];                 // Achsrichtung von P nach Q (nach links oben)
n  = [u[1], -u[0]];                         // quer dazu, zur Nabe hin (rechts oben)
Q  = P + l_pq * u;
M  = (P + Q) / 2;                           // Mitte von Fenster und Rahmen

// Tangentenpunkt von einem Punkt e an den Kreis r um den Ursprung (s = +1 / -1 waehlt die Seite)
function tang(e, r, s) = let (d = norm(e), a = r * r / d, h = r * sqrt(d * d - r * r) / d, eh = e / d)
    a * eh + s * h * [-eh[1], eh[0]];

module rahmen_2d() {
    translate(M) rotate(atan2(u[1], u[0])) offset(r = r_rahm) square([l_rahm - 2 * r_rahm, b_rahm - 2 * r_rahm], center = true);
}
module fenster_2d() {
    translate(M) rotate(atan2(u[1], u[0])) square([l_fen, b_fen], center = true);
}
// Schnittpunkt der Waagerechten y mit dem Rahmenumriss auf der Seite zur Nabe (geradlinige Kanten)
function x_rahm_r(y) = let (e = M - l_rahm / 2 * u,                       // Mitte der unteren Schmalseite
                           xs = e[0] + (y - e[1]) * n[0] / n[1],          // auf der Schmalseite
                           g = M + b_rahm / 2 * n,                        // Punkt auf der rechten Laengsseite
                           xl = g[0] + (y - g[1]) * u[0] / u[1])
    min(xs, xl) ;

module arm_oben_2d() {
    A = [x_rahm_r(P[1] + h_arm_o) - 1, P[1] + h_arm_o];
    B = [x_rahm_r(P[1] + h_arm_o - b_arm_o) - 1, P[1] + h_arm_o - b_arm_o];
    polygon([A, tang(A, d_nabe / 2, -1), tang(B, d_nabe / 2, 1), B, M]);
}
module arm_unten_2d() {
    // nur unterhalb der Nabenmitte, damit die gerundete Nabenkante oben frei bleibt
    intersection() {
        hull() { circle(d = d_nabe); translate([0, -a_auge + v_auge]) circle(r = r_auge); }
        translate([-d_nabe, -2 * a_auge]) square([2 * d_nabe, 2 * a_auge]);
    }
}
// Nabe mit gerundeten Kanten an beiden Stirnseiten
module nabe() {
    rotate_extrude() hull() {
        translate([0, -l_nabe]) square([d_nabe / 2 - r_nabe, l_nabe]);
        for (z = [-l_nabe + r_nabe, -r_nabe]) translate([d_nabe / 2 - r_nabe, z]) circle(r = r_nabe, $fn = 24);
    }
}
module auge_2d() {
    hull() { translate([0, -a_auge + v_auge]) circle(r = r_auge); translate([0, -a_auge]) circle(r = r_auge); }
}

module antriebshebel_2200291() {
    z_ao = -l_nabe + z_arm_o;                                   // Rueckseite des oberen Arms
    z_ra = z_ao - (t_rahm - t_arm_o) / 2;                       // Rueckseite des Rahmens
    difference() {
        union() {
            nabe();
            translate([0, 0, -t_arm_u]) linear_extrude(t_arm_u) arm_unten_2d();
            translate([0, 0, -t_arm_u]) linear_extrude(t_auge) auge_2d();
            translate([0, 0, z_ao]) linear_extrude(t_arm_o) arm_oben_2d();
            translate([0, 0, z_ra]) linear_extrude(t_rahm) rahmen_2d();
        }
        translate([0, 0, -l_nabe - 1]) cylinder(d = d_bohr_n, h = l_nabe + 2);
        translate([0, -a_auge, -t_arm_u - 1]) cylinder(d = d_bohr_a, h = t_auge + 2);
        translate([0, 0, z_ra - 1]) linear_extrude(t_rahm + 2) fenster_2d();
        // Kegelstiftbohrung senkrecht durch die Nabe, kegelig 1:50
        translate([0, 0, -l_nabe + z_stift]) rotate([90, 0, 0]) cylinder(d1 = d_stift + (l_stift - d_nabe - 2) / 2 / 50, d2 = d_stift + (l_stift + d_nabe + 2) / 2 / 50, h = d_nabe + 2, center = true, $fn = 48);
        // zwei kleine Bohrungen im Auge
        for (s = [-1, 1]) translate([s * x_loch, -a_auge + sqrt(r_loch * r_loch - x_loch * x_loch), -t_arm_u - 1])
            cylinder(d = d_loch, h = t_auge + 2, $fn = 32);
        // Bohrung D3 durch die linke Laengswand des Rahmens, aussen angesenkt
        translate([P[0], P[1], z_ra + t_rahm / 2]) rotate([0, 0, atan2(-n[1], -n[0])]) rotate([0, 90, 0]) {
            cylinder(d = d_oel, h = b_rahm / 2 + 1, $fn = 32);
            translate([0, 0, b_rahm / 2 - t_senk]) cylinder(d1 = d_oel, d2 = d_oel + 2 * t_senk + 0.02, h = t_senk + 0.01, $fn = 32);
        }
    }
}

antriebshebel_2200291();
echo(P = P, Q = Q, winkel = w_r);
