if (instance_number(obj_marker_z) > 0)
	exit;

if (state == 0) {
	state = 0.5;

	with (obj_floorcolour)
		on = true;

	startuptime = 3;
	global.interact = 1;
	image_index = 0;
	snd_play(snd_noise);
	snd_play(snd_coin);
}
