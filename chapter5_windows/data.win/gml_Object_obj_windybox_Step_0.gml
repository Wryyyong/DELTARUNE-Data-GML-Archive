scaler = scr_approach_curve(scaler, 1, 50, 0.01);

with (obj_heart) {
	if (!place_meeting(x - 1, y, obj_battlesolid))
		x -= (1 * max(0, other.scaler));
}

if (global.turntimer < 1) {
	snd_stop(wind_sound);
	snd_free(wind_sound);
	instance_destroy();
}
