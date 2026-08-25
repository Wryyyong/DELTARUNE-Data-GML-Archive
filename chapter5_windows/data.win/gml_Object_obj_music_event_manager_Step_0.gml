if (track1_instance == -4)
	exit;

var oldtrackpos = trackpos;
trackpos = audio_sound_get_track_position(track1_instance);
var _rhythm = i_ex(obj_rhythmgame);

if (_rhythm)
	trackpos = obj_rhythmgame.trackpos;
else
	trackpos = audio_sound_get_track_position(track1_instance);

if (oldtrackpos > trackpos && loop) {
	con = 0;
	next_beat = scr_ceil_to_beat((trackpos + 0.001) - delta_time, bpm, 1, beat_offset * (60 / bpm));

	while (con < event_count && trackpos > event_time[con])
		con++;
}

if (con < event_count && trackpos >= event_time[con]) {
	while (con < event_count && trackpos >= event_time[con]) {
		if (event_var[con] == "event") {
			with (event_id[con])
				event_user(other.event_value[con]);
		} else {
			variable_instance_set(event_id[con], event_var[con], event_value[con]);
		}

		con++;
	}
}

if (beat_event && trackpos >= next_beat) {
	if (beat_var == "event") {
		with (beat_id)
			event_user(other.beat_value);
	} else {
		variable_instance_set(beat_id, beat_var, beat_value);
	}

	if ((signature % 1) == 0.5) {
		var _beat = 60 / bpm;
		var _measure_length = signature * _beat;
		var _barcount = floor(((trackpos - time_offset) + (_beat / 2)) / _measure_length);

		if ((_barcount % 2) == 1)
			offbeat = _beat / 2;
		else
			offbeat = 0;
	}

	next_beat = scr_ceil_to_beat(trackpos + 0.001, bpm, 1, (beat_offset * (60 / bpm)) - time_offset - offbeat);
}

if (loop && auto_loop && loop_end > 0 && trackpos >= loop_end)
	audio_sound_set_track_position(track1_instance, loop_start + (trackpos - loop_end));
