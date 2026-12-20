
include <../../Printed_Parts/Rocket_Constants.scad>
use <../../Printed_Parts/Ogive_Cone.scad>

module pod()
{
    translate([73,0,27.5])
    {
        difference()
        {
            union()
            {
                Ogive_Cone(10, 60, 1, 3);
                rotate([180,0,0])
                Ogive_Cone(10, 60, 1, 3);
            }
            translate([-10,-1,19.5 - 27.5])
            cube([10,2,31]);
        }
    }
}

module orbiter_tail()
{
    Ogive_Transition(BT20_OD, 12, 30, 1);
    
    difference()
    {
        translate([0,0,-5])
        cylinder(h=6,r=BT20_IR-SLIDE_FIT_R);

        translate([0,0,-6])
        cylinder(h=8,r=BT20_IR-SLIDE_FIT_R-1);
    }
    
}

module orbiter_nose()
{
    Ogive_Cone(BT20_OD, 80, 1, 3);
    
    difference()
    {
        translate([0,0,-10])
        cylinder(h=12,r=BT20_IR-SLIDE_FIT_R);

        translate([0,0,-11])
        cylinder(h=14,r=BT20_IR-SLIDE_FIT_R-1);
    }
}

module booster_nose()
{
    Ogive_Cone(BT60_OD, 150, 2, 3);
    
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

module pin(height)
{
    cylinder(h=height, r=LLUG_IR-0.2);
    translate([0,0,height])sphere(r=LLUG_IR-0.2);
}

m_x = (BT20_OR+LLUG_OR)*sqrt(3)/2;
m_y = BT60_OR + LLUG_OR + 1 + (BT20_OR+LLUG_OR)/2;
m_length = sqrt(m_x*m_x + m_y*m_y);
m_angle = atan(m_x/m_y);


module _rear_mount_plan()
{
    polygon([
        [19.5, 117],
        [m_length-2.25, 99],
        [m_length-2.25, 90],
        [m_length-7, 87],
        [10, 60]
    ]);
}

module _rear_mount()
{
    translate([0, m_length, 97])
    pin(7+0);

    translate([0, m_length-0.5, 90])
    cylinder(h=10, r=LLUG_OR);

    difference()
    {

        rotate([0,0,90])
        rotate([90,0,0])
        linear_extrude(2, center=true)
        _rear_mount_plan();

        translate([0,0,120])
        rotate([180,0,0])
        Ogive_Transition_Filled(BT60_OD-1, BT20_OD+2* SLIDE_FIT_R+1, 100);
    }
}

module booster_tail()
{
    difference()
    {
        rotate([180,0,0])
        Ogive_Transition(BT60_OD, BT20_OD+2*SLIDE_FIT_R+2, 100, 1);
        
        translate([-1,-30,-120])
        cube([2, 30, 120]);
    }
    
    translate([0,0,-120])
    rotate([0,0,-m_angle])
    _rear_mount();

    translate([0,0,-120])
    rotate([0,0,m_angle])
    _rear_mount();
    
    difference()
    {
        cylinder(h=10,r=BT60_IR-SLIDE_FIT_R);

        translate([0,0,-3])
        cylinder(h=15,r=BT60_IR-SLIDE_FIT_R-1);
        
        translate([-1,-30,-120])
        cube([2, 30, 120]);
    }
    
    difference()
    {
        translate([0,0,8])
        cylinder(h=2, r=BT60_IR-SLIDE_FIT_R-0.5);
        
        translate([0,0,-1])
        cylinder(h=12, r=BT20_OR+SLIDE_FIT_R+0.5);
    }
    
    difference()
    {
        translate([0,0,0])
        cylinder(h=10, r=BT20_OR+SLIDE_FIT_R+1);
        
        translate([0,0,-1])
        cylinder(h=12, r=BT20_OR+SLIDE_FIT_R);
    }
}

GLIDER_GAP = 1;
glider_offset = BT20_OR + BT60_OR + LLUG_OD + GLIDER_GAP;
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


$fa = 1;
$fs = 0.5;
$fn = 0;
booster_tail();
