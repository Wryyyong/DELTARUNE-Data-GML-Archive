if (!gen)
	exit;

if (is_culled)
	exit;

var tiles = 0;

if (!init2) {
	init2 = true;

	for (var _layer = 0; _layer < array_length(layer_floor); _layer++) {
		var lay_id = layer_floor[_layer];

		if (layer_exists(lay_id))
			array_push(layids, scr_layer_tilemap_get_id_fixed(lay_id));
	}

	for (var _layer = 0; _layer < array_length(layer_wall); _layer++) {
		var lay_id = layer_wall[_layer];

		if (layer_exists(lay_id))
			array_push(wall_layids, scr_layer_tilemap_get_id_fixed(lay_id));
	}

	num_layers = array_length(layids);
	num_wall_layers = array_length(wall_layids);
	generate_bounds();
}

var _ys = array_get(scr_platswap_yscale(), 0);

if (darken_mode == 0)
	darken_blend = 1;
else if (darken_mode == 2)
	darken_blend = 1 - _ys;
else if (darken_mode == 1)
	darken_blend = _ys;

var min_color = merge_color(c_white, blend, darken_blend);
var max_color = merge_color(c_white, blend, darken_blend);
var min_alpha = 1;
var max_alpha = 1;

if (surface_method) {
	if (draw_all_surfaces) {
		if (!surface_exists(back_surf) && back_width > 0 && back_height > 0) {
			back_surf = surface_create(back_width, back_height);
			surfaces_need_refresh = true;
		}

		if (!surface_exists(front_surf) && front_width > 0 && front_height > 0) {
			front_surf = surface_create(front_width, front_height);
			surfaces_need_refresh = true;
		}
	}

	var _tilesize = 40;
	var _layer = 0;
	var lay_wall = -4;

	if (array_length(layer_wall) > 0)
		lay_wall = layer_wall[_layer];

	if (!draw_all_surfaces) {
		if (sprite_exists(back_sprite[frame])) {
			var col = merge_color(c_white, back_col, darken_blend);

			if (sloped)
				draw_sprite_pos_fixed_col(back_sprite[frame], 1, back_x, (bbox_top - back_height) + slopeLY, back_x + back_width, (bbox_top - back_height) + slopeRY, back_x + back_width, bbox_top + slopeRY, back_x, bbox_top + slopeLY, col, min_alpha);
			else
				draw_sprite_ext(back_sprite[frame], 1, back_x, bbox_top - back_height, 2, 2, 0, col, min_alpha);
		}
	} else if (surface_exists(back_surf)) {
		if (layer_exists(lay_wall)) {
			layer_set_visible(lay_wall, false);

			if (surfaces_need_refresh) {
				surface_set_target(back_surf);
				draw_clear_alpha(c_white, 0);
				draw_set_color(min_color);
				var bw = back_width / 40;
				var bh = back_height / 40;

				for (var i = 0; i < bw; i++) {
					for (var j = 0; j < bh; j++) {
						var _x = back_x + (i * _tilesize);
						var _y = back_starty + (j * _tilesize);

						if (_y >= room_height)
							_y = room_height - _tilesize;

						if (_y < 0)
							_y = 0;

						for (_layer = 0; _layer < array_length(wall_layids); _layer++) {
							var map_id = wall_layids[_layer];
							var _tx = tilemap_get_cell_x_at_pixel(map_id, _x, _y);
							var _ty = tilemap_get_cell_y_at_pixel(map_id, _x, _y);
							var _tiledata = tilemap_get(map_id, _tx, _ty);

							if (_tiledata >= 0) {
								tiles++;
								var _tileset = tilemap_get_tileset(map_id);
								draw_tile(_tileset, _tiledata, 0, i * _tilesize, j * _tilesize);
							}
						}
					}
				}

				surface_reset_target();
			}

			image_blend = c_white;
			var col = merge_color(c_white, front_col, darken_blend);

			if (sloped)
				draw_surface_pos_fixed_col(back_surf, 0, back_x, (bbox_top - back_height) + slopeLY, back_x + back_width, (bbox_top - back_height) + slopeRY, back_x + back_width, bbox_top + slopeRY, back_x, bbox_top + slopeLY, col, min_alpha);
			else
				draw_surface_ext(back_surf, back_x, bbox_top - back_height, 1, 1, 0, col, min_alpha);
		}
	}

	_layer = 0;

	if (array_length(layer_floor) > 0) {
		var lay_id = layer_floor[_layer];

		if (layer_exists(lay_id))
			layer_set_visible(lay_id, false);
		else
			exit;
	} else {
		exit;
	}

	if (!surface_exists(surf)) {
		surf = surface_create(surface_width * _tilesize, surface_height * _tilesize);
		surfaces_need_refresh = true;
	}

	if (surface_exists(surf)) {
		if (surfaces_need_refresh) {
			surface_set_target(surf);
			draw_clear_alpha(c_black, 0);
			draw_set_color(min_color);

			for (var i = 0; i < surface_width; i++) {
				for (var j = 0; j < surface_height; j++) {
					var _x = surface_x + (i * _tilesize);
					var _y = surface_y + (j * _tilesize);

					if (_y >= room_height)
						_y = room_height - _tilesize;

					if (_y < 0)
						_y = 0;

					for (_layer = 0; _layer < num_layers; _layer++) {
						var map_id = layids[_layer];
						var _tx = tilemap_get_cell_x_at_pixel(map_id, _x, _y);
						var _ty = tilemap_get_cell_y_at_pixel(map_id, _x, _y);
						var _tiledata = tilemap_get(map_id, _tx, _ty);

						if (_tiledata >= 0) {
							tiles++;
							var _tileset = tilemap_get_tileset(map_id);
							draw_tile(_tileset, _tiledata, 0, i * _tilesize, j * _tilesize);
						}
					}
				}
			}

			surface_reset_target();
		}

		image_blend = c_white;

		if (sloped)
			draw_surface_pos_fixed_col(surf, 0, bbox_left, bbox_top + slopeLY, bbox_right + 1, bbox_top + slopeRY, bbox_right + 1, bbox_bottom + slopeRY + 1, bbox_left, bbox_bottom + slopeLY + 1, image_blend, image_alpha);
		else
			draw_surface_ext(surf, bbox_left, bbox_top, 1, sprite_height / (surface_height * _tilesize), image_angle, image_blend, image_alpha);
	}

	if (!draw_all_surfaces) {
		if (_ys <= 0.8) {
			if (sprite_exists(front_sprite[frame])) {
				var col = merge_color(c_white, front_col, darken_blend);

				if (sloped)
					draw_sprite_pos_fixed_col(front_sprite[frame], 1, front_x, bbox_bottom + 1 + slopeLY, front_x + front_width, bbox_bottom + slopeRY, front_x + front_width, bbox_bottom + front_height + slopeRY, front_x, bbox_bottom + front_height + slopeLY, col, image_alpha);
				else
					draw_sprite_ext(front_sprite[frame], 1, front_x, bbox_bottom + 1, 2, 2, 0, col, max_alpha);
			}
		}
	} else if (surface_exists(front_surf)) {
		if (layer_exists(lay_wall)) {
			if (surfaces_need_refresh) {
				surface_set_target(front_surf);
				draw_clear_alpha(c_white, 0);
				draw_set_color(min_color);
				var fw = front_width / 40;
				var fh = front_height / 40;

				for (var i = 0; i < fw; i++) {
					for (var j = 0; j < fh; j++) {
						var _x = front_x + (i * _tilesize);
						var _y = front_starty + (j * _tilesize);

						if (_y >= room_height)
							_y = room_height - _tilesize;

						if (_y < 0)
							_y = 0;

						for (_layer = 0; _layer < num_wall_layers; _layer++) {
							var map_id = wall_layids[_layer];
							var _tx = tilemap_get_cell_x_at_pixel(map_id, _x, _y);
							var _ty = tilemap_get_cell_y_at_pixel(map_id, _x, _y);
							var _tiledata = tilemap_get(map_id, _tx, _ty);

							if (_tiledata >= 0) {
								tiles++;
								var _tileset = tilemap_get_tileset(map_id);
								draw_tile(_tileset, _tiledata, 0, i * _tilesize, j * _tilesize);
							}
						}
					}
				}

				surface_reset_target();
			}

			image_blend = c_white;
			var col = merge_color(c_white, front_col, darken_blend);

			if (sloped)
				draw_surface_pos_fixed_col(front_surf, 0, front_x, bbox_bottom + 1 + slopeLY, front_x + front_width, bbox_bottom + 1 + slopeRY, front_x + front_width, bbox_bottom + 1 + front_height + slopeRY, front_x, bbox_bottom + 1 + front_height + slopeLY, col, min_alpha);
			else
				draw_surface_ext(front_surf, front_x, bbox_bottom + 1, 1, 1, 0, col, min_alpha);
		}
	}

	if (debugmode) {
		with (obj_plat_floortex_debugger)
			array_push(visible_floortex, tiles);
	}

	surfaces_need_refresh = false;
	exit;
}

