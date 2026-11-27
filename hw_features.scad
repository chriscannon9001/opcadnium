/*
 * High-level hardware features
 *
 * Authors:
 * Chris Cannon
 */

use <NopSCADlib/vitamins/spring.scad>
use <hw_pockets.scad>
use <opcadnium/util.scad>
include <margins.scad>
    

// neg_collar_screwnut
// Compressing or expanding a collar.
//
// height, OD - dimensions of collar
// gap - opening gap of collar
// screwsize - e.g. "M3", "M4" or "I6"
// radius_atscrew - on center distance from collar to screw shaft
// Lshaft - screw shaft length inside of collar
// typehead - -1: none, 0: SHC, 1: BHC, 5: flathead (default=0)
// typenut - 2: hex, 3: square, 4: tapped, 6: custom
// margins - see above
// marginal_height - vertical extension of gap height without changing screw height
// access - if true, add side access for nut (default=true)
// top_access - if true, access will be from top instead of side (default=false)
// washer - if true, add space for a washer
module neg_collar_screwnut(height, OD, gap, screwsize, radius_atscrew, Lshaft=2, typehead=0, typenut=2, nscrew=1, margins=def_margins, marginal_height=0, access=true, topaccess=false, washer=false) {
    tmp_r = topaccess ? height/2 : (OD/2-radius_atscrew);
    r_access = access ? tmp_r + .5 : 0;
    mod_rot = topaccess ? -90 : 0;
    // gap the ring
    translate([0, -gap/2, 0])
        cube([OD/2+.001, gap, height+marginal_height]);
    if (typehead>=0) for (i = [1:nscrew]) {
    // screw head
        z = (i-.5) * height/nscrew;
        translate([radius_atscrew, -gap/2, z])
        rotate([90, 0, 0])
        neg_hardware(screwsize, typehead, Lshaft, sink=OD/2, washer=washer, margins=margins);
    }
    for (i = [1:nscrew]) {
        // nut
        z = (i-.5) * height/nscrew;
        translate([radius_atscrew, gap/2, z])
        rotate([-90, 0, 0])
        rotate(mod_rot)
        neg_hardware(screwsize, typenut, Lshaft, sink=OD/2, margins=margins, capture=access, minor_access=r_access);
    }
}

module vit_collar_screwnut(height, OD, gap, screwsize, radius_atscrew, Lshaft=2, typehead=0, typenut=2, nscrew=1, washer=false, topaccess=false) {
    mod_rot = topaccess ? -90 : 0;
    if (typehead>=0) for (i = [1:nscrew]) {
        // screw head
        z = (i-.5) * height/nscrew;
        translate([radius_atscrew, 0, z])
        rotate([90, 0, 0])
        vit_hardware(screwsize, typehead, Lshaft+gap/2, washer=washer);
    }
    for (i = [1:nscrew]) {
        // nut
        z = (i-.5) * height/nscrew;
        translate([radius_atscrew, 0, z])
        rotate([-90, 0, 0])
        rotate(mod_rot)
        vit_hardware(screwsize, typenut, Lshaft+gap/2);
    }
}

// collar_clamp may be higher level than
// neg_collar_screwnut
// ID, height, wallthick - basic dimensions
// L_jaw - protruding length of jaw
// W_jaw - width of jaw
// meld - angle (degrees) to meld against a back wall
module collar_clamp(ID, height, wallthick, L_jaw, W_jaw, gap, nscrew, screwsize, nuttype, meld=50, margins=def_margins) {
    OD = ID+2*wallthick;
    meld_x = sin(meld) * OD/2;
    meld_y = cos(meld) * OD/2;
    difference() {
        union() {
            // OD
            cylinder(h=height, d=OD);
            // jaw protusion
            translate([-W_jaw/2, 0, 0])
                cube([W_jaw, L_jaw+OD/2, height]);
            // melding against the back
            translate([meld_x, -meld_y, 0])
                rotate([0, 0, 180])
                cube([2*meld_x, OD/2+wallthick-meld_y, height]);
        }
        translate([0, 0, -.1]) {
            cylinder(h=height+.2, r=ID/2);
            rotate(90)
            neg_collar_screwnut(height+.2, OD+2*L_jaw, gap, screwsize, OD/2+L_jaw/2, nscrew=nscrew, Lshaft=wallthick, margins=margins, typenut=nuttype, access=false);
        }
    }
}

