if (activated) {
	height_percent = min(height_percent + 0.12, 2);

	if (height_percent == 2) {
		with (instance_create(x, y, obj_chaseenemy)) {
			sprite_index = spr_kawkaw_small;
			alerted = 2;
			alertcon = 2;
			myencounter = 204;
			touchsprite = spr_kawkaw_small;
			chasetype = 3;
			ignoresolid = 0;
		}

		with (excl)
			instance_destroy();

		instance_destroy();
	}
} else if (point_distance(charaHeartX(), charaHeartY(), x + (sprite_width / 2), y + (sprite_height / 2)) < radius) {
	activated = true;
	excl = instance_create(x + (sprite_width / 2), y - 20, obj_excblcon);
	snd_play(snd_b);
}
