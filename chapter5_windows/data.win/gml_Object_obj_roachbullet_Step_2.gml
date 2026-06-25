if (hspeed < 0)
	image_angle = 180;

if (global.turntimer < 1)
	instance_destroy();

if (y < ((obj_growtangle.y + 10) - (obj_growtangle.sprite_height / 2)))
	instance_destroy();

if (y > ((obj_growtangle.y - 10) + (obj_growtangle.sprite_height / 2)))
	instance_destroy();