module neg_thumb_circumscribe(N, OD, dent_diameter, dent_proportion, thick, angle_reduction=0) {
    circumscribe_rad = OD/2 + dent_diameter*(.5 - dent_proportion);
    for (i = [1:N]) {
        theta = i * (360 - angle_reduction) / N;
        rotate([0, 0, theta])
            translate([circumscribe_rad, 0, 0])
                cylinder(h=thick, r=dent_diameter/2);
    }
}

module thumb_knob(N, OD, dent_diameter, dent_proportion, thick, chamfer, angle_reduction=0) {
    thick2 = thick - 2*chamfer;
    rad = OD/2;
    rad2 = rad - chamfer;
    difference() {
        hull() {
            cylinder(h=thick, r=rad2);
            translate([0, 0, chamfer]) cylinder(h=thick2, r=rad);
        }
        neg_thumb_circumscribe(N, OD, dent_diameter, dent_proportion, thick, angle_reduction=angle_reduction);
    }
}

// Cutouts for an adjuster; screw, spring, nut
// screwsize - e.g. "M3" or "I8"
// springspec - [OD, wire, free-length, N-coils]
// typehead, typenut - 0: SHC, 1: BHC, 2: hex, 3: square, 4: tapped 5: flathead
// washer - (bool) include washer under head
// l_compressed - compressed length of spring
// support_thick - amount of shaft under head, nut
// support_thick_nut - for nut, 0 if same as head
// access_length - length of nut access pocket
// overhead - bore over head and nut
module neg_adjuster_screwnutspring(screwsize, springspec, typehead=0, typenut=2, washer=false, l_compressed=0, support_thick=2, support_thick_nut=0, access_length=0, overhead=5, margins=def_margins) {
    sthick_nut = (support_thick_nut>0) ? support_thick_nut : support_thick;
    mar_gap = margins[3];
    mar_loose = margins[2];
    capture = access_length>0;
    // calculations
    Lc = (l_compressed>0) ? l_compressed : spring_length(springspec);
    h = Lc+2*(support_thick+overhead);
    rad_s = spring_od(springspec)/2 + mar_gap;
    // spring hole
    cylinder(h=Lc, r=rad_s, center=true);
    // screw head side
    translate([0, 0, Lc/2])
    neg_hardware(screwsize, typehead, support_thick, sink=overhead, minor_access=access_length, washer=washer, capture=capture, margins=margins);
    // nut
    rotate([180, 0, 0]) translate([0, 0, Lc/2])
    neg_hardware(screwsize, typenut, sthick_nut, sink=overhead, minor_access=access_length, washer=washer, capture=capture, margins=margins);
}

// Vitamins that go along with neg_adjuster_screwnut
module vit_adjuster_screwnutspring(screwsize, springspec, typehead=0, typenut=2, washer=false,  l_compressed=0, support_thick=2, support_thick_nut=0) {
    // calculations
    sthick_nut = (support_thick_nut>0) ? support_thick_nut : support_thick;
    Lc = (l_compressed>0) ? l_compressed : spring_length(springspec);
    h = Lc+2*(support_thick+5);
    //spring
    translate([0, 0, -Lc/2])
        comp_spring(springspec, l=Lc);
    // screw
    translate([0, 0, Lc/2])
        color("silver")
        vit_hardware(screwsize, typehead, support_thick, washer=washer, TLshaft=support_thick+Lc/2);
    // nut
    translate([0, 0, -Lc/2])
        rotate([180, 0, 0])
        color("silver")
        vit_hardware(screwsize, typenut, sthick_nut, washer=washer, TLshaft=sthick_nut+Lc/2);
}

// 2D sketch only, holding a rod with relief.
// dia - diameter of rod
// tol - dia +/- tol
module sketch_precision_bore(dia, tol, rotation=0) {
    rotate(rotation) {
        OD1 = dia + 2*tol;
        // oversized bore for mirror
        translate([tol, 0]) circle(d=OD1);
        // smaller relief focusing stress on 2 points
        translate([-OD1/5, 0])
        circle(d=dia/1.4);
    }
}

