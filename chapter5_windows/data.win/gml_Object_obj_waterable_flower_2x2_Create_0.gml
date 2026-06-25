event_inherited();
special = true;

water = function(arg0) {
	if (arg0) {
		if (con > 0) {
			regrow_timer_memory = auto_regrow;
			auto_regrow = -1;
			event_user(0);
		}
	} else if (!place_meeting(x, y, obj_scissor_flower_chaser_scissor)) {
		if (con == 0) {
			on_water();
			snd_stop(snd_harp_strum);
			snd_play(snd_harp_strum, 0.6, 2);
			con = 0.1;
			scr_delay_var("con", 1, 2);
		}

		if (regrow_timer_memory > 0) {
			auto_regrow = regrow_timer_memory;
			regrow_timer_memory = -1;
		}
	}
};
