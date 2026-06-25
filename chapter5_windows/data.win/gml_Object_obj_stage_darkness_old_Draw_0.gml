x = camerax();
y = cameray();

if (!surface_exists(surf)) {
	surf = surface_create(640, 480);
	subsurf = surface_create(640, 480);
}

surface_set_target(subsurf);
draw_clear_alpha(c_black, 0);
surface_reset_target();
var _surf = surf;
var _subsurf = subsurf;
surface_set_target(surf);
draw_clear(c_black);
draw_set_color(c_black);
draw_set_blend_mode(bm_subtract);
var _top = id;

if (cutout) {
	with (obj_spotlight) {
		var _spotlight = id;
		draw_set_blend_mode(bm_subtract);

		if (con > 0) {
			draw_ellipse(screenx(pointA), floor_y - (thickness / 2), screenx(pointB), floor_y + (thickness / 2), false);
			draw_set_blend_mode(bm_normal);

			with (target) {
				if (object_index == obj_anchorpoint) {
					if (i_ex(obj_spotlight_wall)) {
						surface_reset_target();
						surface_set_target(_top.subsurf);
						draw_set_color(c_white);
						draw_set_alpha(1);
						draw_ellipse(screenx(other.pointA), other.floor_y - (other.thickness * 1.5), screenx(other.pointB), other.floor_y + (other.thickness * 1.5), false);
						draw_set_blend_mode(bm_add);

						with (obj_spotlight_wall)
							draw_sprite_ext(sprite_index, 1, screenx(), screeny(), image_xscale, image_yscale, image_angle, image_blend, image_alpha);

						draw_set_blend_mode(bm_subtract);
						draw_rectangle(0, 0, 640, 480, false);
						draw_set_blend_mode(bm_normal);
						surface_reset_target();
						surface_set_target(_top.surf);
						gpu_set_alphatestenable(true);
						draw_surface(_top.subsurf, 0, 0);
						gpu_set_alphatestenable(false);
					}

					for (var i = 0; i < target_count; i++) {
						with (targets[i]) {
							if (!visible)
								continue;

							var _footoff = 4;
							var _xoff = 10;

							if (name == "susie") {
								_footoff = 2;
								_xoff = 13;
							} else if (name == "ralsei") {
								_footoff = 6;
								_xoff = 11;
							}

							_xoff *= 2;
							_xoff += sprite_xoffset;
							_footoff += sprite_yoffset;
							var _spritedata = sprite_get_info(sprite_index);
							var _frame = _spritedata.frames[image_index % image_number];
							var _xskew = (x - _xoff - _spotlight.x) / 2;
							var _width = _frame.w * 2;
							var _height = _frame.h * 2;
							var _screeny = screeny() - sprite_yoffset;
							_top = ((_screeny + (sprite_height / 2)) - _footoff) + (_frame.y_offset * 2);
							var _bottom = (_screeny + sprite_height) - _footoff;
							var _screenx = screenx() - sprite_xoffset;
							_screenx = (screenx() - sprite_xoffset) + (_frame.x_offset * 2);
							gpu_set_fog(true, c_black, 0, 1);
							draw_sprite_pos(sprite_index, image_index, _screenx + _xskew, _top, _screenx + _xskew + _width, _top, _screenx + _width, _bottom, _screenx, _bottom, 1);
							gpu_set_fog(false, c_black, 0, 1);
						}
					}
				}
			}
		}
	}

	draw_set_blend_mode(bm_normal);

	with (obj_spotlight) {
		if (con > 0) {
			with (target) {
				if (!visible)
					continue;

				if (object_index != obj_anchorpoint) {
					var _spritedata = sprite_get_info(sprite_index);
					var _frame = _spritedata.frames[image_index % image_number];
					var _spotlight = other;
					var _xskew = (((x - sprite_xoffset) + (sprite_width / 2)) - _spotlight.x) / 2;
					var _width = _frame.w * 2;
					var _screeny = screeny() - sprite_yoffset;
					_top = _screeny + (sprite_height / 2) + (_frame.y_offset * 2);
					var _bottom = _screeny + sprite_height;
					var _screenx = screenx() - sprite_xoffset;
					_screenx = (screenx() - sprite_xoffset) + (_frame.x_offset * 2);
					gpu_set_fog(true, c_black, 0, 1);
					draw_sprite_pos(sprite_index, image_index, _screenx + _xskew, _top, _screenx + _xskew + _width, _top, _screenx + _width, _bottom, _screenx, _bottom, 1);
					gpu_set_fog(false, c_black, 0, 1);
				}
			}
		}
	}
}

draw_set_blend_mode(bm_normal);
surface_reset_target();
draw_surface_ext(surf, camerax(), cameray(), 1, 1, 0, c_white, image_alpha);
