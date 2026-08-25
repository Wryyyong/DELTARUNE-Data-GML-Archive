var _cx = camerax();
var _cy = cameray();
x = _cx;
y = _cy;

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
test -= 0.1;
test = 0;
var _test = test;
var spritecache = shadow_spritecache;

if (cutout) {
	draw_set_blend_mode(bm_subtract);

	with (obj_spotlight) {
		var _spotlight = id;

		if (target.object_index != obj_anchorpoint && con > 0) {
			draw_set_alpha(image_alpha);
			d_ellipse(pointA - _cx, floor_y - (thickness / 2), pointB - _cx, floor_y + (thickness / 2), false);
		}

		with (obj_spotlight_blocker) {
			if (depth < _spotlight.depth) {
				draw_set_alpha(1);
				draw_set_blend_mode(bm_normal);
				draw_self_ext(undefined, 1, x - _cx, y - _cy);
				draw_set_blend_mode(bm_subtract);
			}
		}
	}

	draw_set_alpha(1);
	draw_set_blend_mode(bm_normal);

	with (obj_spotlight) {
		if (con == 0)
			continue;

		var _spotlight = id;

		if (!draw_shadow)
			continue;

		with (target) {
			if (!visible)
				continue;

			_spotlight = other;
			var _xskew = (((x - sprite_xoffset) + (sprite_width / 2)) - _spotlight.x) / 2;
			gpu_set_fog(true, c_black, 0, 1);
			draw_shadowcast(0.5, _xskew, undefined, undefined, true, undefined, undefined, spritecache);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	draw_set_blend_mode(bm_normal);

	with (obj_spotlight) {
		var _spotlight = id;

		if (con > 0 && target.object_index == obj_anchorpoint) {
			draw_set_blend_mode(bm_subtract);
			d_ellipse(pointA - _cx, floor_y - (thickness / 2), pointB - _cx, floor_y + (thickness / 2), false);
			draw_set_blend_mode(bm_normal);

			if (!draw_shadow) {
			} else {
				with (target) {
					for (var i = 0; i < target_count; i++) {
						with (targets[i]) {
							if (!visible)
								continue;

							var _footoff = 0;
							var _xoff = 10;

							if (name == "susie") {
								_footoff = 0;
								_xoff = 13;
							} else if (name == "ralsei") {
								_footoff = 6;
								_xoff = 11;
							}

							_xoff *= 2;
							_xoff += sprite_xoffset;
							_spotlight = other;
							var _xskew = (((x - sprite_xoffset) + (sprite_width / 2)) - _spotlight.x) / 2;
							gpu_set_fog(true, c_black, 0, 1);
							draw_shadowcast(0.5, _xskew, -_footoff, undefined, true, undefined, undefined, spritecache);
							gpu_set_fog(false, c_black, 0, 1);
						}
					}
				}
			}
		}
	}
}

draw_set_blend_mode(bm_normal);
surface_reset_target();

if (wall) {
	draw_surface_part_ext(surf, 0, 0, 640, wall_height, _cx, _cy - wall_height, 1, 2, 16777215, image_alpha);
	draw_surface_part_ext(surf, 0, wall_height, 640, 480 - wall_height, _cx, _cy + wall_height, 1, 1, 16777215, image_alpha);
} else {
	draw_surface_ext(surf, _cx, _cy, 1, 1, 0, c_white, image_alpha);
}
