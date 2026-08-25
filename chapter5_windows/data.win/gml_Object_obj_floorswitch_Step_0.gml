if (init == 0) {
	if (custdepth != -1)
		depth = custdepth;

	sprite_index = sprite;

	if (globalflag != -1) {
		if (global.flag[globalflag]) {
			pressed = 1;
			pushonce = true;
		}
	}

	init = 1;
}

if (pressed == 0) {
	image_index = 0;
	var dopress = false;

	if (force_press)
		dopress = true;

	if (maincharapressable) {
		if (place_meeting(x, y, obj_mainchara))
			dopress = true;
	}

	if (place_meeting(x, y, obj_pushable_block))
		dopress = true;

	with (instance_place(x, y, obj_terracotta_stationary_overworld)) {
		if (puzzle_locked)
			dopress = true;
	}

	if (actorpressable) {
		if (place_meeting(x, y, obj_actor))
			dopress = true;
	}

	if (caterpressable) {
		if (place_meeting(x, y, obj_caterpillarchara))
			dopress = true;
	}

	if (enemypressable) {
		var scissor = instance_place(x, y, obj_scissor_flower_chaser_scissor);

		with (scissor) {
			if (!held)
				dopress = true;
		}

		var fox = instance_place(x, y, obj_overworld_foxbullet);

		with (fox) {
			if (!held && idling == 1)
				dopress = true;
		}
	}

	if (dopress) {
		if (globalflag != -1) {
			global.flag[globalflag] = 1;

			with (obj_floorspike)
				event_user(0);
		}

		switch (actsound) {
			case 0:
			case -4:
				break;

			default:
				snd_play(snd_spearappear, 0.6, 1.2);
				snd_play(snd_spearappear, 0.8, 1.4);
				snd_play(snd_noise, 0.6);
				break;
		}

		presscount++;
		event_user(0);
		pressed = 1;
	}
}

if (pressed) {
	image_index = 1;

	if (!pushonce) {
		var stillpressed = false;

		if (maincharapressable) {
			if (place_meeting(x, y, obj_mainchara))
				stillpressed = true;
		}

		if (place_meeting(x, y, obj_pushable_block))
			stillpressed = true;

		with (instance_place(x, y, obj_terracotta_stationary_overworld)) {
			if (puzzle_locked)
				stillpressed = true;
		}

		if (actorpressable) {
			if (place_meeting(x, y, obj_actor))
				stillpressed = true;
		}

		if (caterpressable) {
			if (place_meeting(x, y, obj_caterpillarchara))
				stillpressed = true;
		}

		if (enemypressable) {
			var scissor = instance_place(x, y, obj_scissor_flower_chaser_scissor);

			with (scissor) {
				if (!held)
					stillpressed = true;
			}

			var fox = instance_place(x, y, obj_overworld_foxbullet);

			with (fox) {
				if (!held && idling == 1)
					stillpressed = true;
			}
		}

		if (!stillpressed) {
			switch (actsound) {
				case 0:
				default:
					snd_play(snd_noise, 1, 0.8);
					break;
			}

			pressed = false;
			is_targeted = false;
			con = 1;
		}
	}
}
