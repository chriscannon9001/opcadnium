include <../flexure.scad>

$fa = 1;
$fs = 0.4;
flexure_rotation1(10, 16, 20, 4, uncut_length=3, fillet=0.6);
translate([0, -30, 0]) flexure_rotation2(10, 16, 20, 4, uncut_length=3, fillet=0.6);
translate([30, 0, 0]) flexure_translation1(10, 20, 10);
translate([55, 0, 0]) flexure_translation1(10, 20, 10, bias=1);
translate([-30, 0, 0]) flexure_translation2(16, 24, 10, thick1=0.4);
s1 = ["s1", 6., 0.5, 10, 9.0, 1, false, 0, "red"];
translate([0, 30, 0]) {
    adjuster_alongside("M3", s1, 10, 8, 6, decenter=-1);
    adjuster_alongside_vit("M3", s1, 10, 8, 6, decenter=-1);
}
