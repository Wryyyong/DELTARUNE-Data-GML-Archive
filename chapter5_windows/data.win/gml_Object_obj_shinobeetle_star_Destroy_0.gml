if (hitplayer) {
	for (var i = 0; i < 8; i++) {
		with (instance_create_depth(x, y, depth - 1, obj_shinobeetle_smokecloud)) {
			image_xscale = 2;
			image_yscale = 2;
			image_index = i;
			image_speed = 0;
			direction = 45 + (i * 90);
			speed = 2 + random(1);
			image_alpha -= random(0.07);
		}
	}

	for (var i = 0; i < 8; i++) {
		with (instance_create_depth(x, y, depth - 1, obj_shinobeetle_smokecloud)) {
			image_xscale = 2;
			image_yscale = 2;
			image_index = i;
			image_speed = 0;
			direction = 10 + (i * 90);
			speed = 2 + random(1);
			image_alpha -= random(0.07);
		}
	}

	with (instance_create_depth(x, y, depth + 1, obj_shinobeetle_overworld)) {
		image_xscale = 2;
		image_yscale = image_xscale;
		x -= ((sprite_width / 2) - sprite_xoffset);
		y -= ((sprite_height / 2) - sprite_yoffset);
		image_index = image_number - 1;
		alarm[0] = 45;
	}
}
