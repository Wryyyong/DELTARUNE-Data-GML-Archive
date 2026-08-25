if (global.pause_plat) {
	if (last_speed == -4)
		last_speed = speed;

	speed = 0;
	exit;
} else {
	if (last_speed != -4) {
		speed = last_speed;
		last_speed = -4;
	}

	timer++;
}

if (instance_exists(obj_plat_windcontroller_new)) {
	if (obj_plat_windcontroller_new.winddirection != winddir) {
		image_alpha -= 0.05;
		speed = scr_approach(speed, 0, 0.1);

		if (image_alpha < 0)
			instance_destroy();
	} else {
		speed = scr_approach(speed, 7, 0.1);
		image_angle = direction;
		image_alpha = scr_approach(image_alpha, alpha, 0.02);
	}
}

if (timer >= timerend && !scr_onscreen(self)) {
	image_alpha -= 0.05;
	speed = scr_approach(speed, 0, 0.1);

	if (image_alpha < 0)
		instance_destroy();
}
