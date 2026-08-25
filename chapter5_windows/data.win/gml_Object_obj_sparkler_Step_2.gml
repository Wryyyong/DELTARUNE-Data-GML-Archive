if (instance_exists(follow)) {
	amount += rate;

	if (amount > 0) {
		repeat (floor(amount)) {
			var _col = rainbow[rainbow_pos];

			if (fixedCol != -1)
				_col = fixedCol;

			instance_create_depth(condense + follow.bbox_left + random(follow.sprite_width - (condense * 2)), condense + follow.bbox_top + random(follow.sprite_height - (condense * 2)), depth, obj_sparkle_fake_particle, {
				image_blend: _col,
				image_xscale: 2,
				image_yscale: 2,
				image_speed: 0.15 + random(0.1)
			});
			rainbow_pos++;

			if (rainbow_pos > 6)
				rainbow_pos = 0;

			amount--;
		}
	}

	time--;

	if (time <= 0)
		instance_destroy();
} else {
	instance_destroy();
}
