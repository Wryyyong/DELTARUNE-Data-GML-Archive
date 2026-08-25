draw_set_color(c_white);
tile_pos_x = x div 40;
tile_pos_y = y div 40;

for (var _layer = 0; _layer < array_length(tile_layers); _layer++) {
	var _w = tilemap_get_width(tilemaps[_layer]);
	var _h = tilemap_get_height(tilemaps[_layer]);

	for (var tx = 0; tx < ((tile_radius * 2) + 1); tx++) {
		for (var ty = 0; ty < ((tile_radius * 2) + 1); ty++) {
			var _xx = (tile_pos_x - tile_radius) + tx;
			var _yy = (tile_pos_y - tile_radius) + ty;

			if (_xx < 0 || _xx >= _w || _yy < 0 || _yy >= _h) {
				continue;
			} else {
				var _t = tilemap_get(tilemaps[_layer], _xx, _yy);
				var _edge = tx == 0 || ty == 0 || tx == (tile_radius * 2) || ty == (tile_radius * 2);
				draw_set_alpha(_edge ? (opacity_value * 0.5) : opacity_value);

				if (_t > 0)
					draw_tile(17, _t, tilemap_get_frame(tilemaps[_layer]), _xx * 40, _yy * 40);

				draw_set_alpha(1);
			}
		}
	}
}
