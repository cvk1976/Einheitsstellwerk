// Weichenhebel - Podkladka (Scheibe) 2260051, Zeichnung 226211
// Rundstahl D25 h11 x 2, Bohrung D4 mit 90-Grad-Senkung auf D8
// Massstab 1:1, Masse in mm
scheibe_d_aussen = 25;
scheibe_dicke    = 2;
scheibe_d_loch   = 4;
scheibe_d_senk   = 8;      // Senkung 90 Grad -> geht ueber die ganze Dicke

module scheibe_2260051() {
    $fn = 96;
    t = (scheibe_d_senk - scheibe_d_loch) / 2;
    difference() {
        cylinder(d = scheibe_d_aussen, h = scheibe_dicke);
        translate([0, 0, -0.01]) cylinder(d = scheibe_d_loch, h = scheibe_dicke + 0.02);
        translate([0, 0, scheibe_dicke - t])
            cylinder(d1 = scheibe_d_loch, d2 = scheibe_d_senk + 0.02, h = t + 0.01);
    }
}

scheibe_2260051();
