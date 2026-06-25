with (obj_rotating_tower_controller_new) {
	var cx = camerax();
	var cy = cameray();
	var render_ypos = round(cy / tile_height_fine);
	var render_ypos_start = render_ypos - 1;
	var render_ypos_end = render_ypos + 25;

	if (render_ypos_start < 0)
		render_ypos_start = 0;

	if (render_ypos_end > verticaltilecount)
		render_ypos_end = verticaltilecount;

	var cull_top = render_ypos_start * tile_height_fine;
	var cull_bottom = render_ypos_end * tile_height_fine;
	var len = array_length(valid_tile_indices);
	var kr_x = tower_x + 20;

	if (instance_exists(obj_climb_kris))
		kr_x = obj_climb_kris.x;

	with (obj_rotating_tower_prebake_zone) {
		if ((y + sprite_height) < cull_top || y > cull_bottom)
			continue;

		for (var i = x; i < (x + (10 * image_xscale)); i += 40) {
			var imgidx = floor((i - x) / 40);
			var _tilex = (i / 40) % other.horizontaltilecount;

			if (_tilex > (other.horizontaltilecount - 1))
				_tilex -= (other.horizontaltilecount - 1);
			else if (_tilex < 0)
				_tilex += (other.horizontaltilecount - 1);

			if (other.tile_vis[_tilex] == 2)
				draw_sprite_ext(prebake_sprite, imgidx, other.tower_x + other.tile_x[_tilex] + other.tile_xscale[_tilex], y, (other.tile_xscale[_tilex] * -2) / other.tile_width_fine, 2, 0, merge_color(c_black, other.tile_color[_tilex], 0.5), 1);
		}
	}

	with (obj_climb_boostenemy) {
		if (is_culled)
			continue;

		var crummy_angle = floor(other.tower_angle / 2) * 2;
		var leaf_angle_difference = angle_difference(leaf_angle, crummy_angle);

		if (abs(leaf_angle_difference) >= 90) {
			if (damagecon >= 2)
				d3d_set_fog(true, c_aqua, 0, 1);

			var img_idx = 4.5 + ((leaf_angle_difference / 360) * 9);
			draw_sprite_ext(spr_climb_booster_leaf, img_idx, other.tower_x + (sin(degtorad(leaf_angle_difference)) * 160), y - 10, 2, 2, 0, merge_color(image_blend, c_black, 0.5), image_alpha);

			if (damagecon >= 2)
				d3d_set_fog(false, c_white, 0, 1);
		}
	}
}
