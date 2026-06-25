if (!instance_exists(obj_plat_player))
	scr_flower_despwn();

if (global.pause_plat) {
	scr_pause_alarms();
	exit;
}

if (con == 0) {
	vspeed = -5;
	image_angle += rotation_speed;
}

if (x < (camerax() + (0.05 * camerawidth()))) {
	if (hspeed < 0) {
		rotation_speed *= -0.9;
		hspeed = -hspeed;
	}
}

if (x > (camerax() + (0.95 * camerawidth()))) {
	if (hspeed > 0) {
		rotation_speed *= -0.9;
		hspeed = -hspeed;
	}
}

hit--;

if (con == 1) {
	image_index = 1;
	timer += 1;
	vspeed += 0.3;
	image_angle += rotation_speed;
	rotation_speed *= 0.98;

	if (timer < 60 && (timer % 4) == 0)
		scr_plat_makecoins(x, y, 1, 90, 45, 8, 4);
}

if (y > (cameray() + cameraheight() + 60))
	instance_destroy();
