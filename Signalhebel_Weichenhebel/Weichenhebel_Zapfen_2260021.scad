// Weichenhebel - Czop (Zapfen) 2260021, Zeichnung 226211
// Rundstahl D16 h9 x 22
// Kopf D16 x 11,25, Schaft D13 h9, Schaftende mit Fase 3 lang (Schweissfase, "3-45 Grad")
// Laengsbohrung D4 fuer Niet 4 x 28, am Schaftende kegelig auf D6 angesenkt
// Wie gezeichnet trifft die Fase an der Stirnseite direkt auf die Senkung D6 (scharfe Kante, keine Stirnflaeche);
// bei 3 Laenge hat die Fase damit 3,5 radial (etwa 49 statt 45 Grad)
// (Senkung laut Zeichnung erst nach dem Anschweissen an Hebel 2260041)
// Massstab 1:1, Masse in mm, Achse = Z, Schaftende unten
zapfen_d_kopf   = 16;
zapfen_l_kopf   = 11.25;
zapfen_d_schaft = 13;
zapfen_l_gesamt = 22;
zapfen_fase     = 3;      // Laenge der Fase; sie laeuft bis auf den Senkdurchmesser zapfen_d_senk
zapfen_r_kehle  = 1;      // Uebergang Schaft/Kopf (ANNAHME, nicht bemasst)
zapfen_d_bohr   = 4;
zapfen_d_senk   = 6;
zapfen_t_senk   = 1.5;    // Tiefe der Senkung (abgegriffen, nicht bemasst)

module zapfen_2260021() {
    $fn = 96;
    ls = zapfen_l_gesamt - zapfen_l_kopf;
    rs = zapfen_d_schaft / 2;
    rk = zapfen_r_kehle;
    difference() {
        union() {
            rotate_extrude()
                polygon([[0, 0], [zapfen_d_senk / 2, 0], [rs, zapfen_fase], [rs, ls],
                         [zapfen_d_kopf / 2, ls], [zapfen_d_kopf / 2, zapfen_l_gesamt],
                         [0, zapfen_l_gesamt]]);
            // Hohlkehle am Uebergang Schaft -> Kopf
            rotate_extrude()
                translate([rs - 0.01, ls - rk])
                    difference() {
                        square([rk + 0.01, rk + 0.01]);
                        translate([rk + 0.01, 0]) circle(r = rk, $fn = 32);
                    }
        }
        translate([0, 0, -0.01]) cylinder(d = zapfen_d_bohr, h = zapfen_l_gesamt + 0.02, $fn = 48);
        translate([0, 0, -0.01])
            cylinder(d1 = zapfen_d_senk + 0.02 * (zapfen_d_senk - zapfen_d_bohr) / zapfen_t_senk, d2 = zapfen_d_bohr,
                     h = zapfen_t_senk + 0.01, $fn = 48);
    }
}

zapfen_2260021();
