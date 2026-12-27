include <../pulleys.scad>

$fa = .5;
$fs = 0.1;
//margins = [0, 0, 0, 0];
translate([0, 30, 0]) timingpulley(6, 30, "GT2", 1, .5, 4, 1.5, autoknob=8);
timingpulley_clamp(6, 40, "GT2", 1, .5, 5, cscrew="M2.5", D=2);
#timingpulley_clamp_vit(6, 40, "GT2", 1, .5, 5, cscrew="M2.5", D=2);
translate([30, 0, 0]) timingpulley_hex(6, 30, "GT2", 1, .5, hex="M3", autoknob=8);
translate([-30, 0, 0]) timingpulley_setscrew(6, 35, "GT2", 1, .5, 5, autoknob=8);
translate([0, -30, 0]) timingpulley_knobsetscrew(6, 30, "GT2", 1, .5, 5, minknob=10);
