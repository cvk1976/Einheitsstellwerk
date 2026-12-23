// Weichenhebel - Uszko (Oese) 2260201, Zeichnung 226251
// Flachstahl 22 x 15 x 53,5
// Kopf 22 x 15 x 33,5 mit Querbohrung D11 (23,5 vor dem Absatz),
// Zapfen D13 h9 x 20, am Zapfenende des Kopfes ist eine Kante auf 8 Laenge schraeg weggeschnitten
// (Dreieck 6 x 10 in der Stirnansicht, siehe kl_hoch)
// Massstab 1:1, Masse in mm
// X = Laengsachse, Y = Dicke (15), Z = Hoehe (22)
$fn = 96;
hoehe    = 22;
dicke    = 15;
l_gesamt = 53.5;
l_zapfen = 20;
d_zapfen = 13;
d_loch   = 11;
a_loch   = 23.5;    // Bohrungsmitte bis Absatz
// Schraeger Ausschnitt (dreieckiger Querschnitt)
kl_lang  = 8;       // in X, bis zum Absatz
kl_tief  = 6;       // in Y, an der Oberseite von der Vorderkante aus
kl_hoch  = 10;      // in Z, an der Vorderseite von der Oberkante aus. Die Masszahl liest sich wie "15",
                    // gezeichnet sind aber 10 (Ansicht mit der Bohrung: endet knapp vor der Mittellinie)
                    // bzw. etwa 9,5 (Stirnansicht); 10 abgegriffen

l_kopf = l_gesamt - l_zapfen;

difference() {
    union() {
        cube([l_kopf, dicke, hoehe]);
        translate([l_kopf, dicke / 2, hoehe / 2]) rotate([0, 90, 0])
            cylinder(d = d_zapfen, h = l_zapfen);
    }
    translate([l_kopf - a_loch, -1, hoehe / 2]) rotate([-90, 0, 0])
        cylinder(d = d_loch, h = dicke + 2);
    // Dreieck in der Y-Z-Ebene: Ecke oben vorn, kl_tief in die Dicke, kl_hoch nach unten
    translate([l_kopf - kl_lang, 0, 0]) rotate([90, 0, 90]) linear_extrude(kl_lang)
        polygon([[-1, hoehe + 1], [-1, hoehe - kl_hoch - kl_hoch / kl_tief], [kl_tief + kl_tief / kl_hoch, hoehe + 1]]);
}