var set_shader = false;

if (cliffglow_mode) {
	pal_swap_set(spr_cliffglow_palette, obj_cliffglow.pal_index, 0);
	set_shader = true;
} else if (suncolor_mode) {
	pal_swap_set(spr_palette_cliffsuncol, obj_parallax_cliffs.sun_colour - 1, 0);
	set_shader = true;
}

if (sloped) {
	if (sprite_exists(back_sprite[frame])) {
		if (set_shader)
			draw_sprite_pos(back_sprite[frame], 1, back_x, (bbox_top - back_height) + slopeLY, back_x + back_width, (bbox_top - back_height) + slopeRY, back_x + back_width, bbox_top + slopeRY, back_x, bbox_top + slopeLY, image_alpha);
		else
			draw_sprite_pos_fixed(back_sprite[frame], 1, back_x, (bbox_top - back_height) + slopeLY, back_x + back_width, (bbox_top - back_height) + slopeRY, back_x + back_width, bbox_top + slopeRY, back_x, bbox_top + slopeLY, image_alpha);
	}

	if (sprite_exists(front_sprite[frame])) {
		if (set_shader)
			draw_sprite_pos(front_sprite[frame], 1, front_x, bbox_bottom + slopeLY + 1, front_x + front_width, bbox_bottom + slopeRY + 1, front_x + front_width, bbox_bottom + front_height + slopeRY, front_x, bbox_bottom + front_height + slopeLY, image_alpha);
		else
			draw_sprite_pos_fixed(front_sprite[frame], 1, front_x, bbox_bottom + slopeLY + 1, front_x + front_width, bbox_bottom + slopeRY + 1, front_x + front_width, bbox_bottom + front_height + slopeRY, front_x, bbox_bottom + front_height + slopeLY, image_alpha);
	}
} else {
	if (sprite_exists(back_sprite[frame])) {
		var _min_color = merge_color(c_white, back_col, darken_blend);
		draw_sprite_ext(back_sprite[frame], 1, back_x, bbox_top - back_height, 2, 2, 0, _min_color, min_alpha);
	}

	if (sprite_exists(front_sprite[frame])) {
		var _max_color = merge_color(c_white, front_col, darken_blend);
		draw_sprite_ext(front_sprite[frame], 1, front_x, bbox_bottom + 1, 2, 2, 0, _max_color, max_alpha);
	}
}

