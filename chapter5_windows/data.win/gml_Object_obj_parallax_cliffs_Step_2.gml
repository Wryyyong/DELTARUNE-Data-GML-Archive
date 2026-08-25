var _bg = scr_battlebg_fullalpha();

if (!hidden_by_battle && _bg) {
	hidden_by_battle = true;

	if (visible)
		set_visible(false);
} else if (hidden_by_battle && !_bg) {
	hidden_by_battle = false;

	if (!visible)
		set_visible(true);
}

if (!visible)
	exit;

if (!global.pause_plat)
	timer++;

if (music_mode && sun_visible) {
	if (music_cache != global.currentsong[1]) {
		musname = mus_get_name();
		music_cache = global.currentsong[1];
	}

	if (musname == "cliff.ogg") {
		trackpos = audio_sound_get_track_position(global.currentsong[1]);

		if (trackpos >= 0 && trackpos < track_segment_1 && suny > music_sun_y_min)
			suny = lerp(suny, music_sun_y_min, music_sun_lerpspeed);
		else if (trackpos >= track_segment_1 && trackpos < track_segment_2 && suny < 1)
			suny = lerp(suny, 1, music_sun_lerpspeed);
		else if (trackpos >= track_segment_2 && trackpos < track_segment_3 && suny > music_sun_y_min)
			suny = lerp(suny, music_sun_y_min, music_sun_lerpspeed);
		else if (trackpos >= track_segment_3 && suny < 1)
			suny = lerp(suny, 1, music_sun_lerpspeed);

		pal_index = 1 - suny;
	} else if (musname == "rudebuster_boss.ogg" || musname == "meeting_flower.ogg" || musname == "Flowerman_Arrangement.ogg") {
		suny = lerp(suny, 1, music_sun_lerpspeed);
		pal_index = 1 - suny;
	} else {
		suny = lerp(suny, music_sun_y_min, music_sun_lerpspeed);
		pal_index = 1 - suny;
	}
}

if (!sun_visible)
	suny = scr_approach(suny, 0, 0.1);

if (non_music_shade_mode)
	pal_index = 1 - suny;

if (has_moving_sky) {
	sky.xoffset -= 0.6;
	sky3.xoffset -= 0.6;
	sky2.xoffset -= 1;
	layer_background_alpha(sky3.bgid, 4 * suny);
}
