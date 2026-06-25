var _tilemap = scr_layer_tilemap_get_id_fixed(layer_get_id(layername));
var _twidth = tilemap_get_width(_tilemap);
var _theight = tilemap_get_height(_tilemap);
show_debug_message_concat(_theight);
show_debug_message_concat(_twidth);

for (var xx = 0; xx < _twidth; xx++) {
	for (var yy = 0; yy < _theight; yy++) {
		var _data = tilemap_get(_tilemap, xx, yy);

		if (_data != 0) {
			show_debug_message_concat(_data);
			_data = tile_set_index(_data, _data + ((xx + yy) % 8));
			tilemap_set(_tilemap, _data, xx, yy);
			show_debug_message_concat("done");
		}
	}
}
