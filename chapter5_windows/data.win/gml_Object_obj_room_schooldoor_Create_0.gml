if (global.plot < 80) {
	with (obj_border_controller) {
		set_border(border_lw_town_morning, 1);
		show_border(0.05);
	}
}

with (obj_border_controller)
	_overlay_layers = [];

if (global.plot >= 80 && global.plot < 90) {
	scr_flag_set(1324, 1);
	var lw10_event = instance_create(0, 0, obj_ch5_LW10);

	if (!snd_is_playing(global.currentsong[1])) {
		global.currentsong[0] = snd_init("mus_birdnoise.ogg");
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
	}
}

if (scr_flag_get(1324) == 0) {
	var sunset = scr_marker(0, 0, spr_doorarea_sunsetoverlay);

	with (sunset) {
		image_alpha = 0.4;
		depth = 2000;
	}

	if (!snd_is_playing(global.currentsong[1])) {
		global.currentsong[0] = snd_init("mus_birdnoise.ogg");
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
	}
} else if (scr_flag_get(1324) == 3) {
	if (global.plot < 590)
		var town_convo = instance_create(0, 0, obj_ch5_LWF_town_schooldoor);
	else
		var credits_event = instance_create(0, 0, obj_credits_ch5_schooldoor);
}
