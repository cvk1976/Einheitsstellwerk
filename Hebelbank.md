# Hebelbank – parts list

Parts of the lever bench (Hebelbank) of the mechanical interlocking frame.

SCAD and STL files are in the subfolder `Hebelbank`, named `Hebelbank_<name>_<number>`,
each as `.scad` and `.stl`, scale 1:1. Print versions at 1:2.5 are in `Hebelbank/Massstab_1zu2.5`.

| Part number | Part | Sheet | File | Reviewed |
|---|---|---|---|---|
| 2350011 | Fuß (Noga nastawnicy) | 235411 (`Hebelbankfuss.pdf`) | `Hebelbank_Fuss_2350011` | **yes** (2026-12-29) |

Reviewed: 1 of 1 parts.

## Printing

### Fuß 2350011

Mit dem Bambulab X2D in 1:5 als komplettes Modell mit PLA und PETG als Stütze druckbar, in 1:2.5 Probleme mit den Stützstrukturen im oberen Kasten, deshalb zerlegt

Files for 1:2.5, in `Hebelbank/Massstab_1zu2.5`:

- `Hebelbank_Fuss_2350011_1zu2.5_Unterteil.stl` – base, everything up to the ceiling of the hollow in the top box
- `Hebelbank_Fuss_2350011_1zu2.5_Deckel.stl` – lid, the top of the box with the two pads
- `Hebelbank_Fuss_2350011_1zu2.5_modifiziert.scad` – source of both parts
