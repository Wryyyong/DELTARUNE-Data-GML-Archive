if (!init) {
	init = true;

	if (!far_background)
		scr_plat_depthcast();
}

if (!global.pause_plat) {
	if (!far_background) {
		if (instance_exists(obj_platswap)) {
			if (obj_platswap.mode == 1 && depthinit != -1) {
				if (__floortex != -4) {
					scr_calculate_floortex_foreground_depth(__floortex, 0);
					floortex = __floortex;
				} else {
					scr_depth(self, depth_yoffset);
				}
			} else if (obj_platswap.mode == 0 && depthinit != 0) {
				scr_depth(self, depth_yoffset);
			}
		} else if (depthinit == -1) {
			scr_depth(self, depth_yoffset);
		}
	}

	if (instance_exists(hook)) {
		var last_position = position_lerp;

		if (hook.ralsei_ready || instance_exists(hook.shrub) || permastuck) {
			position_lerp = scr_approach(position_lerp, 1, 0.05);

			if (!permastuck && position_lerp == 1 && perma_hook_flag > 0) {
				permastuck = true;
				scr_flag_set_ext(perma_hook_flag, perma_hook_flagbit, 1);
			}
		} else {
			position_lerp = scr_approach(position_lerp, 0, 0.05);
		}

		var yanchor = hook_starting_height;
		var last_hook_y_offset = hook_y_offset;

		if (position_lerp != last_position)
			hook_y_offset = lerp(yanchor, (yanchor + sprite_height) - hook_starting_height - 8, ease_out_quad(position_lerp, 0, 1, 1));

		if (hook_y_offset != last_hook_y_offset) {
			colliders_need_generation = true;

			if (position_lerp == 1) {
				with (obj_talkbubble) {
					if (x >= other.bbox_left && x <= other.bbox_right && y >= other.bbox_top && y <= other.bbox_bottom)
						instance_destroy();
				}
			}
		}

		if (colliders_need_generation) {
			var plats = [];

			with (obj_plat_floor) {
				if (x < other.bbox_right && (x + sprite_width) >= other.bbox_left && y < other.bbox_bottom && (y + sprite_height) >= other.bbox_top)
					array_push(plats, self);
			}

			var undisturbed = true;

			for (var i = 0; i < array_length(plats); i++) {
				var p = plats[i];

				if (p.extflag == "shadowplatform_malleable") {
					if (p.y >= (y + hook_y_offset)) {
						p.mask_index = spr_plat_blankmask;
					} else if (p.mask_index == spr_plat_blankmask) {
						p.mask_index = p.sprite_index;

						with (p) {
							if (place_meeting(x, y, obj_plat_player)) {
								undisturbed = false;
								mask_index = spr_plat_blankmask;
							}
						}
					}
				}
			}

			if (undisturbed)
				colliders_need_generation = false;
		}
	}
}
