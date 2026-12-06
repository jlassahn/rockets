
include <../../Printed_Parts/Rocket_Constants.scad>
use <../../Printed_Parts/Skew_Cone.scad>
use <../../Printed_Parts/Ogive_Cone.scad>

use <../../Printed_Parts/Screws.scad>

module ellipse(x, y)
{
    s = max(x, y);
    scale([x/s, y/s])
    circle(r=s);
}


module _booster_tail_plan()
{
    intersection()
    {
        union()
        {
            difference()
            {
                translate([0,-3])
                ellipse(10,12);
            
                translate([0,-3])
                ellipse(9,11);

                translate([0,5])
                ellipse(BT50_OR-0.5, 4.5);
            }
            
            difference()
            {
                translate([0,5])
                ellipse(BT50_OR, 5);
                
                translate([0,5])
                ellipse(BT50_OR-1, 4);

                translate([0,-3])
                ellipse(9,11);
            }
        }
        translate([0,-3])
        square([20,8]);
    }
    
    polygon([
    [BT50_IR-SLIDE_FIT_R, 8],
    [BT50_IR-SLIDE_FIT_R-1, 8],
    [BT50_IR-SLIDE_FIT_R-1, 3],
    [BT50_IR-SLIDE_FIT_R, 4]]);
}

module booster_tail()
{
    rotate_extrude(convexity=10)
    _booster_tail_plan();
}

module booster_nose()
{
    Skew_Cone(BT50_OD, 60, 1, 5);
    difference()
    {
        translate([0,0,-5])
        cylinder(h=6,r=BT50_IR-SLIDE_FIT_R);
        translate([0,0,-6])
        cylinder(h=8,r=BT50_IR-SLIDE_FIT_R-1);
    }
}

module _small_engine()
{
    // main bell
    difference()
    {
        scale([1,1,1.5])sphere(8);
        scale([1,1,1.5])sphere(7);
        translate([0,0,-10])
        cube([20, 20, 20], center = true);
    }
    
    // extra details
    translate([6,0,9.25])
    cylinder(h=5, r=0.6, center=true);
}

module _cut_small_engine()
{
    difference()
    {
        translate([14, 0, -3])
        _small_engine();

        // center cutout for motor mount
        cylinder(h=50,r=BT20_OR+2, center=true);
        
        // cut to match ellipsoid of rear body
        translate([0,0,10])
        scale([1,1,9/20])
        sphere(r=20);
        
    }
    
}

module _main_tail_plan()
{
    intersection()
    {
        difference()
        {
            ellipse(BT60_OR, 10);
            ellipse(BT60_OR-1, 9);
        }
        translate([BT20_OR+SLIDE_FIT_R, -50])
        square(50);
    }
    polygon([
        [BT20_OR+SLIDE_FIT_R, 5],
        [BT20_OR+SLIDE_FIT_R+1, 5],
        [BT20_OR+SLIDE_FIT_R+1, -8],
        [BT20_OR+SLIDE_FIT_R, -8]]);

    polygon([
        [BT60_IR-SLIDE_FIT_R, 5],
        [BT60_IR-SLIDE_FIT_R-1, 5],
        [BT60_IR-SLIDE_FIT_R-1, -3],
        [BT60_IR-SLIDE_FIT_R, -2]]);
    
}

module main_tail()
{
    translate([0,0,10])
    difference()
    {
        rotate_extrude(convexity=10)
        _main_tail_plan();
        
        translate([0,-2.5,-15])
        cube([14, 5, 30]);
    }
    
    rotate([0,0,0])
    _cut_small_engine();
    rotate([0,0,90])
    _cut_small_engine();
    rotate([0,0,180])
    _cut_small_engine();
    rotate([0,0,270])
    _cut_small_engine();
}

module main_nose()
{
    difference()
    {
        Ogive_Cone_Filled(BT60_OD, 75, 8);

        translate([0,0,-1])
        Ogive_Cone_Filled(BT60_OD-4, 50, 20);

        translate([0,0,47])
        M8_Threads(14);
    }
    
    difference()
    {
        translate([0,0,-15])
        cylinder(h=25,r=BT60_IR-SLIDE_FIT_R);

        translate([0,0,-16])
        cylinder(h=27,r=BT60_IR-SLIDE_FIT_R-2);
    }
    
