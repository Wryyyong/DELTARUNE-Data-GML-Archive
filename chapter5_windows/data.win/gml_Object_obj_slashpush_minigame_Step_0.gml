with (obj_slashpusher) {
	if (minigame_tag != 0) {
		if (minigame_pos == 1) {
			sprite_index = spr_plat_slashpusher_circle;
			petal_sprite = 8463;
		} else if (minigame_pos == 2) {
			sprite_index = spr_plat_slashpusher_semiclosed_yellow;
			petal_sprite = 4905;
		} else {
			sprite_index = spr_plat_slashpusher_closed_yellow;
			petal_sprite = 3391;
		}
	}
}

if (i_ex(obj_plat_player)) {
	if (obj_plat_player.grounded && minigame_state == 5 && scr_trigcheck_ext("minigamewin", 910)) {
		finish_minigame();
	} else if (minigame_state > 0 && minigame_state <= 5 && obj_plat_player.grounded) {
		minigame_state = 0;
		snd_play(snd_wing);

		with (obj_slashpusher) {
			if (!visible) {
				with (instance_create_depth(x, y, depth, obj_flowerdie)) {
					speed = 3;
					image_blend = c_yellow;
					amount = 3;
				}

				image_xscale = 0;
				image_yscale = 0;
				visible = true;
				scr_lerpvar("image_xscale", 0, 2, 10, -1, "out");
				scr_lerpvar("image_yscale", 0, 2, 10, -1, "out");
			}

			minigame_state = 0;
			minigame_pos = minigame_tag;
		}
	} else if (minigame_state == 6) {
		with (obj_slashpusher) {
			visible = true;
			minigame_pos = 0;
		}
	}
}
