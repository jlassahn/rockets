
module Skew_Cone_Filled(diameter, length, cap_d)
{
    R1 = diameter/2;
    R2 = cap_d/2;
    R3 = R1/2;

    hull()
    {
        translate([R1-R2,0,length-R2])
        sphere(r=R2);

        rotate_extrude()
        intersection()
        {
            square(R1+R3);
            translate([R1-R3,0,0])
            circle(r=R3);
        }
    }
}

module Skew_Cone(diameter, length, thickness, cap_d)
{
    difference()
    {
        Skew_Cone_Filled(diameter, length, cap_d);
        
        translate([0,0,-0.1])
        Skew_Cone_Filled(diameter-1, length-1, cap_d-1);
    }
}

Skew_Cone(20, 30, 1, 5);
