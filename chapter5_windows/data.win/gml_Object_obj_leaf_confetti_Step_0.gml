if (!init) {
	init = true;

	if (height_range < 0) {
		if (sprite_index != -4)
			height_range = abs(sprite_height);
		else
			height_range = 1;
	}
}

if (active) {
	var _top = y;
	var _bottom = y + height_range;

	for (i = 0; i < count; i++) {
		d = instance_create(x, _bottom, obj_confetti_overworld);
		d.direction = random_range(direction + (spread / 2), direction - (spread / 2));
		d.height = ((i + 1) / (count + 1)) * height_range;
		d.miny = miny;
		d.maxy = maxy;
		d.topdrop = topdrop;
		d.bottomdrop = bottomdrop;
		d.maxDepth = maxDepth;
		d.bottomless = bottomless;
		d.fade = fade;
		d.image_speed = 0.25;
		d.depth = depth;
		d.speed = random_range(8, 20) * strength;
		d.fallspeed = fallspeed;

		if (petals)
			d.sprite_index = choose(spr_petal_blue, spr_petal_blue2, spr_petal_blue3);
		else
			d.sprite_index = choose(spr_bush_leaf, spr_bush_leaf2, spr_bush_leaf3);

		d.image_blend = c_white;
		d.image_xscale = choose(2, -2);

		if (d.image_xscale < 0) {
			with (d)
				x -= sprite_width;
		}

		d.image_yscale = 2;
		d.leaf = true;

		if (start_depth != -1)
			d.start_depth = start_depth;
	}

	active = false;
} else {
	instance_destroy();
}
