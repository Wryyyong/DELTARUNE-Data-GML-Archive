if (init)
	exit;

if (!surface_exists(sand_surface)) {
	sand_surface = surface_create(sprite_width / 2, sprite_height / 2);
	bottom = y + sprite_height;
	right = x + sprite_width;

	if (!init && i_ex(obj_no_footprint_zone)) {
		with (obj_no_footprint_zone) {
			if ((x + sprite_width) > other.x && x < other.right && (y + sprite_height) > other.y && y < other.bottom)
				array_push(other.noprint_zones, id);
		}

		scr_debug_print(string(array_length(noprint_zones)) + " noprint zones");
	}

	if (sand_layer != -4)
		depth = layer_get_depth(sand_layer) - 20;
	else
		depth = 1200200;

	if (!i_ex(obj_zen_sand_manager))
		instance_create_depth(0, 0, depth + 100, obj_zen_sand_manager);

	init = true;
	clear_surface = true;
}
