var _xx, _yy;

if (air_time > 0) {
	_xx = lerp(dest_x, x, air_time);
	_yy = lerp(dest_y, y, air_time) + lengthdir_y(air_height, (1 - air_time) * 180);
} else {
	_xx = x;
	_yy = y;
}

switch (sprite_index) {
	case spr_pink_idle:
		_xx -= (24 * image_xscale);
		_yy -= (19 * image_yscale);
		break;
}

if (sprite_index != spr_pink_front_surprised) {
	draw_sprite_ext(sprite_index, -1, _xx + shake_x, _yy + shake_y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
} else {
	draw_sprite_ext(sprite_index, -1, _xx + shake_x, _yy + shake_y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_set_color(c_white);
	var _gy = 0;

	repeat (6) {
		var _gx = 0;

		repeat (4) {
			if (ds_list_find_value(list_burnt, (_gy * 4) + _gx) == 1)
				draw_sprite_part_ext(spr_pink_front_burnt, 0, 2 + (_gx * 8), -2 + (_gy * 8), 16, 16, x + ((-2 + _gx) * 16), y + 4 + ((-3 + _gy) * 16), image_xscale, image_yscale, image_blend, image_alpha);

			_gx++;
		}

		_gy++;
	}
}

if (flash_amount > 0) {
	gpu_set_fog(true, c_lime, 0, 0);
	draw_sprite_ext(sprite_index, -1, _xx + shake_x, _yy + shake_y, image_xscale, image_yscale, image_angle, image_blend, flash_amount);
	gpu_set_fog(false, c_white, 0, 0);
}

if (sprite_index == spr_pink_throw_bomb) {
	if (ammo_b == 1) {
		if (phase < 3) {
			if (image_index >= 4 && image_index < 6) {
				var _pushup, _scale;

				if (ds_list_find_value(list_bomb, 0) == 3 && global.flag[1914] == 2) {
					_scale = clamp((image_index - 4) * 1.125, 0, 1) * 2 * 1.75;
					_pushup = -26 * _scale;
				} else {
					_scale = clamp((image_index - 4) * 1.125, 0, 1) * 2;
					_pushup = -24 * _scale;
				}

				draw_sprite_ext(spr_fusebomb_big, 0, (x - 4) + (-4 + random(8)), (y - 88) + (-4 + random(8)) + _pushup, _scale, _scale, 0, c_white, 1);
			}
		}
	}
}
