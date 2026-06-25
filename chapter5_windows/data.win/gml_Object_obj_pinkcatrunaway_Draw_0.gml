if (image_speed > 0) {
	if (image_index >= 2)
		image_index -= 2;
}

var _shake = 0;

if (phase == 3) {
	switch (life_time) {
		case 1:
			_shake += 2;
			break;

		case 2:
			_shake -= 2;
			break;

		case 3:
			_shake += 1;
			break;

		case 4:
			_shake -= 1;
			break;
	}
}

draw_sprite_ext(sprite_index, floor(image_index), x + abs(lengthdir_y(4, jump_cycle)), y + _shake + abs(lengthdir_y(4, jump_cycle)), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
