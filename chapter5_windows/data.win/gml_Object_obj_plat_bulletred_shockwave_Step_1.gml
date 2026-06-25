if (hitstop > 0 && !global.pause_plat)
	hitstop--;

if (!instance_exists(obj_plat_player)) {
	instance_destroy();
	exit;
} else {
	image_alpha += 0.1;
}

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

	if (damage == 0 && neutralized) {
		image_alpha -= 0.3;
		neutralized = 999;

		if (image_alpha <= 0)
			instance_destroy();
	}

	if (is_method(step_func))
		step_func();

	if (t > lifetime && lifetime != -1) {
		scr_afterimagefast();
		instance_destroy();
	}
}
