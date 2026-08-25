if (visible_is_active && !visible)
	exit;

if (hitstop > 0 && !global.pause_plat)
	hitstop--;

var _paused = hitstop > 0;

if (!custom_paused && _paused) {
	on_pause();
	paused = 0;
	custom_paused = true;
}

if (custom_paused && !_paused) {
	on_unpause();
	custom_paused = false;
}

if (is_platform_mode > 3)
	exit;

if (!global.pause_plat) {
	if (instance_exists(obj_plat_player))
		depth = obj_plat_player.depth - 1000;
	else
		instance_destroy();
}
