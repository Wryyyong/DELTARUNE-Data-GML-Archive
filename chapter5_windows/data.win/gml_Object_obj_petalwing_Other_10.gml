if (!in_use) {
	with (obj_platswap) {
		event_user(0);
		other.fixate = prop_player;
	}

	if (instance_exists(fixate)) {
		x = fixate.x;
		y = fixate.y;
	}

	in_use = 1;
	timerstart = 0;
	timer = timermax;
	audio_stop_sound(snd_grab);
	snd_play_pitch(snd_grab, 1.25);
	flash_white = flash_whitemax;
	scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);
	var _petals = 10;

	for (var i = 0; i < _petals; i++) {
		petal[i] = instance_create_depth(x, y, depth, obj_petal);

		with (petal[i]) {
			owner = other.id;
			var _timex = 50 + irandom(20);
			var _timey = 50 + irandom(20);
			fx = (2 * pi) / _timex;
			fy = (2 * pi) / _timey;
			a = 0;
			scr_lerpvar("ay", 0, 60, obj_platswap.transition_timemax, 2, "out");
			scr_lerpvar("ax", 0, 60, obj_platswap.transition_timemax, 2, "out");
			t = 0 + lerp(0, _timex, i / _petals);
			image_angle = irandom(360);
		}
	}
}
