event_inherited();
life_time++;
pattern_time -= 0.016666666666666666;

if (pattern_time > 0) {
	var i = 0;

	do {
		array_frame[i] += 1;

		if (array_frame[i] >= 2 && array_frame[i] < 3) {
			if (irandom(19) != 0)
				array_frame[i] -= 2;
		}

		if (array_frame[i] >= image_number)
			array_frame[i] -= image_number;

		i++;
	} until ((i * dir_add) >= ((1 - pattern_time) * 360) || i >= dir_add);
} else if (alarm[1] <= 0) {
	var _dir = 90;
	var _moving = -1;
	var _dir_add = -10;

	repeat (36) {
		var _zap = instance_create_depth(scr_get_box(4) + lengthdir_x(radius, _dir), scr_get_box(5) + lengthdir_y(radius, _dir), -5, obj_pinkzap);

		with (_zap) {
			direction = scr_wrap(_dir - 90, 0, 360);
			pattern_speed = _moving;
			tunnel_lane_layer = other.tunnel_lane_layer;
			image_alpha = 3;
			life_time = 99969;
		}

		_dir = scr_wrap(_dir + _dir_add, 0, 360);
	}

	alarm[1] = 30;
}

if (life_time >= 99999) {
	image_alpha = min(image_alpha, 1);
	image_alpha -= 0.075;

	if (image_alpha <= 0.001)
		instance_destroy();
}
