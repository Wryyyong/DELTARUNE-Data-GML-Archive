if (target_alpha != image_alpha)
	image_alpha = scr_movetowards(image_alpha, target_alpha, 0.1);

if (!init) {
	if (array_length(notetime) != array_length(noteend)) {
		var _notlen = array_length(notetime);
		var _endlen = array_length(noteend);
		scr_debug_print("array length mismatch (" + string(_notlen) + "/" + string(_endlen) + ")");
	}

	quickstart = true;
	init = true;
}

if (i_ex(obj_flowery_enemy) && !i_ex(obj_dw_fcastle_flowerclimb)) {
	battle_started = true;
	var _truetrackpos = audio_sound_get_track_position(global.batmusic[1]);

	if (_truetrackpos != 0)
		trackpos = _truetrackpos;
	else
		trackpos = scr_loop(trackpos + (delta_time / 1000000), song_length);

	if (trackpos < last_trackpos) {
		beat_index = 0;
		noteindex = 0;
	}

	last_trackpos = trackpos;

	if (beat_index < beat_count && trackpos > beattime[beat_index]) {
		beat = 1;
		beat_index++;
	} else if (beat > 0) {
		beat = clamp01(beat - (delta_time / 1000000 / (60 / bpm)));
	}
} else if (battle_started && image_alpha != 0) {
	trackpos = scr_loop(trackpos + (delta_time / 1000000), song_length);
	target_alpha = 0;
}
