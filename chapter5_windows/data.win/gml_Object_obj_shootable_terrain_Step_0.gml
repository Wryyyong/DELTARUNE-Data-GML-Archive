if (init == 0) {
	init = true;

	if (has_flower) {
		var struc = {
			image_xscale: 4,
			image_yscale: 4
		};
		flower = instance_create_depth(x + (0.5 * sprite_width), y + sprite_height, depth, obj_plat_blueflower, struc);
		flower.has_coin = false;
		flower.image_yscale *= -1;
	}
}

if (!is_being_shot && has_flower && image_index == 0) {
	if (!instance_exists(flower))
		get_shot();

	with (flower) {
		if (con != 0) {
			with (other)
				get_shot();
		}
	}
}

if (active_timer > 0 && !global.pause_plat) {
	active_timer--;
	spawn_debris(random_range(1, 2));
	spawn_debris(random_range(3, 5));

	if (active_timer <= 0) {
		has_active_plat = false;
		destroy_platform();
		snd_play(snd_kikkyshift, 1, 1);

		repeat (30)
			spawn_debris(random_range(1, 2));

		repeat (5)
			spawn_debris(random_range(3, 5));
	}
}

if (explodetimer > 0 && !global.pause_plat) {
	explodetimer--;

	if (chargesound != -4) {
		snd_volume(chargesound, lerp(0.1, 0.7, (25 - (explodetimer - 5)) / 25), 0);
		snd_pitch(chargesound, lerp(0.5, 1, (25 - (explodetimer - 5)) / 25));
	}

	if (explodetimer == 0) {
		active_timer = 30;
		image_index = 1;
		var _y = (bbox_bottom + bbox_top) / 2;
		var ang = 0;

		repeat (30)
			spawn_debris(random_range(1, 2));

		repeat (5)
			spawn_debris(random_range(3, 5));

		snd_play(snd_punchheavythunder);
		snd_play(snd_kikkyshift);
		is_being_shot = false;
	}
}
