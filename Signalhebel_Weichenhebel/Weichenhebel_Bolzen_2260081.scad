// Weichenhebel - Sworzen (Bolzen) 2260081, Zeichnung 226221
// Rundstahl D20 h9 x 60
// Zapfen D16 h9 x 14,5 mit Fase 2/60 Grad und Querbohrung D4,9
//   (6 mm vor dem Bund, zusammen mit Ring 2260141 gebohrt)
// Bund D20 h9 x 24,5, danach Zapfen D16 h9 x 21
// Massstab 1:1, Masse in mm, Achse = Z, Zapfen mit Querbohrung unten
$fn = 96;
d_zapfen = 16;
d_bund   = 20;
l_z1     = 14.5;
l_bund   = 24.5;
l_gesamt = 60;
fase_l   = 2;                       // Fase 2 lang, 60 Grad zur Stirnflaeche
fase_r   = fase_l / tan(60);        // radialer Anteil
d_quer   = 4.9;
a_quer   = 6;                       // vom Bund

difference() {
    rotate_extrude()
        polygon([
            [0, 0],
            [d_zapfen / 2 - fase_r, 0],
            [d_zapfen / 2, fase_l],
            [d_zapfen / 2, l_z1],
            [d_bund / 2, l_z1],
            [d_bund / 2, l_z1 + l_bund],
            [d_zapfen / 2, l_z1 + l_bund],
            [d_zapfen / 2, l_gesamt],
            [0, l_gesamt]
        ]);
    translate([0, 0, l_z1 - a_quer]) rotate([0, 90, 0])
        cylinder(d = d_quer, h = d_bund + 2, center = true, $fn = 48);
}
