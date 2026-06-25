if (!init) {
	lastx[0] = x;
	lasty[0] = y;
	lastx[1] = x;
	lastx[1] = y;
}

if (floorhit) {
	height = scr_movetowards(height, 0.5, 0.1);
	width = scr_movetowards(width, 2, 0.1);
	gravity = 0.1;

	if ((y - height) > (obj_growtangle.y + 80))
		instance_destroy();

	exit;
} else {
	lastx[1] = lastx[0];
	lasty[1] = lasty[0];
	lastx[0] = x;
	lasty[0] = y;
}

if (y > (obj_growtangle.y + 70)) {
	y = obj_growtangle.y + 70;

	if (wallhit) {
		if (x < obj_growtangle.x)
			hspeed = vspeed;
		else
			hspeed = -vspeed;
	}

	vspeed = 0;
	gravity = 0.1;
	hspeed /= 2;
	friction = 0.2;
	image_angle = 0;
	width = x;
	floorhit = true;
}

if (y < (obj_growtangle.y - 71) && vspeed < 0) {
	vspeed = 0;
	friction = 0.2;
	gravity = 0.1;
	y = obj_growtangle.y - 71;
}

if (!wallhit && gravity < 0.5 && vspeed > 0 && y > ((obj_growtangle.y - 70) + (height / 2))) {
	gravity = 0.5;
	friction = 0;
}

if (!floorhit && (x < (obj_growtangle.x - 70) || x > (obj_growtangle.x + 70))) {
	hspeed = 0;
	vspeed /= 2;

	if (x < obj_growtangle.x)
		x = obj_growtangle.x - 70;
	else
		x = obj_growtangle.x + 70;

	gravity = 0.5;
	friction = 0.3;
	wallhit = true;
}
