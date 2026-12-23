// Weichenhebel - Kolek stozkowy (Kegelstift) 2260131, Zeichnung 226231
// Kegelstift 6 x 55 PN/H-85020 (Kegel 1:50, Nennmass = duennes Ende)
// Querbohrung D2, 2,1 mm vom Ende
// Die Querbohrung sitzt am duennen Ende: in der Zeichnung ist der Stift dort etwa 5,5 und am anderen Ende etwa 7 dick
// Massstab 1:1, Masse in mm, Achse = Z, duennes Ende unten
$fn = 64;
d_klein = 6;
laenge  = 55;
kegel   = 1 / 50;
d_gross = d_klein + laenge * kegel;   // 7,1
kuppe   = 0.6;                        // gerundete Enden (als Fase angenaehert)
d_quer  = 2;
a_quer  = 2.1;                        // Abstand Bohrungsmitte vom Ende

function d_bei(z) = d_klein + z * kegel;

difference() {
    union() {
        cylinder(d1 = d_klein - 2 * kuppe, d2 = d_bei(kuppe), h = kuppe);
        translate([0, 0, kuppe])
            cylinder(d1 = d_bei(kuppe), d2 = d_bei(laenge - kuppe), h = laenge - 2 * kuppe);
        translate([0, 0, laenge - kuppe])
            cylinder(d1 = d_bei(laenge - kuppe), d2 = d_gross - 2 * kuppe, h = kuppe);
    }
    translate([0, 0, a_quer]) rotate([0, 90, 0])
        cylinder(d = d_quer, h = d_gross + 2, center = true, $fn = 32);
}
