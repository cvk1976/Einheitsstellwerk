// Signalhebel - Sruba sprezyny (Federschraube) 2200221, Zeichnung 220241
// Schmiedeteil: Auge D23 x 18 mit Bohrung D13,2, Schaft M10,
// 60 mm von Augenmitte bis zum Ende des zylindrischen Schafts (dahinter die Kuppe), Gewinde 45 lang
// Drei Querbohrungen D2,1 bei 37 / 42 / 47 mm, Achsen parallel zur Augenachse
// Schaft M10 (Regelgewinde, Steigung 1,5), Gewinde 45 lang bis zum Schaftende, mit Auslauf zum Auge hin
// Aufbau wie Weichenhebel_Spannschraube_2260111
// Massstab 1:1, Masse in mm
// Augenachse = Z, Schaft entlang +X
$fn = 96;
d_auge    = 23;
b_auge    = 18;     // 18 -0,1
d_bohr    = 13.2;
r_kante   = 3;      // gerundete Schmiedekanten am Auge (abgegriffen, nicht bemasst)
r_ueberg  = 1;      // kleine Ausrundung zwischen Schaft und Auge, rundum glatt (abgegriffen, nicht bemasst)
d_schaft  = 10;
l_schaft  = 60;     // ab Augenmitte bis zum Ende des Zylinders (Masslinien 60 und 25 enden dort)
l_gewinde = 45;     // Gewindelaenge, bis zum Ende des Zylinders
p_gewinde = 1.5;    // M10 Regelgewinde (Zeichnung nennt nur M10)
t_gewinde = 5 / 8 * sqrt(3) / 2 * p_gewinde;   // Gewindetiefe 0,812 (Kern-D 8,376)
kuppe     = 2;      // Linsenkuppe, steht ueber die 60 hinaus (abgegriffen)
d_quer    = 2.1;
x_quer    = [37, 42, 47];   // 37, dann zweimal 5

module auge() {
    rotate_extrude()
        translate([0, -b_auge / 2])
            hull() {
                square([d_bohr / 2 + 0.5, b_auge]);
                translate([d_auge / 2 - r_kante, r_kante]) circle(r = r_kante, $fn = 24);
                translate([d_auge / 2 - r_kante, b_auge - r_kante]) circle(r = r_kante, $fn = 24);
            }
}

// Gewindeprofil (ISO, 60 Grad): u = Lage innerhalb einer Steigung (0..1), Ergebnis 0 (Spitze) .. 1 (Grund)
function gew_prof(u) = let (v = u - floor(u))
    v < 1 / 16 ? 0 : v < 6 / 16 ? (v - 1 / 16) / (5 / 16) : v < 10 / 16 ? 1 : v < 15 / 16 ? (15 / 16 - v) / (5 / 16) : 0;
r_kup = (pow(d_schaft / 2, 2) + kuppe * kuppe) / (2 * kuppe);     // Kugelradius der Linsenkuppe
// --- Ausrundung zwischen Schaft und Auge ---
// Eine Kugel mit r_ueberg, die rundum am Schaft und am (kantengerundeten) Auge anliegt, gibt die Hohlkehle.
// w = Winkel um die Schaftachse (0 = in der Augenebene, 90 = zur Augenstirnflaeche hin)
rs_u = d_schaft / 2 + r_ueberg;                 // Abstand der Kugelmitte von der Schaftachse
ra_k = d_auge / 2 - r_kante;                    // Kern des Auges ohne Kantenrundung: Radius ...
ha_k = b_auge / 2 - r_kante;                    // ... und halbe Hoehe
function ue_dz(w) = max(rs_u * abs(sin(w)) - ha_k, 0);
function ue_q(w)  = ra_k + sqrt(pow(r_kante + r_ueberg, 2) - pow(ue_dz(w), 2));
function ue_xc(w) = sqrt(pow(ue_q(w), 2) - pow(rs_u * cos(w), 2));                 // Kugelmitte: hier beruehrt sie den Schaft
function ue_xt(w) = ue_xc(w) - r_ueberg / (r_kante + r_ueberg) * (ue_q(w) - ra_k) * ue_xc(w) / ue_q(w);   // hier das Auge
function r_kehle(x, w) = x >= ue_xc(w) ? d_schaft / 2
    : rs_u - sqrt(pow(r_ueberg, 2) - pow(max(x, ue_xt(w)) - ue_xc(w), 2));

// Radius des Schafts an der Stelle x unter dem Winkel w (Hohlkehle am Auge, Gewinde mit Auslauf, Kuppe)
function r_schaft(x, w) = let (
    x0   = l_schaft - l_gewinde,
    tief = x <= x0 ? 0 : t_gewinde * min(1, (x - x0) / p_gewinde) * gew_prof((x - x0) / p_gewinde - w / 360),
    rk   = x <= l_schaft ? d_schaft / 2 : sqrt(max(0, r_kup * r_kup - pow(x - l_schaft + r_kup - kuppe, 2))))
    x < x0 - 1 ? r_kehle(x, w) : min(d_schaft / 2 - tief, rk);

// Schaft als ein Koerper (entlang +Z aufgebaut, wird dann in die X-Richtung gedreht)
module schaft() {
    nw = 72;                                    // Teilung am Umfang
    xg = l_schaft - l_gewinde - 1;              // ab hier feine Teilung fuer das Gewinde
    x1 = l_schaft + kuppe - 0.02;
    ng = ceil((x1 - xg) / (p_gewinde / 16));
    zs = concat([d_bohr / 2 + 1.4],
                [for (x = [d_auge / 2 - 2 : 0.05 : d_auge / 2 + r_ueberg + 0.5]) x],
                [for (k = [0 : ng]) xg + (x1 - xg) * k / ng]);
    nz = len(zs) - 1;
    pts = concat(
        [for (k = [0 : nz]) for (i = [0 : nw - 1]) let (w = 360 * i / nw, r = r_schaft(zs[k], w))
            [r * cos(w), r * sin(w), zs[k]]],
        [[0, 0, zs[0]], [0, 0, l_schaft + kuppe]]);
    c0 = (nz + 1) * nw;  c1 = c0 + 1;
    seiten = [for (k = [0 : nz - 1]) for (i = [0 : nw - 1]) for (t = [0, 1])
        t == 0 ? [k * nw + i, k * nw + (i + 1) % nw, (k + 1) * nw + (i + 1) % nw]
               : [k * nw + i, (k + 1) * nw + (i + 1) % nw, (k + 1) * nw + i]];
    boden  = [for (i = [0 : nw - 1]) [c0, (i + 1) % nw, i]];
    deckel = [for (i = [0 : nw - 1]) [c1, nz * nw + i, nz * nw + (i + 1) % nw]];
    // nach der Drehung zeigt w = 0 nach -Z; die Kehle ist aber auf w = 0 in der Augenebene (Y) bezogen
    rotate([0, 90, 0]) rotate([0, 0, 90]) polyhedron(pts, concat(seiten, boden, deckel), convexity = 10);
}

difference() {
    union() { auge(); schaft(); }
    cylinder(d = d_bohr, h = b_auge + 2, center = true);
    for (x = x_quer) translate([x, 0, 0])      // parallel zur Augenachse (in der Ansicht auf das Auge als Kreise sichtbar)
        cylinder(d = d_quer, h = d_schaft + 2, center = true, $fn = 32);
}
