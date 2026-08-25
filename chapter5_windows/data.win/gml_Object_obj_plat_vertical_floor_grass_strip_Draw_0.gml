if (owner.is_culled)
	exit;

if (owner.draw_all_surfaces) {
	if (owner.surface_method && instance_exists(tanim)) {
		if ((1 - yscale) > 0) {
			if (!surface_exists(surf))
				surf = surface_create((owner.surface_width * 40) + 80, 120);

			surface_set_target(surf);
			draw_set_color(c_white);
			draw_clear_alpha(c_white, 0);
			var scale = (owner.bbox_bottom - owner.y) / 40;
			var yy = ease_inout_quad(yscale, -78, 20, 1);
			var target_row = 7;
			var _rowStart = 0;
			var _idx = 0;
			var _min = 0;
			var _max = 0;
			var target_col = 16777215;

			if (owner.darken_mode == 1)
				target_col = merge_color(target_col, owner.front_col, yscale);

			var _y = (owner.surface_y + (owner.surface_height * 40)) - 40;
			var _tar = tanim.tile_row_length;

			for (var i = 1; i < (owner.surface_width + 1); i++) {
				var _x = (owner.surface_x + (i * 40)) - 40;

				for (var _layer = 0; _layer < owner.num_layers; _layer++) {
					var map_id = owner.layids[_layer];
					var _tileset = tilemap_get_tileset(map_id);
					var _tx = tilemap_get_cell_x_at_pixel(map_id, _x, _y);
					var _ty = tilemap_get_cell_y_at_pixel(map_id, _x, _y);
					var _tiledata = tilemap_get(map_id, _tx, _ty);

					if (_tiledata > 0 && (_tiledata div _tar) == target_row) {
						_tiledata = _tiledata % _tar;
						draw_tile(_tileset, _tiledata + _tar, 0, i * 40, 0);
						draw_tile(_tileset, _tiledata + _tar + _tar, 0, i * 40, 40);
						draw_tile(_tileset, _tiledata + _tar + _tar + _tar, 0, i * 40, 80);
					}
				}
			}

			surface_reset_target();
			draw_surface_ext(surf, owner.bbox_left - 40, owner.bbox_bottom + yy + 1, 1, 1, 0, target_col, 1 - yscale);
		}
	}
} else {
	image_alpha = yscale;

	if (image_alpha == 0)
		exit;

	if (owner.surface_method && surface_exists(owner.surf)) {
		if (index != 0) {
			shader_replace_simple_set_hook(53);
			shader_set_uniform_f(u_color_uv, col_x / surface_get_width(owner.surf), col_y / surface_get_height(owner.surf));
		}

		var col = merge_color(c_white, c_black, index * 0.05);
		var xx = owner.bbox_left + (cos(degtorad(45 + (index * 90))) * 2);
		draw_surface_part_ext(owner.surf, 0, 0, owner.surface_width * 40, 10, xx, owner.bbox_bottom - 10 - (index * 40 * yscale_mult), 1, 1, col, owner.image_alpha * image_alpha);

		if (index == 0) {
			if (image_alpha > 0.5) {
				with (owner)
					draw_front_floortex();
			}

			draw_surface_part_ext(owner.surf, 0, (owner.surface_height * 40) - 10, owner.surface_width * 40, 10, owner.bbox_left, owner.bbox_bottom, 1, 1, col, owner.image_alpha * image_alpha);
		} else {
			shader_replace_simple_reset_hook();
		}
	}
}
