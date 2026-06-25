layer_set_visible("DEBUG_ASSETS", 0);
init = false;
treasurecon = 0;
clear_path_con = 0;

return_can_to_its_place = function(arg0) {
	var targ = -4;

	with (obj_wateringcan_pedestal) {
		if ((held_item_flag_index == 2 && arg0.y > 1400) || (held_item_flag_index == 1 && arg0.y < 1400)) {
			targ = self;
			break;
		}
	}

	with (arg0) {
		scr_jump_to_point(targ.x + (0.5 * targ.sprite_width), (targ.y + 8) - sprite_height, 12, 30, true);
		engaged = false;
		frozen = true;
		event_user(1);
		scr_lerpvar("image_angle", 0, 720, 30);

		if (y > targ.y) {
			scr_depth(self, 300);
			scr_delay_var("depth", targ.depth - 40, 29);
		} else {
			depth = targ.depth - 40;
		}

		scr_delay_var("sprite_index", 676, 30);
		scr_delay_var("x", targ.x + (0.5 * targ.sprite_width), 30);
		scr_delay_var("y", targ.y + 8, 30);
	}

	with (targ)
		scr_delay_var("helditem", arg0, 30);

	if (targ.held_item_flag >= 0)
		global.flag[targ.held_item_flag] = targ.held_item_flag_index;
};
