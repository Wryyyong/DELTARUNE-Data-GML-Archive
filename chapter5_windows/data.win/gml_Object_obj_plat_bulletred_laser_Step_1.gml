if (hitstop > 0 && !global.pause_plat)
	hitstop--;

var _paused = 0;

if (hitstop > 0)
	_paused = 1;

if (!custom_paused && _paused) {
	on_pause();
	paused = 0;
	custom_paused = true;
}

if (custom_paused && !_paused) {
	on_unpause();
	custom_paused = false;
}

if (!paused && !custom_paused) {
	t++;
	neutralized = false;

	if (is_method(step_func))
		step_func();

	if (t > lifetime && lifetime != -1) {
		scr_afterimagefast();
		instance_destroy();
	}
}
