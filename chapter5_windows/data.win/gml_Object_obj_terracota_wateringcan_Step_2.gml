if (i_ex(obj_heart) || i_ex(obj_moveheart)) {
	if (button2_h()) {
	} else {
		if (right_h()) {
			idealangle = -20;
			image_xscale = -1;
		}

		if (left_h()) {
			idealangle = 20;
			image_xscale = 1;
		}
	}

	if (i_ex(obj_heart)) {
		depth = obj_heart.depth + 2;

		if (image_xscale == -1)
			x = obj_heart.x + 16;

		if (image_xscale == 1)
			x = obj_heart.x + 5;

		y = obj_heart.y - 0;
	}

	if (i_ex(obj_moveheart)) {
		depth = obj_moveheart.depth + 2;

		if (image_xscale == -1)
			x = obj_heart.x + 16;

		if (image_xscale == 1)
			x = obj_heart.x + 5;

		y = obj_moveheart.y - 0;
	}

	var idealangle = 0;
	var idealimagealpha = 0.7;
	image_angle = lerp(image_angle, idealangle, 0.25);

	if (image_alpha < 1)
		image_alpha += 0.1;
} else {
	image_alpha = -0.4;
}

timer++;

if (timer > 5 && !i_ex(obj_terracota_wateringcan_bullet)) {
	if (image_xscale == 1)
		instance_create_depth(x - 12, y - 0, depth - 1, obj_terracota_wateringcan_bullet);

	if (image_xscale == -1)
		instance_create_depth(x + 12, y - 0, depth - 1, obj_terracota_wateringcan_bullet);
}

if (!slower) {
	with (obj_terracota_wateringcan_bullet)
		gravity = 0.45;
}

if (global.turntimer < 1)
	instance_destroy();
