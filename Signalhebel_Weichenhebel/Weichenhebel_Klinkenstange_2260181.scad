// Weichenhebel - Pret zapadkowy (Klinkenstange) 2260181, Zeichnung 226251
// Flachstahl 75 x 25 x 360 bzw. aus Blech gebrannt, fertige Dicke 20 h9
// Gesamtlaenge 357, Bohrungsabstand 329, beide Enden gegabelt
// Massstab 1:1, Masse in mm
// X = Laengsrichtung (0 = Achse der linken Bohrung), Y = Hoehe (0 = Unterkante links),
// Z = Dicke (0..20)
$fn = 96;
dicke   = 20;
// --- linkes Ende ---
x_li    = -15;          // linkes Ende
h_li    = 26;           // Hoehe links (Gabel 7 + 12 + 7). Zeichnung nennt daneben auch "28"
schl_li = 12;           // Schlitzbreite der linken Gabel
zink_li = 7;            // Zinkendicke
r_fr_li = 95;           // Fraeserradius Schlitzgrund, Mitte 35 vor dem Ende
a_fr_li = 35;
d_bohr  = 13;           // Bohrungen D13 F8
nut_l   = 19;           // Quernut an der linken Bohrung, nur in der oberen Zinke: 19 lang
nut_b   = 4.5;          //   und 4,5 breit
// --- Mittelteil ---
x_st1   = 75;   h_st1 = 42;     // erste Stufe
x_st2   = 120;  h_top = 70;     // Block mit den Rasten
l_block = 95;
t_rast  = 11;                   // Rastentiefe
x_r1a   = 129;  x_r1b = 150.5;  // Rast 1 (21,5 breit)
x_r2a   = 179.5; x_r2b = 207;   // Rast 2 (27,5 breit); Zahn dazwischen 29
r_aus   = 14;                   // Ausrundung Block -> Stange
u_aus   = 2;                    // sie unterschneidet die rechte Blockflaeche um 2
// --- Unterkante ---
y_unt   = 12;           // bearbeitete Unterkante des Mittelteils, 45 lang (70 - 58)
l_fl    = 45;           // Laenge dieser Flaeche ab dem Bogenende
s_fl    = 1;            // die rohe Stange rechts davon liegt 1 hoeher (abgegriffen)
r_bog   = 16;           // Bogen am Uebergang, Scheitel 2 ueber der Unterkante
x_bog_e = 110;
// --- rechter Teil ---
h_st    = 18;           // rohe Stange 18 hoch (y = 13..31)
x_gab   = 265;          // ab hier 20 h11 hoch: oben und unten je 1 mehr als die 18 hohe Stange (y = 12..32)
s_gab   = 1;
x_bo_re = 329;
x_re    = 342;          // rechtes Ende (-15 + 357)
schl_re = 10;           // Schlitz der rechten Gabel, Zinken je 5
r_fr_re = 60;           // Fraeserradius Schlitzgrund, Mitte 32 hinter dem Ende
a_fr_re = 32;
// --- Fasen (in der Draufsicht) ---
f_zahn  = 7;            // mittlerer Zahn: beidseitig 7 x 7 angeschraegt, 6 bleiben stehen
f_kl    = 1;
f_gr    = 2;

y_st = y_unt + s_fl;                        // 13, Unterkante der rohen Stange
y_ob = y_st + h_st;                         // 31
xc   = x_bog_e - sqrt(r_bog * r_bog - pow(r_bog - 2, 2));   // Bogenmitte
yc   = y_unt + 2 - r_bog;                   // = -2
a0   = 180 - asin((0 - yc) / r_bog);        // Bogenanfang auf y = 0
a_aus = acos(-(r_aus - u_aus) / r_aus);     // Winkel, bei dem R14 wieder auf die Blockflaeche trifft
y_aus = y_ob + r_aus + r_aus * sin(a_aus);  // ... und die Hoehe dort
a1   = acos((x_bog_e - xc) / r_bog);        // Bogenende bei x = 110

