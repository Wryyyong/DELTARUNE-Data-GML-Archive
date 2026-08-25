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

draw_sprite_ext(spr_heartbullet, 0, x, y, image_xscale * _scale, image_yscale * _scale, 0, c_lime, 1);
