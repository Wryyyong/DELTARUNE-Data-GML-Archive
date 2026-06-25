var _fusecolor;

if (mode == 0)
	_fusecolor = merge_color(c_red, c_white, clamp((fuse_time - 15) / 45, 0, 1));
else
	_fusecolor = merge_color(c_red, c_white, clamp((fuse_time - 2) / 30, 0, 1));

var _color;

if ((grow <= 1 && ((fuse_time == 22 || fuse_time == 23) || (fuse_time < 16 && (fuse_time % 4) < 2))) || (grow > 1 && ((fuse_time >= 24 && fuse_time < 27) || (fuse_time >= 14 && fuse_time < 17) || (fuse_time >= 8 && fuse_time < 10) || ((fuse_time % 2) == 0 && fuse_time < 8)))) {
	if (fuse_time < 8)
		_color = 26367;
	else
		_color = 48127;
} else {
	switch (mode) {
		case 0:
			_color = 8947848;
			break;

		default:
			_color = 16777215;
	}
}

if (has_heart) {
	if (_color == 26367)
		_color = 136;
	else if (_color == 48127)
		_color = 3351244;
	else
		_color = 10053375;
}

var _bx, _by;

if (air_time > 0) {
	_bx = lerp(dest_x, x, air_time);
	_by = lerp(dest_y, y, air_time) + lengthdir_y(air_height, (1 - air_time) * 180);
	var _sx = dest_x;
	var _sy = dest_y;

	if (instance_exists(obj_growtangle)) {
		if (_sx < scr_get_box(2))
			_sx += 200;
		else if (_sx > scr_get_box(0))
			_sx -= 200;

		if (_sy < scr_get_box(1))
			_sy += 200;
		else if (_sy > scr_get_box(3))
			_sy -= 200;
	}

	if (inside_the_grid) {
		if ((global.turntimer % 5) < 2)
			draw_set_color(#FFBB00);
		else
			draw_set_color(#880000);

		var _radius = (1 - (air_time * air_time * air_time * air_time)) * 14;
		d_circle(_sx, _sy, _radius, true);
		d_circle(_sx, _sy, _radius - 0.5, true);
		d_circle(_sx, _sy, _radius - 1, true);
		_radius = (((1 - air_time) / 2) + (((1 - air_time) * (1 - air_time)) / 2)) * 16;
		d_circle(_sx, _sy, _radius, false);
	}
} else {
	_bx = x;
	_by = y;

	switch (frames_since_airtime) {
		case 1:
			_by -= 4;
			break;

		case 2:
			_by -= 5;
			break;

		case 3:
			_by -= 5;
			break;

		case 4:
			_by -= 4;
			break;

		case 5:
			_by -= 0;
			break;
	}
}

draw_sprite_ext(sprite_index, -1, _bx, _by, image_xscale * grow, image_yscale * grow, image_angle, _color, image_alpha);
var _fuselength_scale = 1;

if (mode == 1)
	_fuselength_scale = 2;

if (fuse_time > 4)
	draw_sprite_ext(spr_fusebomb_burning, floor(fuse_frame), _bx + ((-3 - ((fuse_time * _fuselength_scale) / 9)) * image_xscale * grow), _by + ((-3 - ((fuse_time * _fuselength_scale) / 9)) * image_yscale * grow), image_xscale * grow, image_yscale * grow, image_angle, _fusecolor, image_alpha);
