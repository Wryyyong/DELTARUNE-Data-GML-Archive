event_inherited();

if (!global.pause_plat) {
	if (bounce_timer > 0)
		bounce_timer--;

	if (slowing_down) {
		accel = scr_approach(accel, 0, 0.1);
		hspeed = scr_approach(hspeed, 0, 0.1);
		angle_buildup = scr_approach(angle_buildup, 0, 0.5);
	}

	hspeed += accel;
	angle_buildup = clamp(angle_buildup + (0.1 * hspeed), -15, 15);
	image_speed = clamp(abs(angle_buildup) - abs(hspeed), 0.1, 0.25);

	if (bounce_timer > 0)
		image_xscale = 4 + cos((bounce_timer / 5) * pi);

	vspeed = scr_approach(vspeed, 2 + (0.1 * abs(angle_buildup)), 0.1);
} else {
	image_speed = 0;
}

image_angle = angle_buildup;
