function scr_platmode_paused(arg0 = true) {
	if (i_ex(obj_platswap)) {
		if (obj_platswap.transition_time > 0) {
			if (arg0) {
				x -= hspeed;
				y -= vspeed;
			}

			return true;
		}
	}

	return false;
}
