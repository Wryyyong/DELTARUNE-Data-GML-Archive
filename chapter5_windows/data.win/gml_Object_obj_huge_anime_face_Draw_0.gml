var _col = 16777215;

switch (mode) {
	case 0:
		switch (phase) {
			case 0:
				draw_sprite_ext(sprite_index, -1, (x - 2) + irandom(4), y, image_xscale, image_yscale, image_angle, _col, image_alpha);
				break;

			case 1:
				draw_self();
				break;
		}

		break;

	case 1:
		draw_sprite_ext(sprite_index, -1, x + choose(-1, 0, 1) + abs(lengthdir_y(3, jump_cycle)), (y + choose(-1, 0, 1)) - abs(lengthdir_y(10, jump_cycle)), image_xscale, image_yscale, image_angle, _col, image_alpha);
		break;
}
