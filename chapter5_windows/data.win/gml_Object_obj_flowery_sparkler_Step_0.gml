if (!init) {
	if (target != -4) {
		init = true;
	} else {
		with (obj_actor) {
			if (name == "flowery" || name == "flowery_jacket") {
				other.target = id;
				other.init = true;
				scr_debug_print("found!!");
				break;
			}
		}
	}
}
