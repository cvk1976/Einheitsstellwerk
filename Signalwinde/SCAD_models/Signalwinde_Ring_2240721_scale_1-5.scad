// Wrapper: renders part 2240721 at scale 1:5 (all dimensions x 0.2)
// Source geometry: Signalwinde_Ring_2240721_23112026.scad (unchanged, 1:1)
use <Signalwinde_Ring_2240721_23112026.scad>

scale_factor = 1/5;
$fn = 180;

scale(scale_factor) ring_2240721();
