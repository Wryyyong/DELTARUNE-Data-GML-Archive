if (!init)
	init = 1;

if (global.pause_plat)
	exit;

blurtimer++;

if (is_culled && y > (ystart + 300)) {
	instance_destroy();
	exit;
}

if (wind_direction == 1) {
	speed = 0;
	hspeed = 0;
	vspeed = -2;
	image_angle += wind_spin;
} else if (!force_direction) {
	var wind = scr_wind_direction();

	if (wind != wind_direction) {
		wind_direction = wind;
		var _s = speed;
		speed = 0;
		scr_lerpvar("direction", direction, wind * 90, 15);
		scr_delay_var("speed", _s, 15);
	}

	image_angle = direction;
} else if (homing) {
	if (con == 0) {
		if (y < (camera_get_view_y(view_camera[0]) + 60)) {
			image_angle = direction;
		} else {
			con = 1;
			hspeed = 0;
			vspeed = 0;
			scr_lerpvar("image_angle", image_angle, 990, 15, 3, "out");
			scr_lerpvar("x", x, obj_plat_player.x, 15, 3, "out");
			scr_delay_var("con", 2, 15);
		}
	} else if (con == 2) {
		con = 3;
		snd_play(snd_spearrise);
		hspeed = 0;
		scr_lerpvar("vspeed", vspeed, 8, 15, -1, "in");
	}
} else {
	if (target_player) {
		target_dir = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);
		direction = clamp(scr_approach(direction, target_dir, 2), 240, 310);
	}

	image_angle = direction;
}

timer++;

if ((timer % 4) == 0) {
	if (instance_exists(afterimage_system)) {
		afterimage_system.x = x;
		afterimage_system.y = y;
		particle_struct.image_angle = image_angle;
		particle_struct.image_xscale = image_xscale;
		particle_struct.image_yscale = image_yscale;
		particle_struct.image_alpha = image_alpha * 0.3;
		afterimage_system.emit(particle_struct);
	}
}
