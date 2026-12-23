// Signalhebel - Os tarczy (Scheibenachse) 2200281, Zeichnung 220251
// gezogener Stahl D28 h9 (h8), 109 lang
// - Sackbohrung D5,9 x 10 bei 5 vom linken Ende, von unten, fuer den Kerbstift 6 h11 x 16 (Normteil)
// - Querbohrung D6 bei 6,5 vom rechten Ende fuer den Splint 6 x 60 (wird mit dem Bock 2200261 gebohrt),
//   in der Stirnansicht 38 Grad gegen die Senkrechte gedreht
// - Schmiernut 3 breit, 1,5 tief: schraeg umlaufender Ring, oben 25 + 60 und unten 25 vom rechten Ende
//   Nutwaende senkrecht zur Wellenoberflaeche
// Massstab 1:1, Masse in mm, Achse = X (linkes Ende bei 0), Z nach oben, Vorderansicht von -Y
$fn = 128;

d_achse  = 28;
l_achse  = 109;
// Stiftbohrung
d_stift  = 5.9;
x_stift  = 5;
t_stift  = 10;
// Splintbohrung
d_splint = 6;
s_splint = 6.5;         // vom rechten Ende
w_splint = 38;          // Drehung um die Achse; das untere Ende der Bohrung zeigt nach vorn
// Schmiernut
b_nut    = 3;
t_nut    = 1.5;
s_nut    = 25;          // Nut erreicht die Unterseite 25 vom rechten Ende ...
l_nut    = 60;          // ... und die Oberseite 60 weiter links
w_nut    = -24;         // Drehung der Nutebene um die Achse (aus der Linsenform in der Vorderansicht abgegriffen)

R  = d_achse / 2;
x2 = l_achse - s_nut;   // unten
x1 = x2 - l_nut;        // oben

// Mittellinie der Nut = Schnitt der Welle mit einer schraegen Ebene durch (x1, 0, R) und (x2, 0, -R);
// w = Winkel um die Achse, von +Z nach +Y gezaehlt
function nut_x(w)  = (x1 + x2) / 2 - l_nut / 2 * cos(w - w_nut) / cos(w_nut);
function nut_dx(w) = l_nut / 2 * sin(w - w_nut) / cos(w_nut) / R;          // Steigung dx/ds auf der abgewickelten Oberflaeche
// Nut mit Waenden senkrecht zur Wellenoberflaeche (radial), b_nut breit quer zur Nutrichtung gemessen
module schmiernut() {
    n  = 360;
    ri = R - t_nut;  ra = R + 1;
    function rand(w, s) = let (m = nut_dx(w), q = sqrt(1 + m * m), ww = w - s * b_nut / 2 * m / q / R * 180 / PI,
                               x = nut_x(w) + s * b_nut / 2 / q) [x, ww];
    function pkt(p, r) = [p[0], r * sin(p[1]), r * cos(p[1])];
    pts = [for (i = [0 : n - 1]) let (w = 360 * i / n, a = rand(w, -1), b = rand(w, 1))
              each [pkt(a, ri), pkt(a, ra), pkt(b, ra), pkt(b, ri)]];
    fl = [for (i = [0 : n - 1]) let (j = (i + 1) % n) for (k = [0 : 3]) let (k2 = (k + 1) % 4)
              each [[4 * i + k, 4 * j + k, 4 * j + k2], [4 * i + k, 4 * j + k2, 4 * i + k2]]];
    polyhedron(pts, fl, convexity = 6);
}

module scheibenachse_2200281() {
    difference() {
        rotate([0, 90, 0]) cylinder(d = d_achse, h = l_achse);
        // Stiftbohrung von unten, mit Bohrerspitze
        translate([x_stift, 0, -R - 1]) {
            cylinder(d = d_stift, h = t_stift + 1, $fn = 48);
            translate([0, 0, t_stift + 1]) cylinder(d1 = d_stift, d2 = 0, h = d_stift / 2 / tan(59), $fn = 48);
        }
        // Splintbohrung
        translate([l_achse - s_splint, 0, 0]) rotate([-w_splint, 0, 0]) cylinder(d = d_splint, h = d_achse + 4, center = true, $fn = 48);
        schmiernut();
    }
}

scheibenachse_2200281();
