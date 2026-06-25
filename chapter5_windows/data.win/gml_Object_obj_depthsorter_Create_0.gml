var _layer = layer_get_id(layername);
created_layers = [];

if (layer_exists(_layer)) {
	var _elements = layer_get_all_elements(_layer);

	for (var i = 0; i < array_length(_elements); i++) {
		if (layer_get_element_type(_elements[i]) == 4) {
			var _y = layer_sprite_get_y(_elements[i]);
			var _spr = layer_sprite_get_sprite(_elements[i]);
			var _yoff = sprite_get_yoffset(_spr);
			var _depth = 100000 - (((_y * 10) + (sprite_get_height(_spr) * 2 * 10)) - (_yoff * 2 * 10));
			var _targetLayer = layer_get_id_at_depth(_depth);

			if (_targetLayer[0] == -1) {
				_targetLayer[0] = layer_create(_depth);
				array_push(created_layers, _targetLayer[0]);
			}

			if (_spr == spr_zengarden_tree1 || _spr == spr_zengarden_tree2 || _spr == spr_zengarden_tree3) {
				layer_sprite_index(_elements[i], 2);
				var _groundlayer = layer_get_id_at_depth(999700);

				if (_groundlayer[0] == -1) {
					_groundlayer[0] = layer_create(999700);
					array_push(created_layers, _groundlayer[0]);
				}

				var spr2 = layer_sprite_create(_groundlayer[0], layer_sprite_get_x(_elements[i]), _y, _spr);
				layer_sprite_index(spr2, 1);
				layer_sprite_speed(spr2, 0);
			}

			layer_element_move(_elements[i], _targetLayer[0]);
		}
	}
}

if (selfdestruct)
	instance_destroy();
