if (instance_exists(fixate)) {
	x = fixate.x;
	y = fixate.y;
}

if (in_use && instance_exists(obj_plat_player)) {
	x = obj_plat_player.x;
	y = obj_plat_player.y;
	depth = obj_plat_player.depth;

	if (!timerstart) {
		snd_play(snd_petaldrain, 1, 1.2);
		timerstart = 1;
		var _petals = array_length(petal);

		for (var i = 0; i < _petals; i++) {
			if (instance_exists(petal[i])) {
				with (petal[i]) {
					dispersed = 1;
					direction = point_direction(owner.x, owner.y, x, y);
					speed = 12;
					friction = 0.2;
					scr_doom(id, 15);
					scr_lerpvar("image_alpha", 1, 0, 15);
				}
			}
		}

		array_delete(petal, 0, array_length(petal));
	}

	unequip = 0;
	recovering = 0;

	if (timer >= timermax && !got_new_petal) {
		time_idling++;

		if (time_idling >= 60 && border.letterbox_h == border.letterbox_hmax) {
			with (border)
				scr_lerpvar("letterbox_h", letterbox_h, letterbox_hmin, 10, 3, "inout");
		}
	} else {
		time_idling = 0;
		got_new_petal = false;

		if (border.letterbox_h <= border.letterbox_hmin) {
			with (border)
				scr_lerpvar("letterbox_h", letterbox_h, letterbox_hmax, 10, 3, "inout");
		}
	}

	time_since_drain++;
	var _drain = 0;

	if (_drain > 0)
		time_since_drain = 0;

	if (time_since_drain > 60 && timer < timermax) {
		if (timer < timermax) {
			timer = clamp(timer + 2, timer, timermax);

			if (timer == timermax)
				snd_play_pitch(snd_ominous_cancel, 1.1);
		}

		if ((global.time % 4) == 0)
			flash_white = flash_whitemax;

		if (timer < timermax && (global.time % 2) == 0) {
			var _pitch = lerp(0.5, 3, timer / timermax);
			audio_stop_sound(snd_petal_recover);
			snd_play_pitch(snd_petal_recover, _pitch);
		}
	}

	if (timerstart && ((!recovering && timer_toggle) || _drain)) {
		_drain = max(_drain, 1);
		timer = clamp(timer - _drain, 0, timermax);
	}
}
