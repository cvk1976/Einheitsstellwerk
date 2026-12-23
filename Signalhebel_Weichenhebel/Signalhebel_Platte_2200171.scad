// Signalhebel - Plytka (Platte) 2200171, Zeichnung 220231
// gezogener Flachstahl 22 x 5, 46 lang, zwei Bohrungen D8,4 (7 vom Ende, 32 voneinander) auf der Mitte
// Massstab 1:1, Masse in mm
$fn = 64;

l_platte = 46;
b_platte = 22;
t_platte = 5;
d_loch   = 8.4;
x_loch   = 7;           // erste Bohrung 7 vom Ende
a_loch   = 32;          // Abstand der Bohrungen
y_loch   = 11;          // 11 von der Kante (Mitte)

module platte_2200171() {
    difference() {
        cube([l_platte, b_platte, t_platte]);
        for (x = [x_loch, x_loch + a_loch]) translate([x, y_loch, -1]) cylinder(d = d_loch, h = t_platte + 2);
    }
}

platte_2200171();
