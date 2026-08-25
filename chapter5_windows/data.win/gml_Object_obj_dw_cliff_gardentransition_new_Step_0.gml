if (global.plot < 305) {
	with (obj_sunshadows)
		sunlight_alpha = obj_parallax_cliffs.suny;
}

if (i_ex(obj_mainchara_dash)) {
	with (obj_mainchara_dash) {
		if (!other.dashjump_height_changed && x > 3000) {
			other.dashjump_height_changed = 1;
			var _newY = other.dashjump_landingY;
			var _difference = abs(_newY - y);
			y += _difference;
			jumppos += _difference;

			with (obj_caterpillar_dash) {
				_difference = abs(_newY - y);
				y += _difference;
				jumppos += _difference;
			}
		}

		if (x >= 4090) {
			if (!stopping && !jumping) {
				snd_play(snd_wing);
				stopping = 1;
				var delay = 30;
				runspeed_max *= 0.8;
				scr_lerpvar("runspeed", runspeed * 0.8, 0, delay);
				scr_lerpvar("speed", speed * 0.8, 0, delay + 5);
				alarm[2] = delay + 5;
			}
		}
	}
}

if (!init) {
	init = 1;

	if (fromscene) {
		with (obj_mainchara) {
			dir = 1;
			var marker = scr_heromarker("kr", "ending");
			x = marker[0];
			y = marker[1];
		}

		with (obj_caterpillarchara) {
			if (name == "ralsei") {
				var marker = scr_heromarker("ra", "ending");
				x = marker[0];
				y = marker[1];
			} else {
				var marker = scr_heromarker("su", "ending");
				x = marker[0];
				y = marker[1];
			}

			scr_caterpillar_interpolate();
		}
	}

	if (global.plot < 305) {
		with (obj_sunshadows)
			sunlight_alpha = 0;
	}
}
