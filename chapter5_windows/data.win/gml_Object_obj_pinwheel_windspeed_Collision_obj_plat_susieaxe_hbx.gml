var td = 90 - (90 * boostdir);

if (targetdirection == 0) {
}

if (targetdirection == 90) {
	boosting_up = true;
	td = 90;
}

with (obj_plat_windcontroller_new)
	flip_wind(0, td, 0);

with (obj_plat_windcontroller_new)
	boost_wind(other.boost_duration);

var last_bend = stem_bend_direction;
stem_bend_direction = boostdir;

if (boost_timer <= 0) {
	boost_timer = boost_duration + 8;
} else {
	boost_timer = boost_duration;

	if (last_bend != stem_bend_direction)
		boost_timer = boost_duration + 12;
}

if (windloop_sound == -4)
	windloop_sound = audio_play_sound_on(emitter, 647, 1, 30, 0);