// Cutouts for a prism mount.
// Coordinate w.r.t. center of prism mount.
// dim - [x, y, z] dimensions of prism
// xpad - padding on +x side of prism
// ypad - padding on +y side of prism
// thick - if thicker than dim[2], then add clear-aperture bores top and bottom
// ss_rad - radial length of setscrew cutout w.r.t. center coordinate
// ss_size - size of setscrew e.g. "M4" or "I8"
// ss_nuttype - type of nut for setscrew, 2: hex, 3: square, 4: tapped
// ss_lshaft - min length of shaft between prism pocket and nut
// flange - (default 0) add flange behind prism (-z side)
module neg_prismmount(dim, thick, xpad, ypad, ss_rad, ss_size, ss_nuttype=2, ss_lshaft=2, flange=0, margins=def_margins) {
    clear = sqrt(dim[0]^2 + dim[1]^2)+3*margins[3];
    clear1 = sqrt(dim[0]^2 + dim[1]^2)-3*.71*margins[3];
    clear2 = sqrt((dim[0]+2*xpad)^2 + (dim[1]+2*ypad)^2);
    dz = (flange>0) ? flange : 0;
    x = dim[0];
    y = dim[1];
    z = dim[2];
    union() {
    // prism itself
    translate([0, 0, dz/2])
    linear_extrude(z, center=true)
    polygon([[-x/2, -y/2],
        [-x/2, y/2+ypad],
        [x/2+xpad, y/2+ypad],
        [x/2+xpad, -y/2]]);
    // through flange
    if (flange>0) {
        translate([0, 0, (-dz-z)/2])
        linear_extrude(dz)
        square([x-1, y-1], center=true);
    }
    // relief at prism edge
    translate([0, 0, dz/2])
    translate([-x/2, -y/2])
    cylinder(h=z, r=1.5*margins[3], center=true);
    // clear aperture (tob/bottom)
    tl = dim[2] + dz;
    if (thick>z) {
        translate([0, 0, tl/2-.05])
        cylinder(h=(thick-tl)/2+.1, d=clear2);
        rotate([180, 0, 0])
        translate([0, 0, tl/2-.05])
        cylinder(h=(thick-tl)/2+.1, d=clear1);
    }
    // pockets for setscrews
    translate([0, 0, dz/2]) {
        rotate([-90, 0, 0])
        rotate(-90)
        neg_hardware(ss_size, ss_nuttype, max(clear/2+.8,y/2+ypad+ss_lshaft), sink=ss_rad-y/2, capture=true, minor_access=thick/2, margins=margins);
        rotate([0, 90, 0])
        rotate(180)
        neg_hardware(ss_size, ss_nuttype, max(clear/2+.8,x/2+xpad+ss_lshaft), sink=ss_rad-x/2, capture=true, minor_access=thick/2, margins=margins);
    }
    }
}

// A cylinder rotated (y axis) by AOI
// and intersected with a square plate
// I.e. the cross section normal to AOI
// is circular.
module cylinder_wAOI(h, d, AOI, center=false, fast=false, precision=false, rotation=0, margins=def_margins) {
    tol = margins[1];
    h2 = h / cos(AOI) + d * tan(abs(AOI)) + .1;
    w = d/cos(AOI) + h*tan(abs(AOI));
    tz = center? 0 : h/2;
    tx = center? 0 : h*tan(AOI)/2;
    if (fast) translate([tx, 0, tz]) {
        rotate([0, AOI, 0])
        if (precision) {
            linear_extrude(h2, center=true)
            sketch_precision_bore(d, tol, rotation=rotation);
        } else {
            cylinder(h=h2, d=d, center=true);
        }
    } else translate([tx, 0, tz]) intersection() {
        linear_extrude(h, center=true)
        square([w, d*1.2], center=true);
        rotate([0, AOI, 0])
        if (precision) {
            linear_extrude(h2, center=true)
            sketch_precision_bore(d, tol, rotation=rotation);
        } else {
            cylinder(h=h2, d=d, center=true);
        }
    }
}

