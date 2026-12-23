// Signalhebel - Sworzen (Bolzen) 2200101, Zeichnung 220221
// D20 x 50, St 4
// Massstab 1:1, Masse in mm. Achse = X, Kopf bei X = 0.
$fn = 96;

d_kopf  = 20;   l_kopf = 3;     // Kopf D20, 3 dick
d       = 16;                   // Schaft 16 h9
l_ges   = 50;                   // Gesamtlaenge
f_kopf  = 0.5;                  // Fase 0,5 x 45 Grad an der Kopfaussenkante
f_ende  = 0.5;                  // Fase 0,5 / 60 Grad am Schaftende: 0,5 lang,
w_ende  = 30;                   // ... 30 Grad zur Achse (ANNAHME: 60 Grad als Kegelwinkel gelesen)
d_quer  = 4.2;                  // Querbohrung 4,2
x_quer  = l_kopf + 41;          // 41 +0,3 -0,1 von der Kopfauflage

module bolzen_2200101() {
    r_e = d / 2 - f_ende * tan(w_ende);
    difference() {
        rotate([0, 90, 0]) rotate_extrude() polygon([
            [0, 0], [d_kopf / 2 - f_kopf, 0], [d_kopf / 2, f_kopf], [d_kopf / 2, l_kopf], [d / 2, l_kopf],
            [d / 2, l_ges - f_ende], [r_e, l_ges], [0, l_ges]]);
        translate([x_quer, 0, 0]) rotate([90, 0, 0]) cylinder(d = d_quer, h = d + 2, center = true, $fn = 32);
    }
}

bolzen_2200101();
