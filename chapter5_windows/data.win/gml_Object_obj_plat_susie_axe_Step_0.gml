if (hitstop > 0 || global.pause_plat) {
	scr_pause_alarms();
	exit;
}

image_angle -= (sign(image_xscale) * 45);

if (retreat) {
	if (instance_exists(owner)) {
		var dir = point_direction(x, y, owner.x, owner.y);
		rspeed++;
		motion_add(dir, rspeed / 10);
		direction += (angle_difference(dir, direction) / 7);

		if (instance_place(x, y, owner)) {
			owner.axe = -4;
			owner.attacking = 0;
			instance_destroy();
		}
	} else {
		instance_destroy();
	}
}