    difference()
    {
        translate([0,0,-15])
        cylinder(h=4,r=BT60_IR-SLIDE_FIT_R-1);

        translate([28,0,-16])
        cylinder(h=6,r=15);

        translate([-32,0,-16])
        cylinder(h=6,r=40);
    }
    
}

module orbiter_nose()
{
    Ogive_Cone(BT20_OD, 70, 1, 3);
    
    difference()
    {
        translate([0,0,-10])
        cylinder(h=12,r=BT20_IR-SLIDE_FIT_R);

        translate([0,0,-11])
        cylinder(h=14,r=BT20_IR-SLIDE_FIT_R-1);
    }

    difference()
    {
        intersection()
        {
            cylinder(h=50,r=BT20_OR);
        
            translate([0,5.5,0])
            scale([7/40,4.5/40,1])
            sphere(40);
        }
        translate([0,0,-0.5])
        Ogive_Cone_Filled(BT20_OD-0.5, 69, 3);
    }
}

module _tail_thruster()
{
    difference()
    {
        intersection()
        {
            translate([0,BT20_OR-5,0])
            scale([0.7,1,11.5])
            sphere(5);
            
            translate([-10,-10,0])
            cube([20,20,51]);
        }
        translate([0,0,-0.1])
        Ogive_Transition_Filled(BT20_OD-0.5, 9.5, 54);

        translate([0,BT20_OR-5,51])
        scale([0.7,1,0.5])
        sphere(2);
    }
}

module orbiter_tail()
{
    Ogive_Transition(BT20_OD, 10, 53, 1);

    difference()
    {
        translate([0,0,-5])
        cylinder(h=6,r=BT20_IR-SLIDE_FIT_R);

        translate([0,0,-6])
        cylinder(h=8,r=BT20_IR-SLIDE_FIT_R-1);
    }
    
    _tail_thruster();
    
    rotate([0,0,120])
    _tail_thruster();
    
    rotate([0,0,-120])
    _tail_thruster();
}


GLIDER_GAP = 1;
glider_offset = BT20_OR + BT60_OR + LLUG_OD + GLIDER_GAP;


module pin(height)
{
    cylinder(h=height, r=LLUG_IR-0.2);
    translate([0,0,height])sphere(r=LLUG_IR-0.2);
}

module rear_mount()
{

    dy = sin(60)*(BT20_OR + LLUG_OR);
    dx = glider_offset - cos(60)*(BT20_OR + LLUG_OR);
    pin_r = LLUG_IR - 0.2;
    linear_extrude(5)
    {
        difference()
        {
            polygon([
                [10, dy+pin_r],
                [dx, dy+pin_r],
                [dx, dy-pin_r],
                [23, 0],
                [dx, -dy+pin_r],
                [dx, -dy-pin_r],
                [10, -dy-pin_r],
                [10, -dy+pin_r],
                [dx-2, -dy+pin_r],
                [21, 0],
                [dx-2, dy-pin_r],
                [10, dy-pin_r]
            ]);
            circle(BT60_OR);
        }
    }
    intersection()
    {
        translate([20,0,0])
        cube([30, 2*dy + LLUG_ID-0.4, 20], center=true);
        difference()
        {
            union()
            {
                translate([0,0,5])
                cylinder(h=5, r1=BT60_OR+2, r2=BT60_OR+0.5);
                cylinder(h=5, r=BT60_OR+2);
            }
            translate([0,0,-0.5])cylinder(h=12, r=BT60_OR);
        }
    }


    translate([glider_offset, 0, 0])
    {
        rotate([0,0,60])
        translate([-BT20_OR - LLUG_OR, 0, 0])
        pin(12);

        rotate([0,0,-60])
        translate([-BT20_OR - LLUG_OR, 0, 0])
        pin(12);
    }
}

module front_mount()
{
    linear_extrude(7)
    difference()
    {
        polygon([
            [10, 6],
            [21, 6],
            [BT60_OR + LLUG_OR + GLIDER_GAP, LLUG_IR-0.2],
            [BT60_OR + LLUG_OR + GLIDER_GAP, -LLUG_IR+0.2],
            [21, -6],
            [10, -6]
        ]);
        circle(r=BT60_OR);
    }
    translate([glider_offset-BT20_OR -LLUG_OR, 0, 0])
    pin(14);
}