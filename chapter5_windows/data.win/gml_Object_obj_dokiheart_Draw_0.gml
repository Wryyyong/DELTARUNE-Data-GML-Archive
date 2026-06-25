var _scale = 1;

switch (pulse) {
	case 0:
		_scale = 1.5;
		break;

	case 1:
		_scale = 1.25;
		break;

	case 2:
		_scale = 1.2;
		break;

	case 3:
		_scale = 1.15;
		break;

	case 4:
		_scale = 1.1;
		break;

	case 5:
		_scale = 1.05;
		break;
}

_scale = _scale * visual_scale;

switch (mode) {
	case 1:
		if (instance_exists(obj_huge_anime_face))
			scr_draw_outline_ext(sprite_index, 0, xdraw, ydraw, image_xscale * _scale, image_yscale * _scale, image_angle + lengthdir_x(15, lifetime * 15), c_black, image_alpha * 0.5, 8);

		draw_sprite_ext(sprite_index, 0, xdraw, ydraw, image_xscale * _scale, image_yscale * _scale, image_angle + lengthdir_x(15, lifetime * 15), #FF88AA, image_alpha);
		break;

	default:
		if (instance_exists(obj_huge_anime_face))
			scr_draw_outline_ext(sprite_index, 0, xdraw, ydraw + lengthdir_y(2, lifetime * 10), image_xscale * _scale, image_yscale * _scale, image_angle + lengthdir_x(15, lifetime * 15), c_black, image_alpha * 0.5, 8);

		draw_sprite_ext(sprite_index, 0, xdraw, ydraw + lengthdir_y(2, lifetime * 10), image_xscale * _scale, image_yscale * _scale, image_angle + lengthdir_x(15, lifetime * 15), #FF88AA, image_alpha);
}
