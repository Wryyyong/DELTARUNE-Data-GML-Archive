minigame_state = 0;

scr_update = function() {
	with (obj_slashpusher) {
		minigame_pos -= 1;

		if (minigame_pos == 1)
			scr_shakeobj();
	}

	minigame_state++;
	snd_play_pitch(snd_metalhit, 0.6 + (0.2 * minigame_state));
};

finish_minigame = function() {
	if (minigame_state != 6) {
		snd_play(snd_won);
		minigame_state = 6;

		with (obj_slashpusher) {
			sprite_index = spr_plat_slashpusher_circle;
			petal_sprite = 8478;
			minigame_pos = 0;
			minigame_tag = 0;
		}
	}
};
