if (targetmode_pause_trigger == 1) {
	targetmode_pause_trigger = 0;

	with (obj_plat_game)
		paused = 2;
}

if (targetmode_pause_trigger == -1) {
	targetmode_pause_trigger = 0;

	with (obj_plat_game)
		paused = false;
}
