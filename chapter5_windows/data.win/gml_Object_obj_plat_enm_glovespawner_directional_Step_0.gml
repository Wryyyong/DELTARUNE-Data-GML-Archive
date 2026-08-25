if (!instance_exists(obj_plat_player)) {
	scr_flower_despwn();
	exit;
}

if (global.pause_plat)
	exit;

if (!init) {
	scr_plat_wallcast();
	init = 1;
}

if (!scr_onscreen_tolerance(self, 40))
	exit;

if (con == 0) {
	timer++;
	su_act.blocked = true;

	if (timer >= spawn_interval && !i_ex(active_glove))
		try_spawn_glove();
}

with (back_marker) {
	image_index = other.image_index;
	image_xscale = other.image_xscale;
	image_yscale = other.image_yscale;
	image_angle = other.image_angle;
	depth = other.depth + 1000;
}
