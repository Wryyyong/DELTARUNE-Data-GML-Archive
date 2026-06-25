if (!init) {
	init = 1;

	if (scr_flag_get_ext(1310, 1)) {
		minigame_won = true;

		with (obj_slashpush_minigame) {
			finish_minigame();
			snd_stop(snd_won);
		}
	}
}

if (!pinkdone && global.flag[1454] < 40 && scr_flag_get_ext(1310, 1) == 1) {
	scr_flag_set_ext(1310, 0, 1);
	pinkdone = true;
}

if (!minigame_won && scr_flag_get_ext(1310, 1) == 1) {
	minigame_won = true;

	with (obj_slashpush_minigame)
		finish_minigame();
}
