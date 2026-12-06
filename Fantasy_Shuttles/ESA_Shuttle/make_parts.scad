$fa = 1;
$fs = 0.5;
$fn = 0;

part = "";

use <Printed_Parts.scad>

if (part == "main_nose") main_nose();
if (part == "main_tail") main_tail();
if (part == "orbiter_nose") orbiter_nose();
if (part == "orbiter_tail") orbiter_tail();
if (part == "booster_nose") booster_nose();
if (part == "booster_tail") booster_tail();
if (part == "front_mount") front_mount();
if (part == "rear_mount") rear_mount();

// TODO orbiter mount
