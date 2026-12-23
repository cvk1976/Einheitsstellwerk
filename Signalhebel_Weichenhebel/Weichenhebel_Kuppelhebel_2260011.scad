// Weichenhebel - Dzwigienka sprzegajaca (Kuppelhebel) 2260011, Zeichnung 226211
// Schweissgruppe aus:
//   2260041 Hebel
//   2260021 Zapfen, in das Auge des Hebels geschweisst
//   2260031 Gleitrolle, laeuft auf dem Zapfenkopf
//   2260051 Scheibe, haelt die Rolle
//   Niet 4 x 28 (Normteil, hier nur vereinfacht dargestellt)
// Massstab 1:1, Masse in mm, Koordinaten wie bei 2260041
use <Weichenhebel_Hebel_2260041.scad>
use <Weichenhebel_Zapfen_2260021.scad>
use <Weichenhebel_Gleitrolle_2260031.scad>
use <Weichenhebel_Scheibe_2260051.scad>

mit_niet   = true;
w_oelloch  = 45;        // Oelbohrung der Rolle zeigt in der gezeichneten Lage nach rechts oben (etwa 45 Grad)

// Lage des Auges (wie in 2260041)
r_auge_m = 69.5;
dy_auge  = 39.5;
auge     = [sqrt(r_auge_m * r_auge_m - dy_auge * dy_auge), -dy_auge];
t_auge   = 10;          // Dicke des Auges (wie in 2260041)
z_auge0  = 1;           // Augenflaeche auf der Schweissseite (Senkung D19)
z_auge1  = z_auge0 + t_auge;   // Augenflaeche auf der Rollenseite
l_schaft = 22 - 11.25;  // Schaftlaenge des Zapfens (10,75)
l_kopf   = 11.25;
// Der Zapfen sitzt mit dem Schaftende buendig in der Schweissseite des Auges (Draufsicht der Zeichnung).
// Sein Bund steht damit 0,75 ueber der Augenflaeche, so dass die Rolle das Auge nicht beruehrt.
z_bund   = z_auge0 + l_schaft;
t_senk_n = 1.5;         // Tiefe der Nietsenkung im Zapfen (wie in 2260021)

spiel_rolle = 0.1;      // Spiel der Rolle (Bohrung und seitlich), damit sie im STL ein eigener Koerper bleibt

hebel_2260041();
translate([auge[0], auge[1], 0]) {
    translate([0, 0, z_auge0]) zapfen_2260021();
    // Schweissnaht: fuellt die Senkung D19 zwischen Auge und Zapfenende
    difference() {
        union() {
            translate([0, 0, z_auge0]) cylinder(d1 = 19.2, d2 = 13.2, h = 3, $fn = 64);
            translate([0, 0, z_auge0]) cylinder(d = 13.2, h = 4, $fn = 64);
        }
        translate([0, 0, 0]) cylinder(d = 4, h = 20, $fn = 48);
        translate([0, 0, z_auge0 - 0.01]) cylinder(d1 = 6, d2 = 4, h = t_senk_n, $fn = 48);   // Senkung fuer den Niet
    }
    // Rolle auf dem Zapfenkopf, Einsenkung nach aussen
    translate([0, 0, z_bund + spiel_rolle]) rotate([0, 0, w_oelloch - 90])
        difference() {
            gleitrolle_2260031();
            translate([0, 0, -1]) cylinder(d = 16 + 2 * spiel_rolle, h = 20, $fn = 128);
        }
    // Scheibe auf der Stirn des Zapfenkopfes
    translate([0, 0, z_bund + l_kopf]) scheibe_2260051();
    // Niet (vereinfacht): Schaft D4 mit Senkkoepfen im Zapfenende und in der Scheibe
    if (mit_niet) {
        translate([0, 0, z_auge0 + 0.5]) cylinder(d = 4.2, h = z_bund + l_kopf + 1 - z_auge0 - 0.5, $fn = 32);
        translate([0, 0, z_bund + l_kopf - 0.05]) cylinder(d1 = 4.1, d2 = 8.2, h = 2.05, $fn = 32);
        translate([0, 0, z_auge0]) cylinder(d1 = 6.2, d2 = 4.1, h = t_senk_n + 0.05, $fn = 32);
    }
}
