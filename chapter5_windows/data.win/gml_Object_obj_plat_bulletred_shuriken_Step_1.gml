if (hitstop > 0 && !global.pause_plat)
	hitstop--;

if (!instance_exists(obj_plat_player)) {
	image_alpha = 1;
	depth = 9999999;

	if (should_draw_circle > 0)
		depth -= 1;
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
	neutralized = false;

	if (!visible_outside_fusuma && !is_culled && instance_exists(obj_plat_playerheart)) {
		with (obj_plat_playerheart)
			other.neutralized = !in_front_of_fusuma;
	}

	if (is_method(step_func))
		step_func();

	if (t > lifetime && lifetime != -1) {
		scr_afterimagefast();
		instance_destroy();
	}
}
