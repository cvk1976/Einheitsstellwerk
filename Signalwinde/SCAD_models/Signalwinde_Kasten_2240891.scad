// Signalwinde - Kasten (Skrzynka) 2240891, Zeichnung 224131 (Page24.pdf)
// Zusammenbau als ein Modell, Massstab 1:1, Masse in mm.
//
// Enthaltene Teile:
//   2240901  Daszek      (Dach)        Blech 1 x 89 x 93
//   2240911  Sciana      (Wand)        Blech 1 x 267 x 277, U-foermig gebogen
//   2240921  Zaslona     (Schieber)    Blech 1 x 90 x 89 (74 + 15 Lasche)
//   2240931  Zamkniecie  (Verschluss)  Blech 1 x 30 x 37,5
//   2240941  Prowadnik   (Fuehrung)    Vierkant 8 x 30, 4 Stueck, eingeschweisst
//   2240951  Sworzen     (Bolzen)      d5,4 / d3,6 / d2,6, Laenge 9
// Nicht enthalten: Feder 2240881 (gehoert nicht zum Kasten), Plombe.
//
// Achsen: X = Tiefe (0 = Aussenseite der Mittelwand mit Verschluss,
//         80 = offene Seite), Y = Breite, Z = Hoehe (0 = Unterkante).

$fn = 64;

t      = 1;      // Blechdicke
W      = 93;     // Aussenbreite (Mittelfeld 91 + 2 x Blech)
D      = 80;     // Aussentiefe (Schnitt A-A)
H      = 257;    // Wandhoehe zwischen den Biegelinien
lip    = 10;     // Raender an der offenen Seite / Boden- und Kopfabkantung
gap    = 2;      // Mittelwand endet 2 mm ueber der Bodenbiegelinie (12 - 10)

// Fuehrungen 2240941
g_s    = 8;      // Vierkant
g_l    = 30;     // Laenge
g_off  = 11;     // Abstand von der offenen Seite
g_z1   = 10;     // untere Fuehrung ueber Unterkante
g_dz   = 170;    // lichter Abstand untere / obere Fuehrung

// Schieber 2240921
s_len  = 74;
s_w    = 90;
tab_w  = 20;
tab_l  = 15;
tab_h  = 7;      // Bohrung von der Laschenkante
tab_r  = 3;

// Verschluss 2240931
c_w    = 20;
c_r    = 10;
c_hd   = 20.5;   // Lochabstand
c_bot  = 7;      // unteres Loch bis Unterkante
c_cr   = 3;
hole_z = gap + 11;   // Bohrung d2,8 in der Wand: 11 ueber Unterkante Mittelwand
washer = 1;      // Scheibe unter dem Bolzenkopf (3,7 Ms PN/M-82007, Annahme)

eps = 0.01;

module wall_2240911() {
    difference() {
        union() {
            // Mittelwand
            translate([0, 0, gap]) cube([t, W, H - gap]);
            // Seitenwaende
            cube([D, t, H]);
            translate([0, W - t, 0]) cube([D, t, H]);
            // Raender an der offenen Seite, oben auf Gehrung
            for (m = [0, 1]) translate([0, m ? W : 0, 0]) mirror([0, m, 0])
                translate([D, 0, 0]) rotate([90, 0, -90])
                    linear_extrude(t)
                        polygon([[0, 0], [-lip, 0], [-lip, H - lip], [0, H]]);
            // Bodenabkantungen der Seitenwaende (Auflage fuer den Schieber)
            translate([t, 0, 0]) cube([D - 2 * t, lip, t]);
            translate([t, W - lip, 0]) cube([D - 2 * t, lip, t]);
            // Kopfabkantungen, auf Gehrung
            translate([0, 0, H - t]) linear_extrude(t) {
                polygon([[0, 0], [D, 0], [D - lip, lip], [lip, lip]]);
                polygon([[0, W], [D, W], [D - lip, W - lip], [lip, W - lip]]);
                polygon([[0, 0], [0, W], [lip, W - lip], [lip, lip]]);
            }
        }
        // Bohrung d2,8 fuer den Bolzen
        translate([-1, W / 2, hole_z]) rotate([0, 90, 0]) cylinder(d = 2.8, h = t + 2);
    }
}

