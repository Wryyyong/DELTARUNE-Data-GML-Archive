if (!instance_exists(obj_growtangle))
	exit;

var _drawdummies = false;

if (instance_exists(obj_audience_hitbox))
	_drawdummies = true;

if (_drawdummies) {
	draw_sprite_ext(spr_dw_castle_tv_speaker, 1, camerax() + 172, scr_get_box(1) - 31, 2 * speaker_scale[0], 2 * speaker_scale[0], 0, c_white, 1);
	draw_sprite_ext(spr_dw_castle_tv_speaker, 1, camerax() + 468, scr_get_box(1) - 31, 2 * speaker_scale[1], 2 * speaker_scale[1], 0, c_white, 1);
}

var _cx = 0;
var _cy = 0;
var _camfix_x = -camera_get_view_x(view_camera[0]);
var _camfix_y = -camera_get_view_y(view_camera[0]);

if (!surface_exists(surface_effect))
	surface_effect = surface_create(640, 480);

surface_set_target(surface_effect);

if (_drawdummies) {
	_cx = camera_get_view_x(view_camera[0]);
	_cy = camera_get_view_y(view_camera[0]);
	_camfix_x = 0;
	_camfix_y = 0;
}

draw_clear_alpha(c_black, 0);

if (!_drawdummies) {
	draw_sprite_ext(spr_dw_castle_tv_speaker, 1, _cx + 172, (_cy + (scr_get_box(1) - camera_get_view_y(view_camera[0]))) - 31, 2 * speaker_scale[0], 2 * speaker_scale[0], 0, c_white, 1);
	draw_sprite_ext(spr_dw_castle_tv_speaker, 1, _cx + 468, (_cy + (scr_get_box(1) - camera_get_view_y(view_camera[0]))) - 31, 2 * speaker_scale[1], 2 * speaker_scale[1], 0, c_white, 1);
}

if (_drawdummies) {
	with (obj_audience_hitbox) {
		x += camera_get_view_x(view_camera[0]);
		y += camera_get_view_y(view_camera[0]);
		event_perform(ev_draw, ev_draw_normal);
		x -= camera_get_view_x(view_camera[0]);
		y -= camera_get_view_y(view_camera[0]);
	}

	surface_reset_target();
	draw_surface_part(surface_effect, camera_get_view_x(view_camera[0]) + scr_get_box(2) + (obj_growtangle.image_xscale * 2.5), camera_get_view_y(view_camera[0]) + scr_get_box(1) + (obj_growtangle.image_yscale * 2.5), scr_get_box(0) - scr_get_box(2) - (obj_growtangle.image_xscale * 4), scr_get_box(3) - scr_get_box(1) - (obj_growtangle.image_yscale * 4), scr_get_box(2) + (obj_growtangle.image_xscale * 2.5), scr_get_box(1) + (obj_growtangle.image_yscale * 2.5));
}

var _bits_h = 6;
var _bits_v = 14;
var i = 0;

repeat (_bits_h) {
	var _xx1b = 0;
	var _xx2b = 0;

	if (closed < 1)
		_xx1b = lerp(14, 0, closed / 1);

	if (closed < 1)
		_xx2b = lerp(8, 0, closed / 1);

	var _xx1 = _camfix_x + x + (-176 + _xx1b) + (i * 32);
	var _xx2 = (_camfix_x + x + (176 - _xx2b)) - (i * 32);
	var _scale_column = min(-i + (clamp(closed, 0, 1) * _bits_h), 1);

	if (_scale_column < 0) {
		_xx1 += (32 * _scale_column);
		_xx2 -= (32 * _scale_column);
	}

	var j = _bits_v;

	repeat (_bits_v) {
		j--;
		var _scale_closed;

		if (i == (_bits_h - 1)) {
			switch (j) {
				case 0:
					_scale_closed = 1;
					break;

				case 1:
					_scale_closed = 1;
					break;

				case 2:
					_scale_closed = 0.975;
					break;

				case 3:
					_scale_closed = 0.95;
					break;

				case 4:
					_scale_closed = 0.875;
					break;

				case 5:
					_scale_closed = 0.775;
					break;

				case 6:
					_scale_closed = 0.65;
					break;

				case 7:
					_scale_closed = 0.5;
					break;

				case 8:
					_scale_closed = 0.35;
					break;

				default:
					_scale_closed = 0.2;
					break;
			}
		} else {
			_scale_closed = 0.2;
		}

		var _scale = max(_scale_closed, _scale_column);
		var _yy = ((_camfix_y + y + (j * 14)) - 12) + lengthdir_y(12, 270 + curtain_angle[j]);
		draw_sprite_ext(sprite_index, -1, (_xx1 - (sprite_width * 0.5 * (1 - _scale))) + lengthdir_x(12, 270 - curtain_angle[j]), _yy, _scale, 1, 0, c_white, 1);
		draw_sprite_ext(sprite_index, -1, _xx2 + (sprite_width * 0.5 * (1 - _scale)) + lengthdir_x(12, 270 + curtain_angle[j]), _yy, _scale, 1, 0, c_white, 1);
	}

	i++;
}

if (!_drawdummies) {
	surface_reset_target();
	var _dir = point_direction(scr_get_box(4), scr_get_box(5), camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]));
	var _dist = point_distance(scr_get_box(4), scr_get_box(5), camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]));
	var _scale = obj_growtangle.image_xscale / obj_growtangle.maxxscale;
	var _xx1 = scr_get_box(4) + lengthdir_x(_dist * _scale, _dir + obj_growtangle.image_angle);
	var _yy = scr_get_box(5) + lengthdir_y(_dist * _scale, _dir + obj_growtangle.image_angle);
	draw_surface_ext(surface_effect, _xx1, _yy, _scale, _scale, obj_growtangle.image_angle, c_white, 1);
}
