if (global.pause_plat)
	exit;

timer++;

if (con == 0) {
	if (timer == 1) {
		speed = 9;

		with (obj_knifewall_generator)
			randomize_aquasprite();

		snd_play(snd_wing, 0.5, 1 + (0.05 * index));
	}

	if (timer > 1) {
		speed = scr_approach(speed, 0, 1.2);
		image_alpha = scr_approach(image_alpha, 1, 0.05);
	}

	neutralized = 100;
	image_angle = direction;
}

if (con == 1) {
	damage = 25;
	contimer += 1;
	var _ty = ty;

	if (contimer < 60) {
		var dir = point_direction(x, y, tx, ty);

		if (direction < 90)
			dir -= 360;

		dir = scr_approach(direction, dir, 5);

		if (contimer < 15 || abs(dir - 270) < 90)
			direction = dir;
	}

	if (contimer < 30) {
		image_index = scr_approach(image_index, 6, 0.5);
		speed = scr_approach(speed, 0.5, 0.5);

		if (contimer == 30)
			image_xscale = -image_xscale;
	} else {
		image_index = scr_approach(image_index, 0, 0.5);
		speed = scr_approach(speed, spd, 0.2 + (0.01 * speed));
	}

	image_xscale = scr_approach(image_xscale, 2 * sign(image_xscale), 0.1);
	image_yscale = scr_approach(image_yscale, 2, 0.1);
	image_blend = merge_color(c_gray, c_white, min(timer / 50, 1));

	if (y > ty && neutralized <= 0) {
		neutralized = 100;
		scr_doom(self, 90);
	}

	image_angle = direction;
}

if (con < 3 && scr_wind_direction() == 90) {
	con = 3;
	gravity = 1;
	image_index = 0;
	gravity_direction = 90;
	scr_doom(self, 200);
}

if (con == 3)
	image_angle += (hspeed + vspeed);
