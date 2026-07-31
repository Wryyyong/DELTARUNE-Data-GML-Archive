var _frame;

switch (life_time) {
	case 1:
		_frame = 1;
		break;

	default:
		_frame = 0;
}

draw_sprite_ext(sprite_index, _frame, x, y, 2, 2, 0, c_white, 1);
