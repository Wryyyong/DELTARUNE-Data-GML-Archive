con = -1;
_trigger = -4;

if (scr_flag_get(1324) == 0) {
	var sunset = scr_marker(0, 0, spr_schoollobby_sunsetoverlay);

	with (sunset) {
		image_alpha = 0.4;
		depth = 2000;
	}

	if (!snd_is_playing(global.currentsong[1])) {
		global.currentsong[0] = snd_init("mus_birdnoise.ogg");
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
	}
} else if (scr_flag_get(1324) == 3) {
	var sunset = scr_marker(0, 0, spr_schoollobby_sunsetoverlay);

	with (sunset) {
		image_alpha = 0.4;
		depth = 2000;
	}

	var town_convo = instance_create(0, 0, obj_ch5_LWF_town_schoollobby);
}

if (global.plot < 50) {
	if (scr_litemcheck(19) == 1 && scr_flag_get(1467) == 0) {
		con = 0;
		_trigger = instance_create(440, 360, obj_trigger);

		with (_trigger)
			image_xscale = 6;
	}
}

if (global.plot >= 90 && global.plot < 100)
	var lw11_event = instance_create(0, 0, obj_ch5_LW11);

var locker_readable = instance_create(50, 220, obj_readable_room1);

with (locker_readable)
	extflag = "dented_locker";
