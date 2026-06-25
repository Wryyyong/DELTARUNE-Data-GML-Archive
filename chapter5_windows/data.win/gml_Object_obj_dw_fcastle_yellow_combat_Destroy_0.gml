with (npc_aqua)
	instance_destroy();

with (obj_slashpusher) {
	if (draw_yellow) {
		draw_yellow = false;

		if (scr_flag_get_ext(1310, 0) == 0) {
			image_index = 0;
			image_angle = 90;
		}
	}
}
