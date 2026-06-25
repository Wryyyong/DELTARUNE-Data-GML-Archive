if (!surface_exists(surf_view1) && transition_stage != 2) {
	surf_view1 = surface_create(surface_get_width(application_surface), surface_get_height(application_surface));
	view_surface_id[1] = surf_view1;
}

if (view_current == 1 && transition_stage < 2) {
	surface_set_target(surf_view1);
	draw_clear_alpha(c_white, 0);
	surface_reset_target();
	var _cx = camerax();
	var _cy = cameray();
	layer_set_visible(layer_get_id("TILES_GRASS"), true);

	with (obj_blocktree_bg)
		sprite_index = spr_blocktree_parts;

	with (obj_marker) {
		if (sprite_index == spr_blocktree_block_pink)
			sprite_index = spr_blocktree_block;
	}

	shader_replace_simple_set_hook(12);
	shader_set_uniform_f(u_line_top, line_x - (transition_percent * 640) - 50, 0);
	shader_set_uniform_f(u_line_bottom, line_x2 - (transition_percent * 640) - 110, 480);
} else {
	layer_set_visible(layer_get_id("TILES_GRASS"), false);

	with (obj_blocktree_bg)
		sprite_index = spr_blocktree_parts_pink;

	with (obj_marker) {
		if (sprite_index == spr_blocktree_block)
			sprite_index = spr_blocktree_block_pink;
	}
}
