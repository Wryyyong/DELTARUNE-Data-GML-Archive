if (i_ex(obj_plat_player)) {
	if (scr_trigcheck_ext("goMode", 912) && con == 0) {
		con++;

		with (obj_plat_bullet_emitter)
			timer = 0;
	}

	with (obj_plat_player) {
		if (fallen_in_pit)
			other.con = 0;
	}
}

if (con == 0) {
	if (i_ex(obj_slashpusher)) {
		with (obj_slashpusher) {
			if (triggered_move) {
				x = start_x;
				move_speed = 0;
			}
		}
	}
}

if (con == 1) {
	if (i_ex(obj_slashpusher)) {
		with (obj_slashpusher) {
			if (triggered_move)
				move_speed = -5;
		}
	}
}
