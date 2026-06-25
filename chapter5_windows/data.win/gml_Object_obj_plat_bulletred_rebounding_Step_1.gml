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

if (global.pause_plat)
	_paused = 1;

if (_paused) {
	if (!paused) {
		paused_dir = direction;
		paused_spd = speed;
		paused_spr = sprite_index;
		paused_img = image_index;
		paused_imgspd = image_speed;
		paused_grav = gravity;
		paused = 1;
	}

	speed = 0;
	gravity = 0;
	image_speed = 0;
} else {
	if (paused) {
		paused = 0;
		direction = paused_dir;
		speed = paused_spd;
		sprite_index = paused_spr;
		gravity = paused_grav;
		image_index = paused_img;
		image_speed = paused_imgspd;
	}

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
