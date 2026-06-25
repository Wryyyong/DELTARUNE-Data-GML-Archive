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
