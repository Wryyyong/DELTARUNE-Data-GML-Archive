if (global.interact == 0) {
	myinteract = 3;
	var success = false;

	with (obj_pushable_block) {
		if (!stuck) {
			x = xstart;
			y = ystart;
			success = true;
		}
	}

	with (obj_scissor_flower_chaser_scissor) {
		if ((con != 3.5 || !scr_onscreen(self)) && con < 99) {
			con = 3;
			timer = 999;
			success = true;
			var gm = scr_genmarker(other.special_extflag);

			if (instance_exists(gm)) {
				xstart = gm.x + 20;
				ystart = gm.y + 20;
				target_x = xstart;
				target_y = ystart;
				startdirection = 0;
			}
		}
	}

	with (obj_waterable_flower_small) {
		is_targeted = false;

		if (con != startcon) {
			con = startcon;
			success = true;
		}
	}

	var spawn_scissors = false;

	with (obj_genmarker) {
		if (extflag == "scissor") {
			spawn_scissors = true;
			break;
		}
	}

	if (spawn_scissors) {
		with (obj_script_delayed)
			instance_destroy();

		with (obj_scissor_flower_chaser_scissor)
			instance_destroy();

		with (obj_waterable_flower_small) {
			if (starts_active) {
				con = 2;
				success = true;
			}
		}

		var flower_delay = 10;
		var genmarkers = [];

		with (instance_place(x, y, obj_flower_arena_puzzle_manager))
			reset_puzzle_values();

		with (obj_genmarker) {
			if (extflag == "scissor" && scr_onscreen(self))
				array_push(genmarkers, self);
		}

		var alen = array_length(genmarkers);

		for (var i = 0; i < alen; i++) {
			scr_script_delayed(spawn_scissor, flower_delay, genmarkers[i].x, genmarkers[i].y, genmarkers[i].image_blend, genmarkers[i].image_angle);
			flower_delay += 50;
		}
	}

	if (success) {
		bellcon = 1;
		snd_play(snd_bell);
	}

	if (instance_exists(obj_starwalker_overworld)) {
		bellcon = 1;
		myinteract = 0;
		image_speed = 0.25;

		with (obj_overworldbulletparent) {
			active = 0;
			instance_destroy();
		}

		snd_play(snd_bell);

		if (global.flag[1309] == 0) {
			with (obj_genmarker) {
				if (extflag == "tropical") {
					with (instance_create(x, y, obj_npc_sign))
						sprite_index = spr_npc_tropicalstarwalker;
				}
			}
		}

		global.flag[1309] = 1;

		if (obj_starwalker_overworld.beatcon < 1) {
			with (obj_starwalker_overworld) {
				visible = 0;
				beatcon = 1;
				beattimer = 0;

				with (obj_mainchara)
					battlemode = 0;

				dead = instance_create(x - 92, y - 74, obj_starwalker_battle);

				with (dead) {
					walkcon = 1;
					walktimer = 0;
					depth = other.depth;
				}

				with (shadow)
					instance_destroy();

				with (obj_dw_garden_starwalkerdash)
					chest_bounce();
			}
		}
	}
}
