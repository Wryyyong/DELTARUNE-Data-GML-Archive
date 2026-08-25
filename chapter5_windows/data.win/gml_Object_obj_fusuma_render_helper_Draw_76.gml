var _mode = 0;
var refresh = false;

with (obj_platswap)
	_mode = mode;

if (static_fusuma_last_mode != _mode)
	refresh = true;

static_fusuma_last_mode = _mode;
depth = mask.depth + 1;

if (!surface_exists(static_fusuma_surface)) {
	static_fusuma_surface = surface_create(room_width, room_height);
	refresh = true;
}

if (refresh) {
	surface_set_target(static_fusuma_surface);
	draw_clear_alpha(c_black, 0);

	with (obj_plat_fusumawall) {
		if (far_background != other.far_background)
			continue;

		if (destroyed)
			continue;

		if (has_hook)
			continue;

		use_render_helper = true;

		if (!surface_exists(pattern_surface)) {
			pattern_surface = surface_create(sprite_width, sprite_height);
			create_pattern();
		}

		var _merge = 0;
		image_blend = c_white;

		switch (darken_mode) {
			case "OW Only":
				_merge = 1 - _mode;
				image_blend = merge_color(image_blend, darken_color, _merge);
				break;

			case "Plat Only":
				_merge = _mode;
				image_blend = merge_color(image_blend, darken_color, _merge);
				break;

			case "Always":
				_merge = 1;
				image_blend = darken_color;
				break;
		}

		draw_surface_ext(pattern_surface, xstart, ystart, 1, 1, 0, image_blend, image_alpha);
	}

	surface_reset_target();
}
