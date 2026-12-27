/* 'Cage Dropin'
 * Minimalist drop-in components for cages:
 * stop, tube, target, blank, or fixed-optic-holder
 *
 * Authors:
 * Chris Cannon
 */

include <../hw_pockets.scad>
include <../hw_features.scad>

// plate thickness
T = 6; //0.1

// cage [rod, oncenter]
cage = [6.1, 30];

// setscrew size to secure rods
cage_setscrew = "M3";

// recommend tapped
cage_nuttype = 4; //[2: hex, 3: square, 4: tapped]

// width of hooks, wraps around cage rod
cagehook_width = 7.5; //0.1

// (default 0=auto) outer diameter
body_dia = 22.5; //0.1

// which feature this plate carries
feature = 1; //[0: Stop, 1: Tube, 2: Target, 3: Blank, 4: Optic]

// which hooks get built, [0, 1, 2, 3]=all
Hooks = [0, 2];

/* [Stop] */

// ID of stop aperture
ID_stop = 3.1; //0.01;

// slope bevel around stop
slope_stop = 1.1; //.1;

/* [Tube baffle] */

// tube [OD, H, ID]
tube = [22.5, 10, 20];

// baffles insie tube bore: [radial, pitch]
bore_baffles = [0.9, 3]; //0.1

/* [Target] */

// target is engraved to this depth
target_depth = 2; //0.1

// length (or diameter) of target
target_length = 12;

/* [Fixed Optic Mount] */

// nominal OD of optic
OD_optic = 12.7; //0.1

// tolerance of optic's OD
tol_optic = 0.4; //0.1

// setscrew size to secure optic
ss_optic = "M3";

// nut for setscrew
nut_optic = 2; //[2: hex, 3: square, 4: tapped]

// Inner-diameter, thickness of flange, mm
flange_optic = [10.8, 0.6];


module _endc_() {}

$fa=1;
$fs=.2;


module body() {
    cage_dropin(cage[0], cage[1], cage_setscrew, T, dia=body_dia, ss_nut_type=cage_nuttype);
    if (feature==1) {
        // tube
        cylinder(h=tube[1]+T, d=tube[0]);
    }
}

module negatives() {
    translate([0, 0, -.01])
    if (feature==0) {
        // stop
        if (ID_stop > 0) {
            cylinder(h=T+.02, d1=ID_stop, d2=ID_stop+slope_stop*T);
        }
    } else if (feature==1) {
        // tube baffles
        neg_cyl_baffled(T+tube[1]+.02, tube[2], tube[2]+2*bore_baffles[0], bore_baffles[1]);
    } else if (feature==2) {
        // target
        s = target_depth/sqrt(2);
        for (rz=[0, 90]) rotate(rz)
        translate([0, 0, T])
        rotate([90, 0, 0])
        rotate(45)
        cube([s, s, target_length], center=true);
    } else if (feature==4) {
        // optic mount
        if (flange_optic[1] > 0) {
            // flange
            cylinder(h=flange_optic[1]+.01, d=flange_optic[0]);
        }
        // precision bore
        translate([0, 0, flange_optic[1]])
        linear_extrude(T-flange_optic[1]+.02)
        sketch_precision_bore(OD_optic, tol_optic, rotation=0);
        // setscrew
        translate([0, 0, (flange_optic[1]+T)/2])
        rotate([0, 90, 0])
        neg_hardware(ss_optic, nut_optic, OD_optic/2+tol_optic+1.8, plate=cage[1]/sqrt(2), minor_access=T/2+1, capture=true);
    }
}

difference() {
    union() body();
    negatives();
}