// A mirror (or shaft) with a clamping setscrew,
// and a relief opposite the setscrew so the
// shaft comes down on 2 lines rather than 1.
//
// base_OD - outer diameter (or diagonal) of the base, used to set the length of the setscrew shaft
// T - thickness of base
// dia - mirror (shaft) diameter
// tol - dia +/- tol
// flange - [ID, T] dimensions of flange to backstop mirror, T=0 will ignore
// screwsize - e.g. "M3", "M4" size of setscrew
// nuttype - hardware type of nut
// ss_offset - offset from mirror bore to nut
// ss_position - rotation about z
module neg_shaftsetscrew(base_OD, T, dia, tol, flange, screwsize, nuttype, ss_offset, ss_position, margins=def_margins) {
    flange_W = flange[0];
    flange_T = flange[1];
    rotate(ss_position) {
    dz = (flange_W > 0 && flange_T > 0) ? + flange_T : -.05;
    //depth = (Thick_front + .3 - dy);
    OD1 = dia + 2*tol;
    // oversized bore for mirror
    translate([tol, 0, dz])
    cylinder(h=T+.1, d=OD1);
    // smaller bore opening to the left of the mirror, focusing stress on 2 lines
    translate([-OD1/5, 0, dz])
        cylinder(h=T+.1, d=dia/1.4);
    if (flange_W > 0 && flange_T > 0) {
        translate([0, 0, -.05])
        cylinder(h=flange_T+.1, d=flange_W);
    }
    // setscrew
    translate([0, 0, (T+dz)/2])
        rotate([0, 90, 0])
        rotate(180)
        neg_hardware(screwsize, nuttype, ss_offset+dia/2+2*tol, capture=true, minor_access=T, sink=(base_OD-dia)/2-ss_offset, margins=margins);
    }
}

// neg_cage1 makes pockets for attaching cage rods
// cage1 - rods enter into a plate and are
// held there by setscrews.
//
// rod - OD of rods
// oncenter - rod spacing on center
// depth - depth of rod pockets / depth of plate
// setscrew - size e.g. "M3" of setscrew that holds rods
// rad_setscrew - length of setscrew bore as measured from center of rod
// overhead - (default=0) depth of a clearance zone the top of the plate 
// overbore - (default=2) bore overhead dia=rod+overbore
// ss_angle - (defalt=45) angle from radial at which setscrew is placed, -1 means facing top/bottom (y-axis) instead
// ss_nut_type - (default=2) 2: hex, 3: square, 4: tapped
// N - (default=4) number of rods
// AOI - (default=0) angle-of-incidence between the cage and the plate, rotatation about y-axis
module neg_cage1(rod, oncenter, depth, setscrew, rad_setscrew, overhead=0, overbore=2, ss_angle=0, ss_nut_type=2, N=4, AOI=0, topaccess=false, fast=false, margins=def_margins) {
    // calculations
    diag = oncenter/sin(.5*360/N)/2;
    is_ud = (ss_angle<0) || (abs(AOI)>=1);
    r_z = topaccess? 180 : 0;
    union() for (i = [0:N-1]) {
        theta = (i+.5)*360/N;
        x = diag * cos(theta) / cos(AOI);
        y = diag * sin(theta);
        ss_theta = is_ud? (floor(theta/180)*180+90) : theta+ss_angle;
        translate([x, y, depth/2]) {
            cylinder_wAOI(depth, rod+2*margins[0], AOI, center=true, fast=fast||abs(AOI)<1, precision=true, rotation=ss_theta, margins=margins);
            rotate(ss_theta)
            rotate([0, 90, 0])
            rotate(r_z)
            neg_hardware(setscrew, ss_nut_type, rod/2+1.6, minor_access=depth/2, capture=true, plate=rad_setscrew, margins=margins);
            if (overhead>0) {
                dx = depth*tan(AOI)/2;
                translate([dx, 0, depth/2-.05])
                cylinder_wAOI(overhead+.05, rod+overbore, AOI, center=false, fast=fast||abs(AOI)<1, margins=margins);
            }
        }
    }
}

