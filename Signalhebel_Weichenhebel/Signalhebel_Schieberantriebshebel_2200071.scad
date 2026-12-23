// Signalhebel - Dzwigienka napedu suwaka (Schieberantriebshebel) 2200071, Zeichnung 220221
// Schmiedeteil St 2: Platte 12 dick mit Nabe, oberem Auge und Fuehrungsauge am linken Arm
// Massstab 1:1, Masse in mm
//
// Ansichten der Zeichnung: oben links = Vorderansicht, darunter = Draufsicht, rechts = Ansicht von links.
// Lage: Vorderansicht = Blick auf +Z (von vorn). Ursprung in der Nabenmitte, X nach rechts, Y nach oben,
// Platte von Z = 0 (Rueckseite) bis 12 (Vorderseite). Die Nabe steht nach hinten (-Z) vor,
// das Fuehrungsauge nach vorn (+Z).
// Der Zapfen 2200061 (im oberen Auge eingeschweisst) ist ein eigenes Teil und hier nicht enthalten.
$fn = 96;

t_platte  = 12;         // Plattendicke
// --- Nabe ---
d_nabe    = 50;         // Nabe D50
d_nabe_b  = 25;         // Bohrung 25 G7
h_nabe_o  = 24;         // Nabe steht 24 hinter die Platte vor (nach -Z)
h_nabe_u  = 1;          // ... und 1 auf der Vorderseite; zusammen 37 -0,2
// --- oberes Auge ---
a_auge    = 160;        // Achsabstand 160 +-0,1
x_auge    = -34;        // Auge 34 links der Nabenmitte
y_auge    = sqrt(a_auge * a_auge - x_auge * x_auge);
d_auge    = 36;         // Auge D36
d_auge_b  = 20;         // Bohrung 20 N7 fuer den Zapfen 2200061
t_senk    = 4;          // Schweissfase auf der Vorderseite: 4 tief (der Zapfen steht nach hinten)
r_senk    = 3;          // ... radial 3, also D26 an der Flaeche (in der Draufsicht abgegriffen: 26,2)
f_auge    = 0.4;        // kleine Ansenkung 0,4 x 45 Grad an der Bohrungskante auf der Rueckseite (Mass 0,4)
// --- linker Arm mit Fuehrungsauge ---
x_ende    = -105;       // linke Stirnflaeche des Fuehrungsauges 105 +-0,1 links der Nabenmitte
l_fauge   = 35;         // Fuehrungsauge 35 h11 lang, Achse parallel zum Arm
d_fauge   = 36;         // Aussendurchmesser 36
d_fauge_b = 20;         // Bohrung 20 F8
z_fauge   = -(h_nabe_u + 6);   // Achse 6 vor der vorderen Nabenstirnflaeche (Mass 6 in Draufsicht und Seitenansicht), also 7 vor der Platte
l_ueberl  = 15;         // die Platte greift 15 ueber das Fuehrungsauge
h_arm_l   = 50;         // Armhoehe am linken Plattenende
h_arm_n   = 58;         // ... an der Nabenmitte (29 + 29)
l_fenster = 21;         // Durchbruch neben dem Fuehrungsauge: 21 lang
h_fenster = 26;         // ... 26 hoch (roh)
r_fenster = 2;          // Eckenrundung des Durchbruchs (ANNAHME)
r_kehle   = 6;          // Ausrundung zwischen linkem Arm und oberem Arm
r_bogen   = 54;         // Bogen R54 unten rechts, laeuft in den Nabenkreis ein
// --- Gewindeloch M8x1 in der Nabe ---
d_gew     = 7;          // als glattes Kernloch modelliert
w_gew     = 35;         // 35 Grad ueber der Armachse
z_gew     = 12;         // 12 von der hinteren Nabenstirnflaeche

x_platte = x_ende + l_fauge - l_ueberl;         // linkes Plattenende
// Unterkante des linken Arms und Bogen R54
uk_u = [-x_platte, -(h_arm_n - h_arm_l) / 2] / norm([-x_platte, -(h_arm_n - h_arm_l) / 2]);
uk_n = [-uk_u[1], uk_u[0]];
c0   = [0, -h_arm_n / 2] * uk_n + r_bogen;
C2   = c0 * uk_n - sqrt(pow(r_bogen - d_nabe / 2, 2) - c0 * c0) * uk_u;     // Mitte des Bogens R54
T1   = C2 - r_bogen * uk_n;                     // Uebergang Unterkante -> Bogen
T2   = C2 * (1 - r_bogen / norm(C2));           // Uebergang Bogen -> Nabenkreis

module umriss_2d() {
    offset(r = -r_kehle) offset(r = r_kehle) {
        hull() { circle(d = d_nabe); translate([x_auge, y_auge]) circle(d = d_auge); }
        polygon([[x_platte, h_arm_l / 2], [0, h_arm_n / 2], [0, 0], [T1[0], 0], T1, [x_platte, -h_arm_l / 2]]);
        intersection() {
            translate(C2) circle(r = r_bogen, $fn = 360);
            polygon([[T1[0], 0], [T2[0], 0], [T2[0], -60], [T1[0], -60]]);
        }
    }
}

// in sich gebaut mit der Nabe nach +Z, am Ende gespiegelt (siehe hebel_2200071)
module hebel_roh() {
    difference() {
        union() {
            linear_extrude(t_platte) umriss_2d();
            translate([0, 0, -h_nabe_u]) cylinder(d = d_nabe, h = h_nabe_u + t_platte + h_nabe_o);
            translate([x_ende, 0, z_fauge]) rotate([0, 90, 0]) cylinder(d = d_fauge, h = l_fauge);
        }
        // Nabenbohrung
        translate([0, 0, -5]) cylinder(d = d_nabe_b, h = 60);
        // oberes Auge mit Schweissfase
        translate([x_auge, y_auge, -1]) cylinder(d = d_auge_b, h = t_platte + 2);
        translate([x_auge, y_auge, -0.01]) cylinder(d1 = d_auge_b + 2 * r_senk, d2 = d_auge_b, h = t_senk);
        translate([x_auge, y_auge, t_platte - f_auge]) cylinder(d1 = d_auge_b, d2 = d_auge_b + 2 * f_auge + 0.02, h = f_auge + 0.01);
        // Fuehrungsauge
        translate([x_ende - 1, 0, z_fauge]) rotate([0, 90, 0]) cylinder(d = d_fauge_b, h = l_fauge + 1.5);
        // Durchbruch in der Platte
        translate([x_ende + l_fauge, 0, -1]) linear_extrude(t_platte + 2)
            translate([0, -h_fenster / 2]) offset(r = r_fenster) offset(delta = -r_fenster) square([l_fenster, h_fenster]);
        // Gewindeloch M8x1
        translate([0, 0, t_platte + h_nabe_o - z_gew]) rotate([0, 0, 180 - w_gew]) rotate([0, 90, 0])
            cylinder(d = d_gew, h = d_nabe, $fn = 32);
    }
}

module hebel_2200071() {
    translate([0, 0, t_platte]) mirror([0, 0, 1]) hebel_roh();
}

hebel_2200071();
