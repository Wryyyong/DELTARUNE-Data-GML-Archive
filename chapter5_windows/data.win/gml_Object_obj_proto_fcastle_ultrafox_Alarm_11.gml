if (array_length(fox_queue) > 0) {
	with (fox_queue[0]) {
		appear(true);

		if (fromasset) {
			layer_sprite_alpha(fromasset, 0);
		} else if (fromtile) {
			var tileinfo = tilemap_get_at_pixel(tile_layer, xstart, ystart);
			tileinfo = tile_set_index(tileinfo, 0);
			tilemap_set_at_pixel(tile_layer, tileinfo, xstart, ystart);
		}
	}

	array_delete(fox_queue, 0, 1);
	alarm[11] = 1;
}
