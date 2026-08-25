if (!instance_exists(obj_growtangle))
	exit;

var _dirfill = (1 - pattern_time) * 360;
var _dir = 0;
var _thickness = 1.5;
var _squaredir = 90;
var _side_width = radius * 2;
var _side_position = 0.55;
var _side = 0;
var i = 0;

if (life_time >= 20) {
	do {
		var i_looped = i % array_length(array_frame);
		var _xx;

		if (_squaredir == 0 || _squaredir == 180)
			_xx = scr_get_box(4) + 2 + lengthdir_x(((_side_width / 2) - image_xscale) + (irandom(1) * image_xscale), _squaredir);
		else if (_squaredir == 90)
			_xx = scr_get_box(4) + 2 + (_side_width * (-0.5 + _side_position));
		else
			_xx = scr_get_box(4) + 2 + (_side_width * (0.5 - _side_position));

		var _yy;

		if (_squaredir == 90 || _squaredir == 270)
			_yy = scr_get_box(5) + lengthdir_y(((_side_width / 2) - image_yscale) + (irandom(1) * image_yscale), _squaredir);
		else if (_squaredir == 0)
			_yy = scr_get_box(5) + (_side_width * (-0.5 + _side_position));
		else
			_yy = scr_get_box(5) + (_side_width * (0.5 - _side_position));

		draw_sprite_ext(sprite_index, floor(array_frame[i_looped]), _xx, _yy, image_xscale, image_yscale, _squaredir + 270, c_white, image_alpha);
		draw_sprite_ext(sprite_index, floor(array_frame[i_looped]), _xx, _yy, image_xscale + lengthdir_x(image_xscale * _thickness, image_angle + 90), image_yscale + lengthdir_y(image_yscale * _thickness, image_angle + 90), _squaredir + 270, c_white, clamp((1/3) * image_alpha, 0, 1));
		draw_sprite_ext(sprite_index, floor(array_frame[i_looped]), _xx, _yy, image_xscale + lengthdir_x(image_xscale * _thickness, image_angle + 270), image_yscale + lengthdir_y(image_yscale * _thickness, image_angle + 270), _squaredir + 270, c_white, clamp((1/3) * image_alpha, 0, 1));
		_side_position += 0.1;

		if (_side >= 4 && _side_position > 0.5) {
			_side++;
		} else if (_side_position > 1) {
			_side_position = 0.05;
			_side++;

			switch (_side) {
				case 0:
					_squaredir = 90;
					break;

				case 1:
					_squaredir = 0;
					break;

				case 2:
					_squaredir = 270;
					break;

				case 3:
					_squaredir = 180;
					break;

				case 4:
					_squaredir = 90;
					break;
			}
		}

		i++;
	} until (i > ((life_time - 20) * 2) || _side > 4);
}
