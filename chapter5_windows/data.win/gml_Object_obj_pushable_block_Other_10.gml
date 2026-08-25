if (stuck)
	exit;

if (global.interact == 0) {
	movedir = global.facing;
	ix = 0;
	iy = 0;
	confirm = 1 - reverse_functionality;

	if (movedir == 0) {
		ix = x + 2;
		iy = y + sprite_height + 2;
	}

	if (movedir == 1) {
		ix = x + sprite_width + 2;
		iy = y + 2;
	}

	if (movedir == 2) {
		ix = x + 2;
		iy = (y - sprite_height) + 2;
	}

	if (movedir == 3) {
		ix = (x - sprite_width) + 2;
		iy = y + 2;
	}

	if (collision_rectangle(ix, iy, ix + (sprite_width / 2), iy + (sprite_height / 2), obj_solidblock, false, true))
		confirm = 0;

	if (collision_rectangle(ix, iy, ix + (sprite_width / 2), iy + (sprite_height / 2), obj_interactablesolid, false, true))
		confirm = 0;

	var solidenemycollide = collision_rectangle(ix, iy, ix + (sprite_width / 2), iy + (sprite_height / 2), obj_solidenemy, false, true);

	if (collision_rectangle(ix, iy, ix + (sprite_width / 2), iy + (sprite_height / 2), obj_solidenemy_2, false, true))
		confirm = 0;

	if (solidenemycollide)
		confirm = reverse_functionality;

	snd_play(snd_noise);

	if (confirm == 1) {
		global.interact = 1;
		movecourse = 1;
		movetimer = 0;
	}
}
