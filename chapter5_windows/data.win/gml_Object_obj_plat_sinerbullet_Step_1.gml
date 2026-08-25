if (hitstop > 0 && !global.pause_plat)
	hitstop--;

var _ys = array_get(scr_platswap_yscale(), 0);

if (fusumadodge && _ys < 0.5)
	exit;

if (!instance_exists(obj_plat_player)) {
	image_alpha = 1;
	depth = 9999999;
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

	if (behind_fusuma_only && instance_exists(obj_plat_playerheart)) {
		with (obj_plat_playerheart) {
			if (!place_meeting(x, y, obj_plat_fusumawall))
				other.neutralized = true;
		}
	}

	if (is_method(step_func))
		step_func();

	if (t > lifetime && lifetime != -1) {
		scr_afterimagefast();
		instance_destroy();
	}
}