module fastener_array(even, pitch, sizespec, N, L, W) {
    Nx = N[0];
    Ny = N[1];
    halfx = (Nx<1) ? floor(W/pitch/2-even/2)+even/2 : (Nx-1)/2;
    halfy = (Ny<1) ? floor(L/pitch/2-even/2)+even/2 : (Ny-1)/2;
    startx = -halfx*pitch;
    endx = -startx;
    starty = -halfy*pitch;
    endy = -starty;
    //echo(startx, endx, starty, endy);
    for (x = [startx:pitch:endx]) for (y = [starty:pitch:endy]) {
        //echo(x, y);
        translate([x, y]) children();
    }
}

// Periodic baffles to reduce reflections
// on the inside of a cylinder.
// (For metal parts, a machinist would use a thread)
// h - height
// d_minor - minor diameter
// d_major - major diameter
// pitch - nom spacing between baffles (will be rounded)
// slope - (default 1.2) slope of baffles
// edge - (default 0.4) flat edge on each baffle
module neg_cyl_baffled(h, d_minor, d_major, pitch, slope=1.2, edge=0.4) {
    N = max(2, round(h / pitch));
    dz = h / (N-1);
    dz_run = (d_major-d_minor)/slope/2;
    union() {
        translate([0, 0, -.05])
        cylinder(h=h+.1, d=d_minor);
        for (i=[1:N-1]) {
            e1 = (i==1)? edge : 0.5*edge;
            e2 = (i==(N-1))? edge : 0.5*edge;
            dz_sm = dz - 2*dz_run - e1 - e2;
            z1 = (i-1)*dz + e1;
            z2 = i*dz - dz_run - e2;
            translate([0, 0, z1])
            cylinder(h=dz_run, d1=d_minor, d2=d_major);
            translate([0, 0, z1+dz_run])
            cylinder(h=dz_sm, d=d_major);
            translate([0, 0, z2])
            cylinder(h=dz_run, d1=d_major, d2=d_minor);
        }
    }
}

module sketch_dropin_arm(r1, oncenter, rod, r_ss) {
    r_rod = oncenter / sqrt(2);
    r2 = r_ss;
    x_int = sqrt(r1^2-r2^2);
    difference() {
        union() {
            translate([r_rod, 0])
            arc_bow(0, r2, -90, 90);
            translate([(x_int+r_rod)/2, 0])
            square([(r_rod-x_int), r2*2], center=true);
        }
        polygon([
            [r_rod-rod/2, 0],
            [x_int, r2+.1],
            [r_rod+rod/2, r2+.1],
            [r_rod+rod/2, 0]
            ]);
    }
}

// cage_dropin is a form that attaches to cages
//     with setscrews inside hooks;
//     can be dropped into a cage
// rod - diameter of cage rods
// oncenter - distance on-center between cage rods
// setscrew - e.g. "M3"; size of setscrew
// thick - thickness (height) of body
// dia - (default 0=auto) outer-diameter of body
// width_hook - (default 7) width of hook, length of setscrew pocket
// hooks - (default [0, 2]) each hook is optional, select which, up to [0, 1, .., N-1]
// see neg_cage1 for ss_nut_type, topaccess, fast
module cage_dropin(rod, oncenter, setscrew, thick, dia=0, width_hook=7, hooks=[0, 2], ss_nut_type=4, topaccess=false, fast=false, margins=def_margins) {
    // calculations
    r_bod0 = oncenter/sqrt(2) - rod*1.1/2;
    diag_bod = sqrt(r_bod0^2+(thick/2)^2);
    r_bod = dia>0? dia/2 : 2*r_bod0-diag_bod-margins[3];
    r_ss = width_hook+rod/2;
    difference() {
        union() {
            cylinder(h=thick, r=r_bod);
            for (i = hooks) rotate(i*90+45) {
                linear_extrude(thick)
                sketch_dropin_arm(r_bod, oncenter, rod, r_ss);
            }
        }
        // cage negatives
        neg_cage1(rod, oncenter, thick, setscrew, r_ss+.2, ss_nut_type=ss_nut_type, ss_angle=30, topaccess=topaccess, fast=fast, margins=margins);
    }
}
