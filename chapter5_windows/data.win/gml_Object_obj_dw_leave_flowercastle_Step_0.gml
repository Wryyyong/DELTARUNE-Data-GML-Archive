if (con == 10) {
	mus_volume(global.currentsong[1], 0, 30);
	duration = 8;
	kr_actor.__x = kris_x + 6;
	kr_actor.__y = (kris_y + 20) - 6;

	with (kr_actor) {
		fun = 1;
		auto_facing = false;
		auto_walk = false;
		auto_depth = false;
		sprite_index = spr_kris_shoved;
		scr_move_to_point_over_time(__x, __y, other.duration);
		depth = 496000;
	}

	su_actor.__x = sus_x;
	su_actor.__y = (sus_y + 8) - 6;

	with (su_actor) {
		auto_facing = false;
		auto_walk = false;
		auto_depth = false;
		sprite_index = spr_susie_shoved;
		scr_move_to_point_over_time(__x, __y, other.duration);
		depth = 497000;
	}

	contimer = 0;
	con = 11;
}

if (con == 11) {
	contimer++;

	if (contimer >= (duration + 1)) {
		con = 1;

		with (obj_actor) {
			if (name == "susie")
				visible = 0;

			if (name == "kris")
				visible = 0;
		}

		with (obj_dw_leave_flowercastle) {
			if (bottom == 1)
				draw_kris = 1;
		}

		with (obj_dw_leave_flowercastle) {
			if (bottom == 1)
				con = 15;
			else
				con = 1;
		}
	}
}

if (stopcon == 2 && !d_ex()) {
	stopcon = 1;
	global.interact = 0;
}
