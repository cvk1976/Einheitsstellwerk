// Signalwinde - Dzwignia (Hebel / lever) 2240191 - print variant
// Scale 1:5, cross hole for the securing pin left off.
// Uses the 1:1 model Signalwinde_Hebel_2240191.scad (keep both files together).

use <Signalwinde_Hebel_2240191.scad>

print_scale = 1 / 5;

$fa = 2;
$fs = 0.25;   // facet size before scaling (0.05 mm on the print)

scale(print_scale)
    hebel_2240191(cross_hole = false);
