if (do_surface_draw) {
	if (!surface_exists(draw_surface_0)) {
		draw_surface_0 = surface_create(280, 150);
		surface_set_target(draw_surface_0);
		draw_sprite(center_bush.sprite_index, center_bush.image_index, 140, 61);
		draw_sprite(left_bush.sprite_index, left_bush.image_index, 65, 70);
		draw_sprite(right_bush.sprite_index, right_bush.image_index, 215, 70);
		draw_sprite(c_bush_hands.sprite_index, c_bush_hands.image_index, 140, 33);
		draw_sprite(c_bush_legs_l.sprite_index, 0, 124, 88);
		draw_sprite(c_bush_legs_r.sprite_index, 1, 156, 88);

		if (left_bush_state == 1)
			draw_sprite(bigbush_left.sprite_index, 1, 39, 100);

		if (right_bush_state == 1)
			draw_sprite(bigbush_right.sprite_index, 1, 218, 100);

		surface_reset_target();
	}

	if (!surface_exists(draw_surface_1)) {
		draw_surface_1 = surface_create(280, 150);
		surface_set_target(draw_surface_1);
		var lframe = 0;
		var rframe = 0;
		var cframe = 0;

		if (left_bush_new_state == 1 && right_bush_new_state == 0) {
			lframe = 1;
			cframe = 2;
		}

		if (left_bush_new_state == 0 && right_bush_new_state == 1) {
			rframe = 1;
			cframe = 1;
		}

		if (left_bush_new_state == 1 && right_bush_new_state == 1) {
			lframe = 1;
			rframe = 1;
			cframe = -1;
		}

		if (cframe > 0)
			draw_sprite(center_bush.sprite_index, cframe, 140, 61);

		draw_sprite(left_bush.sprite_index, lframe, 65, 70);
		draw_sprite(right_bush.sprite_index, rframe, 215, 70);

		if (cframe > 0) {
			draw_sprite(c_bush_hands.sprite_index, cframe, 140, 33);
			draw_sprite(c_bush_legs_l.sprite_index, 0, 124, 88);
			draw_sprite(c_bush_legs_r.sprite_index, 1, 156, 88);
		}

		if (left_bush_new_state == 1)
			draw_sprite(bigbush_left.sprite_index, 1, 39, 100);

		if (right_bush_new_state == 1)
			draw_sprite(bigbush_right.sprite_index, 1, 218, 100);

		surface_reset_target();
	}

	if (!surface_exists(draw_surface_mask)) {
		draw_surface_mask = surface_create(280, 150);

		with (obj_fcastle_foyer_scissor)
			catch_up_surface_mask(draw_surface_mask);
	}

	if (!surface_exists(merge_surface))
		merge_surface = surface_create(280, 150);

	surface_set_target(merge_surface);
	draw_clear_alpha(c_black, 0);
	draw_surface(draw_surface_0, 0, 0);
	gpu_set_blendmode(bm_subtract);
	draw_surface(draw_surface_mask, 0, 0);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	draw_surface_ext(merge_surface, surface_position_marker.x, surface_position_marker.y, 2, 2, 0, c_white, 1);
	surface_set_target(merge_surface);
	draw_clear_alpha(c_black, 0);
	draw_surface(draw_surface_1, 0, 0);
	gpu_set_blendmode_ext(bm_zero, bm_src_alpha);
	draw_surface(draw_surface_mask, 0, 0);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	draw_surface_ext(merge_surface, surface_position_marker.x, surface_position_marker.y, 2, 2, 0, c_white, 1);
}
