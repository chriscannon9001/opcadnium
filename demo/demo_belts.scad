use <../belts.scad>

// a little demo
spec = beltspec_nearest(50, 20, 35, 2, nearest=2);
echo(spec);
linear_extrude(6) belt_2d(spec, 2);
