var _spr, _color;

if (highlight == 2) {
	_color = 16777215;
	_spr = sprite_index;
} else if (highlight == 1) {
	_color = 14540253;
	_spr = sprite_index;
} else {
	_color = 12303291;
	_spr = sprite_index;
}

var _xx = x;
var _yy = y;

if (sprite_index == spr_pinkzap_arrow) {
	_xx += lengthdir_x(image_xscale * lengthdir_y(3, wave_dir), image_angle + 90);
	_yy += lengthdir_y(image_yscale * lengthdir_y(3, wave_dir), image_angle + 90);
}

if (mode == 1) {
	draw_sprite_ext(_spr, -1, _xx, _yy, image_xscale, image_yscale, image_angle, _color, image_alpha);
	var _thickness;

	if (highlight == 2)
		_thickness = 2.5;
	else if (highlight == 1)
		_thickness = 2.5;
	else
		_thickness = 1.5;

	if (highlight >= 2) {
		draw_sprite_ext(_spr, -1, _xx + lengthdir_x(image_xscale * _thickness, image_angle + 90), _yy + lengthdir_y(image_yscale * _thickness, image_angle + 90), image_xscale, image_yscale, image_angle, _color, clamp(0.5 * image_alpha, 0, 1));
		draw_sprite_ext(_spr, -1, _xx + lengthdir_x(image_xscale * _thickness, image_angle + 270), _yy + lengthdir_y(image_yscale * _thickness, image_angle + 270), image_xscale, image_yscale, image_angle, _color, clamp(0.5 * image_alpha, 0, 1));
	}
} else {
	if (highlight >= 2)
		draw_sprite_ext(spr_pinkzap_thick, -1, _xx, _yy, image_xscale, image_yscale, image_angle, _color, image_alpha);
	else
		draw_sprite_ext(_spr, -1, _xx, _yy, image_xscale, image_yscale, image_angle, _color, image_alpha);

	var _thickness;

	if (highlight == 2)
		_thickness = 2;
	else if (highlight == 1)
		_thickness = 2;
	else
		_thickness = 1.25;

	if (highlight >= 2) {
		draw_sprite_ext(_spr, -1, _xx + lengthdir_x(image_xscale * _thickness, image_angle + 90), _yy + lengthdir_y(image_yscale * _thickness, image_angle + 90), image_xscale, image_yscale, image_angle, _color, clamp(0.45 * image_alpha, 0, 1));
		draw_sprite_ext(_spr, -1, _xx + lengthdir_x(image_xscale * _thickness, image_angle + 270), _yy + lengthdir_y(image_yscale * _thickness, image_angle + 270), image_xscale, image_yscale, image_angle, _color, clamp(0.45 * image_alpha, 0, 1));
	}
}
