if (i_ex(obj_plat_floortex_FLOOR)) {
	if (sun_colour > 1) {
		obj_plat_floortex_FLOOR.suncolor_mode = true;
	} else {
		with (obj_plat_floortex_FLOOR)
			cliffcolor_mode = 1;
	}
}

if (sun_colour > 1) {
	function scr_rocklayercolour_start() {
		if (event_number == 0)
			pal_swap_set(spr_palette_cliffsuncol, obj_parallax_cliffs.sun_colour - 1, 0);
	}

	function scr_rocklayercolour_end() {
		pal_swap_reset();
	}

	for (var i = 0; i < array_length(suncolor_layer_names); i++) {
		layer_script_begin(suncolor_layer_names[i], scr_rocklayercolour_start);
		layer_script_end(suncolor_layer_names[i], scr_rocklayercolour_end);
	}
}

if (music_mode) {
	var musname = mus_get_name();

	if (musname == "cliff.ogg") {
		trackpos = audio_sound_get_track_position(global.currentsong[1]);

		if (trackpos >= 0 && trackpos < track_segment_1 && suny > music_sun_y_min)
			suny = music_sun_y_min;
		else if (trackpos >= track_segment_1 && trackpos < track_segment_2 && suny < 1)
			suny = 1;
		else if (trackpos >= track_segment_2 && trackpos < track_segment_3 && suny > music_sun_y_min)
			suny = music_sun_y_min;
		else if (trackpos >= track_segment_3 && suny < 1)
			suny = 1;
	} else if (musname == "rudebuster_boss.ogg" || musname == "meeting_flower.ogg" || musname == "Flowerman_Arrangement.ogg") {
		suny = 1;
	} else {
		suny = music_sun_y_min;
	}
}
