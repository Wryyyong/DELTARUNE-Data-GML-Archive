if (in_phase) {
	var attracting = attractlist[clamp(currentphase - 1, 0, array_length(attractlist) - 1)];

	if (attracting != "nobody") {
		var _char_exists = -1;

		if (global.interact != 1) {
			with (obj_caterpillarchara) {
				if (name == attracting) {
					_char_exists = id;
					image_alpha = 0;
					follow = 1;
					fun = 0;
				}
			}
		}

		if (_char_exists != -1) {
			if (active_marker == -1) {
				with (obj_marker_z) {
					if (variable_instance_exists(id, "name") && name == ("attract_" + attracting))
						other.active_marker = id;
				}

				if (active_marker == -1) {
					active_marker = scr_dark_marker(_char_exists.x, _char_exists.y, _char_exists.sprite_index);

					with (active_marker) {
						alerted = false;
						readytogo = 0;
						instance_change(obj_marker_z, true);
						movedthisframe = false;
						name = "attract_" + attracting;
						stepper = true;
						puzzle_id = other.puzzle_id;
						returnmode = false;
						mycaterpillar = _char_exists;
						tx = other.x;
						ty = (other.y - sprite_height) + 16;
						dir = 0;
						walktimer = 0;
						jumping = false;
						usprite = _char_exists.usprite;
						dsprite = _char_exists.dsprite;
						lsprite = _char_exists.lsprite;
						rsprite = _char_exists.rsprite;

						if (attracting == "susie")
							walkspeed = 5;

						if (attracting == "ralsei") {
							walkspeed = 8;

							if (global.flag[1311] == 1)
								ty += 4;
						}
					}
				}
			} else {
				with (active_marker) {
					if (alerted == false) {
						alerted = true;
						scr_emote("!", 10);
					} else if (readytogo < 15) {
						readytogo++;
					} else {
						returnmode = false;
						tx = other.x;
						ty = (other.y - sprite_height) + 16;
						jumping = false;

						if (name == "attract_ralsei" && global.flag[1311] == 1)
							ty += 4;
					}
				}
			}
		}
	}

	if (stepbuffer > 0) {
		stepbuffer--;
	} else if (pressed) {
		pressed = false;
		sprite_index = spr_glowtile_step;
	}
} else {
	if (cutscene_mode == 0)
		sprite_index = spr_glowtile_off;

	pressed = false;
	is_targeted = false;
	active_marker = -1;
}

if (cutscene_mode != 0) {
	mask_index = spr_glowtile_on_w;

	if (cutscene_mode == 1)
		sprite_index = spr_glowtile_step;

	if (cutscene_mode == 2) {
		sprite_index = spr_glowtile_on_w;
		image_index = 0;
		image_speed = 0;
	}
} else {
	mask_index = sprite_index;
}

con = in_phase;
