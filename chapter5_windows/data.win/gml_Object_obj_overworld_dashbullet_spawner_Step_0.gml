if (con == 0) {
	if (place_meeting(x, y, obj_mainchara_dash)) {
		con = 1;

		if (rows[0] == 4) {
			var starwalker = instance_create(camerax() + (0.9 * camerawidth()), y + 8 + 80, obj_starwalker_overworld);
			starwalker.attackmode = 2;
			starwalker.mazemode = instance_exists(obj_dw_cliff_kawkawdash);
			starwalker.introcon = 2.1;

			if (starwalker.mazemode)
				starwalker.introcon = 1.1;

			with (starwalker) {
				volleymax = 22;

				if (mazemode)
					volleymax = 14;

				image_xscale = obj_mainchara_dash.image_xscale;
			}

			exit;
		}

		for (var i = 0; i < array_length(rows); i++) {
			with (instance_create(x + 200, y + 8 + (40 * rows[i]), obj_overworld_dashbullet)) {
				direction = 180;
				timermax = other.delay;
			}
		}
	}
}
