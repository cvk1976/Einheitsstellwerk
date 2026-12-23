// Weichenhebel - Os (Achse) 2260171, Zeichnung 226241
// Rundstahl D25 h9 x 136, beide Enden 1 mm gefast
// Querbohrung D6,3, 58 mm vom Ende, fuer Splint 6 x 50 (zusammen mit Ring 2260061 gebohrt)
// Kegelige Querbohrung fuer Kegelstift 6 x 55 (2260131), 12 mm vom selben Ende
//   (Kegel 1:50, wird zusammen mit Teil 2270061 bzw. 2200291 gebohrt; in der Zeichnung sichtbar kegelig)
//   Durchmesser so, dass der Stift (duennes Ende D6) mittig in der Achse sitzt: D6,3 auf D6,8
// Massstab 1:1, Masse in mm, Achse = Z, Ende mit den Bohrungen oben
$fn = 128;
d       = 25;
laenge  = 136;
fase    = 1;
d_spl   = 6.3;      // Masszahl in der Zeichnung (klein, als 6,3 gelesen)
a_spl   = 58;
d_stift = 6;        // Kegelstift: duennes Ende ...
l_stift = 55;       // ... und Laenge; der Stift sitzt mittig (ANNAHME)
a_kegel = 12;
kegel   = 1 / 50;

difference() {
    rotate_extrude()
        polygon([
            [0, 0], [d / 2 - fase, 0], [d / 2, fase],
            [d / 2, laenge - fase], [d / 2 - fase, laenge], [0, laenge]
        ]);
    translate([0, 0, laenge - a_spl]) rotate([0, 90, 0])
        cylinder(d = d_spl, h = d + 2, center = true, $fn = 48);
    translate([0, 0, laenge - a_kegel]) rotate([0, 90, 0])
        cylinder(d1 = d_stift + (l_stift - d - 2) / 2 * kegel, d2 = d_stift + (l_stift + d + 2) / 2 * kegel,
                 h = d + 2, center = true, $fn = 48);
}
