if (fuse_time < warn_time) {
	if (fuse_time >= (warn_time - 7) && fuse_time < (warn_time - 5))
		draw_set_color(c_yellow);
	else
		draw_set_color(c_red);

	draw_set_alpha(0.3 + ((1 - (fuse_time / warn_time)) * 0.125));

	if (fuse_time >= (warn_time - 5)) {
		var _warn = (warn_time - fuse_time) * 128;
		var _thick = 56 - ((fuse_time % 2) * 4);
		d_ellipse(x - _warn, y - _thick, x + _warn, y + _thick, 0);
		d_ellipse(x - _thick, y - _warn, x + _thick, y + _warn, 0);
	} else {
		var _thick = 54 - ((fuse_time % 2) * 4);
		d_rectangle(camera_get_view_x(view_camera[0]), y - _thick, camera_get_view_x(view_camera[0]) + 640, y + _thick, 0);
		d_rectangle(x - _thick, camera_get_view_y(view_camera[0]), x + _thick, camera_get_view_y(view_camera[0]) + 480, 0);
	}

	draw_set_alpha(1);
}

var _fusecolor = merge_color(c_red, c_white, clamp((fuse_time - 2) / 30, 0, 1));
var _flash_time = 5;
var _color;

if ((fuse_time >= (_flash_time + 22) && fuse_time < (_flash_time + 22 + 2)) || (fuse_time >= (_flash_time + 4) && fuse_time < (_flash_time + 20) && ((fuse_time - 4 - _flash_time) % 4) < 2) || (fuse_time >= _flash_time && fuse_time < (_flash_time + 4) && ((fuse_time - _flash_time) % 2) < 1))
	_color = 8930559;
else if (fuse_time < _flash_time)
	_color = 16777215;
else
	_color = 16777215;

if (has_heart) {
	if (_color == 255)
		_color = 136;
	else
		_color = 10053375;
}

var _bx, _by;

if (air_time > 0) {
	_bx = lerp(dest_x, x, air_time);
	_by = lerp(dest_y, y, air_time) + lengthdir_y(air_height, (1 - air_time) * 180);
	var _sx = dest_x;
	var _sy = dest_y;

	if (inside_the_grid) {
		if ((global.turntimer % 5) < 2)
			draw_set_color(#FFBB00);
		else
			draw_set_color(#880000);

		var _radius = (1 - (air_time * air_time * air_time * air_time)) * 48;
		d_circle(_sx, _sy, _radius, true);
		d_circle(_sx, _sy, _radius - 0.5, true);
		d_circle(_sx, _sy, _radius - 1, true);
		d_circle(_sx, _sy, _radius - 1.5, true);
		d_circle(_sx, _sy, _radius - 2, true);
		_radius = (((1 - air_time) / 2) + (((1 - air_time) * (1 - air_time)) / 2)) * 48;
		d_circle(_sx, _sy, _radius, false);
	}
} else {
	_bx = x;
	_by = y;

	if (mode != 1) {
		switch (frames_since_airtime) {
			case 1:
				_by -= 3;
				break;

			case 2:
				_by -= 5;
				break;

			case 3:
				_by -= 6;
				break;

			case 4:
				_by -= 7;
				break;

			case 5:
				_by -= 7;
				break;

			case 6:
				_by -= 7;
				break;

			case 7:
				_by -= 6;
				break;

			case 8:
				_by -= 5;
				break;

			case 9:
				_by -= 3;
				break;
		}
	}
}

var _fuselength_scale = 0.5;
draw_sprite_ext(spr_fusebomb_burning, floor(fuse_frame), (_bx - 37) + ((-3 - ((fuse_time * _fuselength_scale) / 9)) * image_xscale * grow), (_by - 49) + ((-3 - ((fuse_time * _fuselength_scale) / 9)) * image_yscale * grow), image_xscale * grow, image_yscale * grow, image_angle, _fusecolor, image_alpha);
draw_sprite_ext(sprite_index, -1, _bx, _by, image_xscale * grow, image_yscale * grow, image_angle, _color, image_alpha);

if (active == 1) {
	with (obj_purplecontrols) {
		if (squished) {
			with (obj_heart) {
				var _osprite = sprite_index;
				x += (9 + other.heartshake_x);
				y += (9 + other.heartshake_y);
				sprite_index = spr_heartoutline;
				scr_draw_outline(1, 0, 1);
				sprite_index = _osprite;
				x -= (9 + other.heartshake_x);
				y -= (9 + other.heartshake_y);
			}
		}
	}
}
