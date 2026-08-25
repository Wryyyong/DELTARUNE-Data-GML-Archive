scr_bullet_init();
image_speed = 0.5;

if (choose(0, 1) == 0)
	gravity_direction = 90;
else
	gravity_direction = 270;

gravity = 0.2 + random(0.1);
friction = 0.15;

if (x < obj_growtangle.x)
	hspeed = 1 + random(2);

if (x > obj_growtangle.x)
	hspeed = -1 - random(2);

damage = 92;
target = 4;
