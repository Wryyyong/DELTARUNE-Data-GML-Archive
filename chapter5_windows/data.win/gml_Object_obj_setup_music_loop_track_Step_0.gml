if (introtrack && looptrack) {
	if (introname == mus_get_name(global.currentsong[0])) {
		trackpos = audio_sound_get_track_position(global.currentsong[1]);
		debug_print_persistent("music pos", "pos: " + string(trackpos));

		if (snd_is_playing(introtrack)) {
			if (audio_sound_length(introtrack) <= (trackpos + (1/30))) {
				global.currentsong[0] = looptrack;
				global.currentsong[1] = mus_loop_ext(global.currentsong[0], volume, pitch);
			}
		} else {
			scr_debug_print("failsafe triggered");
			global.currentsong[0] = looptrack;
			global.currentsong[1] = mus_loop_ext(global.currentsong[0], volume, pitch);
		}
	} else {
		if (loopname != mus_get_name(global.currentsong[0]))
			snd_free(looptrack);

		snd_free(introtrack);
		instance_destroy(self);
	}
}
