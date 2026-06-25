if (!init) {
	if (!i_ex(obj_setup_music_loop_track))
		timer = 13;

	init = 1;
}

timer += 0.05;
timer = min(timer, 13);
