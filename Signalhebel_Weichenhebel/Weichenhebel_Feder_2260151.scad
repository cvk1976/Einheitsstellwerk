// Weichenhebel - Sprezyna (Zugfeder) 2260151, Zeichnung 226231
// Federstahldraht D6, Aussen-D38, Innen-D26, Windungen dicht an dicht
// Laenge des Federkoerpers ~114, Gesamtlaenge 155 (zwischen den Haken-Innenseiten),
// oberer Haken 20, unterer Haken 21; gestreckte Drahtlaenge ~2100
// Massstab 1:1, Masse in mm, Federachse = Z, Federkoerper von z = 0 bis 114
//
// Zeichnung: "19 zwoi" = 19 Windungen. Auf der Seite der Hakenspitzen (-X) liegen 19 Drahtquerschnitte
// uebereinander (z = 0 .. 114); von dort sind in der Zeichnung 114, 20, 21 sowie die Hakenoeffnungen
// 11 und 4 gemessen. Auf der Gegenseite (+X) laeuft der Draht oben und unten in die Haken.
// Der Draht ist um "spalt" duenner gezeichnet, damit sich die Windungen im
// STL nicht beruehren (sonst kein sauberer Volumenkoerper).

d_draht   = 6;
d_aussen  = 38;
umlaeufe  = 19;
steigung  = 6;
spalt     = 0.1;
// oberer Haken: Halbkreis in Federgroesse (Innenradius 13), steht in der Achsebene
h_oben    = 20;     // Koerperende bis Haken-Innenseite
r_i_oben  = 13;
tip_oben  = 11;     // Oeffnung 11: das waagerecht abgeschnittene Hakenende liegt 11 ueber dem Koerperende
// unterer Haken: U-foermig
h_unten   = 21;     // Koerperende bis Haken-Innenseite
r_i_unten = 8;      // Innenradius 8 (Mass 8 von der Bogenmitte bis zur Haken-Innenseite)
tip_unten = 4;      // Oeffnung 4: Hakenende 4 unter dem Koerperende
// Uebergang Windung -> Haken
w_ueberg  = 70;     // Grad: so viel vor dem Windungsende beginnt der Uebergang
k_ueberg  = 8;      // Laenge der Bezier-Tangenten

seg_uml   = 48;     // Segmente je Umlauf
seg_draht = 24;     // Ecken des Drahtquerschnitts

R   = (d_aussen - d_draht) / 2;          // Radius der Drahtmitte = 16
z0  = 0;                                 // Drahtmitte bei +X auf z = 0, bei -X (halber Umlauf) auf z = 3
L   = umlaeufe * steigung;               // Koerperlaenge = 114
th1 = umlaeufe * 360;

function hel(t) = [R * cos(t), R * sin(t), z0 + steigung * t / 360];
function hel_t(t) = let (v = [-R * sin(t), R * cos(t), steigung / (2 * PI) ]) v / norm(v);
function bez(p0, p1, p2, p3, n) = [for (i = [1 : n - 1]) let (t = i / n, u = 1 - t)
    u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3];

// --- unterer Haken (von der Spitze zur Feder) ---
rcu = r_i_unten + d_draht / 2;
zcu = -(h_unten - r_i_unten);
p_u1 = [rcu, 0, zcu + 5];
unten = concat(
    [[-rcu, 0, -tip_unten]],
    [for (a = [180 : 10 : 360]) [rcu * cos(a), 0, zcu + rcu * sin(a)]],
    [p_u1],
    bez(p_u1, p_u1 + [0, 0, k_ueberg], hel(w_ueberg) - k_ueberg * hel_t(w_ueberg), hel(w_ueberg), 14)
);
// --- Windungen ---
n_w = ceil((th1 - 2 * w_ueberg) / 360 * seg_uml);
wind = [for (i = [0 : n_w]) hel(w_ueberg + (th1 - 2 * w_ueberg) * i / n_w)];
// --- oberer Haken (von der Feder zur Spitze) ---
rco = r_i_oben + d_draht / 2;
zco = L + h_oben - r_i_oben;
a_tip = 182;                             // Bogen bis ueber die Schnittebene hinaus, das Ende wird waagerecht abgeschnitten
p_o1 = [rco, 0, zco];
oben = concat(
    bez(hel(th1 - w_ueberg), hel(th1 - w_ueberg) + k_ueberg * hel_t(th1 - w_ueberg),
        p_o1 - [0, 0, k_ueberg], p_o1, 14),
    [for (i = [0 : 18]) let (a = a_tip * i / 18) [rco * cos(a), 0, zco + rco * sin(a)]]
);

pfad = concat(unten, wind, oben);

// --- Kreisquerschnitt entlang des Pfades fuehren (parallel transportierter Rahmen) ---
function tang(p, i) = let (n = len(p),
    v = i == 0 ? p[1] - p[0] : i == n - 1 ? p[n - 1] - p[n - 2] : p[i + 1] - p[i - 1]) v / norm(v);
function nrm0(t) = let (a = abs(t[2]) < 0.9 ? [0, 0, 1] : [1, 0, 0], v = a - (a * t) * t) v / norm(v);
function rahmen(p, i = 0, nv = undef, acc = []) =
    i == len(p) ? acc :
    let (t = tang(p, i),
         n0 = i == 0 ? nrm0(t) : nv - (nv * t) * t,
         n1 = n0 / norm(n0))
    rahmen(p, i + 1, n1, concat(acc, [[t, n1]]));

module draht(p, r, m) {
    fr = rahmen(p);
    n = len(p);
    pts = [for (i = [0 : n - 1]) let (t = fr[i][0], a = fr[i][1], b = cross(t, a))
           for (j = [0 : m - 1]) p[i] + r * (cos(360 * j / m) * a + sin(360 * j / m) * b)];
    seiten = [for (i = [0 : n - 2]) for (j = [0 : m - 1])
              [i * m + j, (i + 1) * m + j, (i + 1) * m + (j + 1) % m, i * m + (j + 1) % m]];
    deckel = [[for (j = [0 : m - 1]) j], [for (j = [m - 1 : -1 : 0]) (n - 1) * m + j]];
    polyhedron(pts, concat(seiten, deckel), convexity = 20);
}

difference() {
    draht(pfad, (d_draht - spalt) / 2, seg_draht);
    // oberes Hakenende waagerecht abgeschnitten, 11 ueber dem Koerperende
    translate([-rco - d_draht, -d_draht, L + 0.5]) cube([2 * d_draht, 2 * d_draht, tip_oben - 0.5]);
}
