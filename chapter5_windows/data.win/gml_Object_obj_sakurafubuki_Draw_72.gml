if (view_current == 1 && stage < 4) {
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
	shader_set_uniform_f(u_line_top, (740 - (pink_alpha * 640)) + 0, 0);
	shader_set_uniform_f(u_line_bottom, (740 - (pink_alpha * 640)) + 480, 480);
} else {
	layer_set_visible(layer_get_id("TILES_GRASS"), false);

	with (obj_blocktree_bg)
		sprite_index = spr_blocktree_parts_pink;

	with (obj_marker) {
		if (sprite_index == spr_blocktree_block)
			sprite_index = spr_blocktree_block_pink;
	}
}
