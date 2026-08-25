if (hitstop > 0 && !global.pause_plat)
	hitstop--;

if (despawn_in_ow_mode && !instance_exists(obj_plat_player)) {
	image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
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
	var step = 1;

	if (turn_timer >= 900) {
		turn_timer += step;
		var tt = (turn_timer - 900) / turn_duration;
		direction = lerp(startdirection, startdirection + turn_amount, clamp01(tt));

		if (tt >= 1) {
			direction = startdirection + turn_amount;
			turn_timer = -1;
		}
	} else if (turn_timer >= 0) {
		turn_timer -= step;

		if (turn_timer <= 0) {
			startdirection = direction;
			turn_timer = 900;
		}
	}

	t++;

	if (neutralized > 0) {
		neutralized--;

		if (neutralized == 0) {
			image_blend = c_white;
			image_alpha = 1;
			image_xscale = 2;
			image_yscale = 2;
		}
	}

	if (is_method(step_func))
		step_func();

	if (align_to_direction)
		image_angle = direction + align_to_direction_offset;

	if (t > lifetime && lifetime != -1) {
		scr_afterimagefast();
		instance_destroy();
	}
}