module roof_2240901() {
    // Platte, punktgeschweisst auf den Kopfabkantungen
    translate([0, 0, H]) cube([D, W, t]);
    // 10 mm Abkantung mit 45-Grad-Ecken, liegt zwischen den Raendern
    translate([D, 0, 0]) rotate([90, 0, -90]) linear_extrude(t)
        polygon([[0, H + t], [0, H], [-lip, H - lip], [-(W - lip), H - lip],
                 [-W, H], [-W, H + t]]);
}

module guides_2240941() {
    for (y = [t, W - t - g_s], z = [g_z1, g_z1 + g_l + g_dz])
        translate([D - g_off - g_s, y, z]) cube([g_s, g_s, g_l]);
}

module slide_2240921() {
    // Platte liegt auf den Bodenabkantungen
    translate([0, (W - s_w) / 2, t]) cube([s_len, s_w, t]);
    // nach unten gebogene Lasche mit Plombenloch
    translate([0, W / 2, 2 * t]) rotate([90, 0, 90]) linear_extrude(t)
        difference() {
            hull() {
                translate([-tab_w / 2, -t]) square([tab_w, t]);
                for (s = [-1, 1])
                    translate([s * (tab_w / 2 - tab_r), -(tab_l + t) + tab_r]) circle(r = tab_r);
            }
            translate([0, -(tab_l + t) + tab_h]) circle(d = 4);
        }
}

module closure_2240931() {
    // Abkantung von aussen gesehen links (wie in der Ansicht der Zeichnung)
    translate([0, W, 0]) mirror([0, 1, 0]) closure_raw();
}

module closure_raw() {
    // Platte aussen auf der Mittelwand, drehbar auf dem Bolzen
    translate([-t, W / 2, hole_z]) rotate([90, 0, 90]) linear_extrude(t)
        difference() {
            hull() {
                circle(r = c_r);
                translate([-c_w / 2, -(c_hd + c_bot) + c_cr]) square([c_cr, c_cr]);
                translate([-c_w / 2, -(c_hd + c_bot)]) square([c_cr, c_cr]);
                translate([c_w / 2 - c_cr, -(c_hd + c_bot) + c_cr]) circle(r = c_cr);
            }
            circle(d = 4);
            translate([0, -c_hd]) circle(d = 4);
        }
    // halbrunde Abkantung R10 (Schutz der Plombe), 90 Grad nach aussen
    translate([0, W / 2 - c_w / 2, hole_z - c_hd - c_bot + c_r])
        rotate([-90, 0, 0]) linear_extrude(t)
            intersection() {
                circle(r = c_r);
                translate([-c_r, -c_r]) square([c_r, 2 * c_r]);
            }
}

module pin_2240951() {
    translate([0, W / 2, hole_z]) rotate([0, -90, 0]) {
        // Schaft d3,6 x 2 (durch Verschluss und Scheibe)
        cylinder(d = 3.6, h = 2);
        // Scheibe unter dem Kopf
        translate([0, 0, t]) cylinder(d = 7, h = washer);
        // Linsenkopf d5,4, Hoehe 2, Kugelradius 2,8
        translate([0, 0, 2]) intersection() {
            translate([0, 0, 2 - 2.8]) sphere(r = 2.8);
            cylinder(d = 5.4, h = 2);
        }
        // Zapfen d2,6 durch die Wand, innen vernietet
        translate([0, 0, -t]) cylinder(d = 2.6, h = t + eps);
        translate([0, 0, -t - 1.2]) cylinder(d1 = 3.4, d2 = 4.4, h = 1.2 + eps);
    }
}

module box_2240891() {
    union() {
        wall_2240911();
        roof_2240901();
        guides_2240941();
        slide_2240921();
        closure_2240931();
        pin_2240951();
    }
}

box_2240891();
