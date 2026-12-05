
// M8 is 8mm outside diameter, 1.25mm pitch
// ~14.4mm head diameter across flats
// ~5.5mm head hight

module M8_Screw(h)
{
    translate([0,0,-2.6])
    intersection()
    {
        cube([20,20,5.5], center=true);

        rotate([0,0,0])
        cube([14.4,20, 20], center=true);
        rotate([0,0,60])
        cube([14.4,20, 20], center=true);
        rotate([0,0,120])
        cube([14.4,20, 20], center=true);
    }

    linear_extrude(height=h, twist=-360*h/1.25, convexity=20)
    {
        translate([0,0.5])
        circle(r=3.5);
    }
}

module M8_Threads(h)
{
    linear_extrude(height=h, twist=-360*h/1.25, convexity=20)
    {
        translate([0,0.5])
        circle(r=4);
    }
}
