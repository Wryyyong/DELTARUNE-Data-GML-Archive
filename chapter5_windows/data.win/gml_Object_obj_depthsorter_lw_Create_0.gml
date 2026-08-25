var _layer = layer_get_id("DEPTHSORT");

if (layer_exists(_layer)) {
	var _elements = layer_get_all_elements(_layer);

	for (var i = 0; i < array_length(_elements); i++) {
		if (layer_get_element_type(_elements[i]) == 4) {
			var _y = layer_sprite_get_y(_elements[i]);
			var _spr = layer_sprite_get_sprite(_elements[i]);
			var _yoff = sprite_get_yoffset(_spr);
			var _depth = 100000 - (((_y * 10) + (sprite_get_height(_spr) * 10)) - (_yoff * 10));
			var _targetLayer = layer_get_id_at_depth(_depth);

			if (_targetLayer[0] == -1)
				_targetLayer[0] = layer_create(_depth, "DEPTHSORT_" + string(_depth));

			layer_element_move(_elements[i], _targetLayer[0]);
		}
	}
}

instance_destroy();
