t++;

if (owner != -4 && !instance_place(x, y, owner) && t >= 1)
	instance_destroy();

if (!controllerimmune) {
	if (i_ex(obj_plat_windcontroller_new)) {
		if (obj_plat_windcontroller_new.winddirection == -1) {
			direction = scr_angle_lerp(direction, 270, 0.3);
			speed = lerp(speed, 0.2, 0.3);
		} else {
			direction = scr_angle_lerp(direction, obj_plat_windcontroller_new.winddirection, 0.3);
			speed = lerp(speed, startspeed * obj_plat_windcontroller_new.strength, 0.3);
		}

		image_angle = direction;
	}
}
