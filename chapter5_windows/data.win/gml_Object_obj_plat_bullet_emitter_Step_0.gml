if (global.pause_plat)
	exit;

if (!instance_exists(obj_plat_player))
	exit;

if (active) {
	timer += attackspeed;

	if (patterntype == 0) {
		if (timer >= 30) {
			timer -= 30;

			if (shoot_once)
				active = 0;

			var next_angle = shoot_angle + (shoot_angle_difference * sign(image_xscale));

			for (var i = 0; i < bullet_burst; i++) {
				var j = i - ((0.5 * bullet_burst) - 0.5);
				shoot_angle = next_angle + ((j * bullet_burst_angle) / bullet_burst);
				event_user(0);
			}

			shoot_angle = next_angle;
		}
	} else if (patterntype == 1) {
		if (timer >= 30) {
			timer -= 30;

			if (shoot_once)
				active = 0;

			var next_angle = shoot_angle + (shoot_angle_difference * sign(image_xscale));

			for (var i = 0; i < bullet_burst; i++) {
				var j = i - ((0.5 * bullet_burst) - 0.5);
				shoot_angle = next_angle + ((j * bullet_burst_angle) / bullet_burst);
				event_user(0);
				shoot_angle += 180;
				event_user(0);
			}

			shoot_angle = next_angle;
		}
	} else if (patterntype == 2) {
		if (timer >= 30) {
			timer -= 30;

			if (shoot_once)
				active = 0;

			var next_angle = shoot_angle + (shoot_angle_difference * sign(image_xscale));

			for (var i = 0; i < bullet_burst; i++) {
				var j = i - ((0.5 * bullet_burst) - 0.5);
				shoot_angle = next_angle + ((j * bullet_burst_angle) / bullet_burst);
				event_user(0);
				shoot_angle += 120;
				event_user(0);
				shoot_angle += 120;
				event_user(0);
			}

			shoot_angle = next_angle;
		}
	} else if (patterntype == 3) {
		if (timer >= 30) {
			timer -= 30;

			if (shoot_once)
				active = 0;

			var next_angle = shoot_angle + (shoot_angle_difference * sign(image_xscale));

			for (var i = 0; i < bullet_burst; i++) {
				var j = i - ((0.5 * bullet_burst) - 0.5);
				shoot_angle = next_angle + ((j * bullet_burst_angle) / bullet_burst);
				event_user(0);
				shoot_angle += 90;
				event_user(0);
				shoot_angle += 90;
				event_user(0);
				shoot_angle += 90;
				event_user(0);
			}

			shoot_angle = next_angle;
		}
	}
}
