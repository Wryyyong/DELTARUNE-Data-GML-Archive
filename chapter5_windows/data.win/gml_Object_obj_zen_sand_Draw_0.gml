if (!init)
	exit;

if (!surface_exists(sand_surface))
	surface_init = false;

if (update || !surface_init || temp_only) {
	if (!surface_exists(sand_surface)) {
		sand_surface = surface_create(sprite_width / 2, sprite_height / 2);

		if (use_buffer && !temp_only && buffer_exists(sand_buffer)) {
			buffer_set_surface(sand_buffer, sand_surface, 0);
			surface_init = true;
		}
	}

	surface_set_target(sand_surface);

	if (!surface_init || temp_only) {
		draw_clear_alpha(outline, 0);
		surface_init = true;
	}

	var _sand = id;

	if (temp_only) {
		with (obj_footprint) {
			if (!fancy) {
				var _xx = (x - other.x) / 2;
				var _yy = (y - other.y) / 2;
				draw_self_ext(undefined, undefined, _xx, _yy, 1, 1);
			}
		}

		with (obj_footprint) {
			var _xx = (x - other.x) / 2;
			var _yy = (y - other.y) / 2;

			if (fancy) {
				draw_self_ext(undefined, undefined, _xx, _yy - 1, 1, 1, undefined, dark_col);
				draw_self_ext(undefined, image_index + 2, _xx, _yy, 1, 1, undefined, outline_col);
				draw_self_ext(undefined, undefined, _xx, _yy, 1, 1, undefined, image_blend, clamp01(image_alpha - 0.5));
				draw_self_ext(undefined, undefined, _xx, _yy, 1, 1, undefined, fade_col, clamp01(image_alpha - 0.5));
			}
		}
	}

	for (var i = 0; i < array_length(prints); i++) {
		var _print = prints[i];
		create_print(_print.x, _print.y, _print.foot, _print.step, _print.direction, false, _print.print);
	}

	gpu_set_colorwriteenable(false, false, false, true);
	gpu_set_blendmode_ext(bm_one, bm_zero);
	draw_set_alpha(0);

	for (var i = 0; i < array_length(noprint_zones); i++) {
		with (noprint_zones[i])
			d_rectangle((x - other.x) / 2, (y - other.y) / 2, ((x - other.x) + sprite_width) / 2, ((y - other.y) + sprite_height) / 2, false);
	}

	draw_set_alpha(1);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();

	if (use_buffer && !temp_only) {
		if (!buffer_exists(sand_buffer)) {
			sand_buffer = buffer_create((sprite_width / 2) * (sprite_height / 2) * 4, buffer_fixed, 1);
			buffer_init = true;
			buffer_update = true;
		} else if (update) {
			buffer_get_surface(sand_buffer, sand_surface, 0);
		}
	}

	update = false;
}

if (!temp_only)
	shader_replace_simple_set_hook(27);

draw_surface_ext(sand_surface, x, y, 2, 2, 0, c_white, 1);

if (!temp_only)
	shader_replace_simple_reset_hook();

gpu_set_alphatestenable(false);
gpu_set_alphatestref(1);
prints = [];