if (set_shader && cliffglow_mode) {
	shader_replace_simple_reset_hook();
	set_shader = false;
}

if (!set_shader) {
	if (cliffcolor_mode) {
		pal_swap_set(obj_parallax_cliffs.cliff_pal, obj_parallax_cliffs.pal_index, false);
		set_shader = true;
	} else {
		var has_platswap = instance_exists(obj_platswap);

		if (has_platswap && obj_platswap.depthfade) {
			fade_amount = clamp(fade_amount + (((obj_platswap.mode * 2) - 1) * 0.1), 0, 1);
			var merge1 = 1 - (((bbox_top_plat - bbox_top_ow) / 1000) * obj_platswap.darkenstrength);
			var merge2 = 1 - (((bbox_bottom_plat - bbox_bottom_ow) / 1000) * obj_platswap.darkenstrength);
			var alpha1 = 1;
			var alpha2 = 1;

			if (merge1 > 1) {
				alpha1 = 2 - (merge1 * obj_platswap.fadestrength * fade_amount);
				merge1 = 1;
			}

			if (merge2 > 1) {
				alpha2 = 2 - (merge2 * obj_platswap.fadestrength * fade_amount);
				merge2 = 1;
			}

			min_color = merge_color(obj_platswap.fog_color, c_white, merge1);
			max_color = merge_color(obj_platswap.fog_color, c_white, merge2);
			min_color = merge_color(c_white, min_color, fade_amount);
			max_color = merge_color(c_white, max_color, fade_amount);
			min_alpha = lerp(1, alpha1, fade_amount);
			max_alpha = lerp(1, alpha2, fade_amount);
			shader_replace_simple_set_hook(29);
			shader_set_uniform_f(u_starty, merge1);
			shader_set_uniform_f(u_starta, alpha1);
			shader_set_uniform_f(u_endy, merge2);
			shader_set_uniform_f(u_enda, alpha2);
			shader_set_uniform_f(u_col, color_get_red(obj_platswap.fog_color) / 255, color_get_green(obj_platswap.fog_color) / 255, color_get_blue(obj_platswap.fog_color) / 255, 1);
			shader_set_uniform_f(u_fadeamount, fade_amount);
			set_shader = true;
		}
	}
}

if (sloped) {
	if (set_shader)
		draw_sprite_pos(sprite_index, 1, bbox_left, bbox_top + slopeLY, bbox_right + 1, bbox_top + slopeRY, bbox_right + 1, bbox_bottom + slopeRY + 1, bbox_left, bbox_bottom + slopeLY + 1, image_alpha);
	else
		draw_sprite_pos_fixed(sprite_index, 1, bbox_left, bbox_top + slopeLY, bbox_right + 1, bbox_top + slopeRY, bbox_right + 1, bbox_bottom + slopeRY + 1, bbox_left, bbox_bottom + slopeLY + 1, image_alpha);
} else {
	image_blend = max_color;

	if (sprite_index != spr_pxwhite)
		draw_self();
}

if (set_shader)
	shader_replace_simple_reset_hook();
