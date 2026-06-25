if (!init) {
	init = 1;

	if (global.plot < 400) {
		with (obj_shortcut_door)
			instance_destroy();
	}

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
}

if (instance_exists(obj_mainchara))
	obj_mainchara.climb_with_caterpillars = true;

with (obj_climb_kris)
	show_tutorial = scr_trigcheck_ext("tutorial", self);

sintime += 0.05;
