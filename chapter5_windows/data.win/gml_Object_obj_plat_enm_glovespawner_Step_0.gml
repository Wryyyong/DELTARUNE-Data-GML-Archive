if (!instance_exists(obj_plat_player))
	exit;

if (global.pause_plat)
	exit;

if (!init) {
	scr_plat_wallcast();
	init = 1;
}

if (!scr_onscreen_tolerance(self, 40))
	exit;

if (movepattern == 5)
	depth = 1529000;

if (con == 0) {
	if (!i_ex(active_glove))
		timer++;

	su_act.blocked = true;

	if (spawntype == 0) {
		if (timer == 52)
			image_speed = 0.5;

		if (timer >= 60) {
			image_speed = 0;
			image_index = image_number - 1;
			try_spawn_glove();
		}
	} else if (spawntype == 1) {
	}
}
