spin = 0;
spinspeed = 0;
wall_destroy = 1;
bottomfade = 0;
lifetime = 0;
maxlifetime = 90;
updateimageangle = 0;
timer = 0;
con = 0;
telegraph_alpha = 0;
donut_speed = 4 + irandom(2);
donut_gravity = 1.5;
image_alpha = 1;
image_xscale = 2;
image_yscale = 2;

if (!instance_exists(obj_heart))
	instance_destroy();
