// Signalhebel - Sprezyna zapadki (Klinkenfeder, Zugfeder) 2200301, Zeichnung 220261
// Federstahldraht D3,8, Aussen-D25, Innen-D17,4, 26 Windungen dicht an dicht (Koerper ~100),
// Gesamtlaenge 129; unten eine Oese in der Achsebene, oben eine waagerechte Oese quer zur Achse
// Massstab 1:1, Masse in mm, Federachse = Z, Blick der Vorderansicht entlang +Y (vorn = -Y)
//
// Auf der Seite -X liegen 26 Drahtquerschnitte uebereinander (z = 0 .. 98,8); dort sind in der
// Zeichnung die Laengen angetragen. Auf der Seite +X laeuft der Draht unten und oben in die Enden.
// Der Draht ist um "spalt" duenner modelliert, damit sich die Windungen im STL nicht beruehren.

d_draht   = 3.8;
d_aussen  = 25;
umlaeufe  = 26;
steigung  = 3.8;
spalt     = 0.06;
l_ges     = 129;        // von der Innenseite der unteren Oese bis zur Unterseite der oberen Oese
// untere Oese (in der Ebene Y = 0, auf der Federachse)
h_unten   = 17;         // Koerperende bis Oesen-Innenseite
di_unten  = 9;          // Innendurchmesser 9
w_unten   = 70;         // freies Drahtende bei 70 Grad: zwischen Drahtende und Schenkel bleibt eine kleine
                        // Oeffnung von knapp 2 (in der Zeichnung sichtbar, nicht bemasst; abgegriffen)
// oberes Ende: Schenkel, dann waagerechte Oese um die Federachse
x_schenk  = 13.9;       // Schenkel aussen neben der letzten Windung (abgegriffen; Mass 11 = Achse bis Biegemitte)
x_bieg    = 11;
di_oben   = 11;         // Innendurchmesser der Oese 11
w_ende_o  = 350;        // die Oese endet 350 Grad hinter der Schenkelrichtung (abgegriffen)
// Uebergang Windung -> Enden
w_ueberg  = 70;
k_ueberg  = 6;

seg_uml   = 48;
seg_draht = 20;

R    = (d_aussen - d_draht) / 2;            // 10,6
L    = umlaeufe * steigung;                 // 98,8
th1  = umlaeufe * 360;
rd   = (d_draht - spalt) / 2;

function hel(t)   = [R * cos(t), R * sin(t), steigung * t / 360];
function hel_t(t) = let (v = [-R * sin(t), R * cos(t), steigung / (2 * PI)]) v / norm(v);
function bez(p0, p1, p2, p3, n) = [for (i = [1 : n - 1]) let (t = i / n, u = 1 - t)
    u*u*u*p0 + 3*u*u*t*p1 + 3*u*t*t*p2 + t*t*t*p3];

// --- untere Oese (vom freien Ende zur Feder) ---
ru  = di_unten / 2 + d_draht / 2;           // 6,4
zcu = -h_unten + di_unten / 2;              // Oesenmitte
p_u1 = [ru, 0, zcu + 6];
unten = concat(
    [for (a = [w_unten : 10 : 360]) [ru * cos(a), 0, zcu + ru * sin(a)]],
    [p_u1],
    bez(p_u1, p_u1 + [0, 0, k_ueberg], hel(w_ueberg) - k_ueberg * hel_t(w_ueberg), hel(w_ueberg), 14));
// --- Windungen ---
n_w  = ceil((th1 - 2 * w_ueberg) / 360 * seg_uml);
wind = [for (i = [0 : n_w]) hel(w_ueberg + (th1 - 2 * w_ueberg) * i / n_w)];
// --- oberes Ende ---
ro   = di_oben / 2 + d_draht / 2;           // 7,4
zo   = -h_unten + l_ges + d_draht / 2;      // Hoehe der Oesenmitte (Unterseite der Oese auf 129)
rb   = x_schenk - x_bieg;                   // Biegeradius am Schenkel
wt   = -acos(ro / x_schenk);                // Winkel des Beruehrpunkts der Zuleitung (vorn, -Y)
T    = [ro * cos(wt), ro * sin(wt)];
dt   = (T - [x_schenk, 0]) / norm(T - [x_schenk, 0]);   // Richtung Schenkel -> Beruehrpunkt
p_o1 = [x_schenk, 0, zo - rb - 4];
oben = concat(
    bez(hel(th1 - w_ueberg), hel(th1 - w_ueberg) + k_ueberg * hel_t(th1 - w_ueberg),
        p_o1 - [0, 0, k_ueberg], p_o1, 14),
    [p_o1],
    // Bogen vom senkrechten Schenkel in die Waagerechte
    [for (i = [0 : 6]) let (a = 90 * i / 6)
        [x_schenk + rb * (1 - cos(a)) * dt[0], rb * (1 - cos(a)) * dt[1], zo - rb + rb * sin(a)]],
    // Oese im Uhrzeigersinn (von oben gesehen) um die Achse
    [for (i = [0 : 36]) let (a = wt - (w_ende_o + wt) * i / 36) [ro * cos(a), ro * sin(a), zo]]);

pfad = concat(unten, wind, oben);

function tang(p, i) = let (n = len(p),
    v = i == 0 ? p[1] - p[0] : i == n - 1 ? p[n - 1] - p[n - 2] : p[i + 1] - p[i - 1]) v / norm(v);
function nrm0(t) = let (a = abs(t[2]) < 0.9 ? [0, 0, 1] : [1, 0, 0], v = a - (a * t) * t) v / norm(v);
function rahmen(p, i = 0, nv = undef, acc = []) =
    i == len(p) ? acc :
    let (t = tang(p, i), n0 = i == 0 ? nrm0(t) : nv - (nv * t) * t, n1 = n0 / norm(n0))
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

draht(pfad, rd, seg_draht);
