if (!i_ex(target))
	exit;

cutout = false;
cutout = obj_stage_darkness.cutout;
var _blocker = i_ex(obj_spotlight_blocker);

if (con > 0) {
	draw_set_blend_mode(bm_add);

	if (legacy_mode) {
		pointX = x + lengthdir_x(20, direction - 180);
		pointY = y + lengthdir_y(20, direction - 180);

		if (auto_floor) {
			if (delay > 0)
				floor_y = (positions[posindex].y + target.sprite_height) - target.sprite_yoffset - 2;
			else
				floor_y = (target.y + target.sprite_height) - target.sprite_yoffset - 2;
		}

		pointA = scr_intercept_x(pointX, pointY, 900, direction - (size / 2), floor_y);
		pointB = scr_intercept_x(pointX, pointY, 900, direction + (size / 2), floor_y);
	}

	draw_set_color(light_color);

	if (!cutout)
		d_ellipse(pointA, floor_y - (thickness / 2), pointB, floor_y + (thickness / 2), false);

	var _brightness = image_alpha;

	if (auto_alpha && i_ex(obj_stage_darkness))
		_brightness = clamp01(obj_stage_darkness.image_alpha / 0.9);

	var _col = merge_color(light_color, c_black, 1 - (image_alpha * 0.3));
	draw_set_color(_col);
	var _foff = 10;
	pointA = scr_intercept_x(pointX, pointY, 900, direction - (size / 2), floor_y - _foff);
	pointB = scr_intercept_x(pointX, pointY, 900, direction + (size / 2), floor_y - _foff);
	var _xs = 0;
	var _ys = 0;
	var _surf = -4;

	if (_blocker) {
		draw_set_blend_mode(bm_normal);
		_surf = scr_screensurf_set(true);
		_xs = _surf.cam.x;
		_ys = _surf.cam.y;
		d_triangle_color(pointX - _xs, pointY - _ys, pointA - _xs, floor_y - _foff - _ys, pointB - _xs, floor_y - _foff - _ys, _col, 0, 0, false);
		var _floor_y = floor_y;
		draw_set_color(c_black);

		with (obj_spotlight_blocker) {
			var _blocker_y = 240;

			if (_blocker_y > _floor_y) {
				draw_set_alpha(clamp01((_blocker_y - _floor_y) / (other.thickness / 2)));
				d_rectangle(x - _xs, y - _ys, (x - _xs) + sprite_width, ((y - _ys) + sprite_height) - 1, false);
			}
		}

		var _this = id;

		with (obj_spotlight) {
			if (_this == id || con == 0 || (!target.visible && target.object_index != obj_anchorpoint))
				continue;

			if (floor_y > (_floor_y - other.thickness) && depth >= other.depth) {
				var _alpha = clamp01(inverselerp(_floor_y - (other.thickness / 2), _floor_y, floor_y));

				with (target) {
					if (object_index == obj_anchorpoint) {
						for (var i = 0; i < target_count; i++) {
							with (targets[i]) {
								if (!visible)
									continue;

								draw_sprite_ext(sprite_index, image_index, x - _xs, y - _ys, image_xscale, image_yscale, image_angle, c_black, _alpha);
							}
						}
					} else if (visible) {
						draw_sprite_ext(sprite_index, 0, x - _xs, y - _ys, image_xscale, image_yscale, image_angle, c_black, _alpha);
					}
				}
			}
		}

		draw_set_alpha(1);
		surface_reset_target();
		draw_set_blend_mode(bm_add);
		draw_surface(_surf.surf, _xs, _ys);
	} else {
		d_triangle_color(pointX, pointY, pointA, floor_y - _foff, pointB, floor_y - _foff, _col, 0, 0, false);
	}

	draw_set_blend_mode(bm_normal);
}

draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, light_color, 1);

if (con > 0) {
	draw_set_blend_mode(bm_add);
	draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, light_color, 1);
	draw_set_blend_mode(bm_normal);
	d3d_set_fog(true, other.dark_mode ? #0B152A : #3967D2, 0, 1);

	with (target) {
		if (!other.cutout) {
			if (object_index == obj_anchorpoint) {
				for (var i = 0; i < target_count; i++) {
					with (targets[i]) {
						if (!visible)
							continue;

						draw_sprite_part_ext(sprite_index, image_index, 0, (sprite_height / image_yscale) - 16, sprite_width / image_xscale, 18, x + sprite_xoffset, (y - sprite_yoffset) + (sprite_height * 2), image_xscale, -image_yscale, c_black, 1);
					}
				}
			} else if (visible) {
				draw_sprite_part_ext(sprite_index, image_index, 0, (sprite_height / image_yscale) - 16, sprite_width / image_xscale, 18, x - sprite_xoffset, (y - sprite_yoffset) + (sprite_height * 2), image_xscale, -image_yscale, c_black, 1);
			}
		}

		d3d_set_fog(false, c_black, 0, 0);

		if (other.dark_mode) {
			if (object_index == obj_anchorpoint) {
				for (var i = 0; i < target_count; i++) {
					with (targets[i]) {
						if (!visible)
							continue;
						else
							draw_self();
					}
				}
			} else if (visible) {
				draw_self();

				if (v_ex(other.extra_sprite) && other.extra_sprite.visible) {
					with (other.extra_sprite)
						draw_self();
				}
			} else if (other.jumper) {
				var _target = id;

				with (obj_jump_to_point) {
					if (target == _target && i_ex(body_obj)) {
						with (body_obj)
							draw_self();
					}
				}
			}
		}
	}
}

if (i_ex(obj_stage_darkness)) {
	with (obj_spotlight_wall) {
		if ((obj_spotlight_wall.depth - 50000) < other.depth)
			draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, merge_color(image_blend, c_black, obj_stage_darkness.image_alpha));
	}
}
