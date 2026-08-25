if (!i_ex(obj_plat_player))
	exit;

if (!place_meeting(x, y, obj_plat_playerheart))
	exit;

if (active) {
	timer += attackspeed;

	if (patterntype == 0) {
		if (timer >= 30) {
			var angle_min = pattern_var_1;
			var angle_max = pattern_var_2;
			timer -= 30;

			for (var i = 0; i < bullet_burst; i++) {
				xx = random_range(camerax(), camerax() + camerawidth());
				yy = cameray() - 32;
				shoot_angle = 270 + random_range(angle_min, angle_max);
				event_user(0);
			}
		}
	}
}
