timer++;

if (timer > 14)
	image_alpha -= 0.1;

if (image_alpha < 0)
	instance_destroy();

if (dir == -1)
	image_angle += angle_speed;

if (dir == 1)
	image_angle -= angle_speed;

if (global.turntimer < 1)
	instance_destroy();
