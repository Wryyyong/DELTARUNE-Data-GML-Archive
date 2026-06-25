event_inherited();
scr_platswap_init(self, false);
performs_culling_checks = true;
image_speed = 0;
con = 0;
is_targeted = false;

water = function(arg0) {
	if (arg0) {
		if (con > 0) {
			regrow_timer_memory = auto_regrow;
			auto_regrow = -1;
			event_user(0);
		}
	} else {
		if (con == 0) {
			on_water();
			snd_stop(snd_harp_strum);
			snd_play(snd_harp_strum, 0.6, 2);
		}

		con = max(con, 1);

		if (regrow_timer_memory > 0) {
			auto_regrow = regrow_timer_memory;
			regrow_timer_memory = -1;
		}
	}
};

special = false;
rem_blend = image_blend;
image_blend = c_white;

if (auto_regrow > 0 || starts_active)
	con = 2;

startcon = con;
auto_regrow_timer = 0;

get_cuttable = function() {
	return con > 0;
};

get_waterable = function() {
	return con == 0;
};