profil = concat(
    [[x_li, 0]],
    [for (i = [0 : 24]) let (a = a0 + (a1 - a0) * i / 24) [xc + r_bog * cos(a), yc + r_bog * sin(a)]],
    [[x_bog_e + l_fl, y_unt], [x_bog_e + l_fl, y_st], [x_gab, y_st], [x_gab, y_st - s_gab], [x_re, y_st - s_gab], [x_re, y_ob + s_gab], [x_gab, y_ob + s_gab], [x_gab, y_ob]],
    // Ausrundung R14: beruehrt die Stangenoberkante und laeuft 2 hinter die Blockflaeche (Unterschnitt)
    [for (i = [0 : 24]) let (a = 270 - (270 - a_aus) * i / 24)
        [x_st2 + l_block - u_aus + r_aus + r_aus * cos(a), y_ob + r_aus + r_aus * sin(a)]],
    [[x_st2 + l_block, h_top],
     [x_r2b, h_top], [x_r2b, h_top - t_rast], [x_r2a, h_top - t_rast], [x_r2a, h_top],
     [x_r1b, h_top], [x_r1b, h_top - t_rast], [x_r1a, h_top - t_rast], [x_r1a, h_top],
     [x_st2, h_top], [x_st2, h_st1], [x_st1, h_st1], [x_st1, h_li], [x_li, h_li]]
);

// Fase an einer senkrechten (Y-parallelen) Kante: Keil in der XZ-Ebene
module kantenfase(x, y0, y1, f, richt) {
    // richt = +1: Flaeche zeigt nach +X, -1: nach -X
    for (z = [0, dicke])
        translate([x, y0, z]) rotate([-90, 0, 0])
            linear_extrude(y1 - y0)
                polygon([[richt * 0.01, (z == 0 ? 0.01 : -0.01)],
                         [-richt * f, 0], [0, (z == 0 ? -f : f)],
                         [richt * 0.01, (z == 0 ? -f : f)]]);
}

difference() {
    linear_extrude(dicke) polygon(profil);

    // linke Gabel: Schlitz 12, mit Scheibenfraeser R95 gefraest
    translate([x_li - a_fr_li, zink_li, dicke / 2]) rotate([-90, 0, 0])
        cylinder(r = r_fr_li, h = schl_li, $fn = 360);
    // linke Bohrung D13 mit Quernut 19 x 4,5
    translate([0, -1, dicke / 2]) rotate([-90, 0, 0]) cylinder(d = d_bohr, h = h_li + 2);
    // Quernut nur in der oberen Zinke (Hauptansicht: unten nur die Bohrung)
    translate([-nut_l / 2, zink_li + schl_li - 0.01, dicke / 2 - nut_b / 2]) cube([nut_l, zink_li + 1, nut_b]);

    // rechte Gabel: Schlitz 10, Fraeser R60
    translate([x_re + a_fr_re, y_st - s_gab + (20 - schl_re) / 2, dicke / 2]) rotate([-90, 0, 0])
        cylinder(r = r_fr_re, h = schl_re, $fn = 360);
    // rechte Bohrung D13
    translate([x_bo_re, y_st - s_gab - 1, dicke / 2]) rotate([-90, 0, 0]) cylinder(d = d_bohr, h = 22);

    // mittlerer Zahn: linke Flanke in der Draufsicht keilfoermig (7 / 6 / 7)
    for (z = [0, dicke])
        translate([x_r1b, h_top - t_rast, z]) rotate([-90, 0, 0])
            linear_extrude(t_rast + 1)
                polygon([[-0.01, (z == 0 ? 0.01 : -0.01)], [f_zahn, (z == 0 ? 0.01 : -0.01)],
                         [-0.01, (z == 0 ? -f_zahn : f_zahn)]]);
    // kleine Fasen an den senkrechten Kanten
    kantenfase(x_st1, h_li, h_st1 + 0.01, f_kl, -1);
    kantenfase(x_st2, h_st1, h_top + 0.01, f_kl, -1);
    kantenfase(x_r1a, h_top - t_rast, h_top + 0.01, f_gr, 1);
    // rechte Blockflaeche: die Fase laeuft bis in den Unterschnitt der Ausrundung R14 durch (bis zur Hoehe der
    // Bogenmitte), damit am Uebergang keine kleinen Ecken stehen bleiben
    kantenfase(x_st2 + l_block, y_ob + r_aus, h_top + 0.01, f_kl, 1);
}
