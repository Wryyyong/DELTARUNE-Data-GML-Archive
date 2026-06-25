var _layer = layer_get_id(layername);

if (layer_exists(_layer)) {
	var _elements = layer_get_all_elements(_layer);

	for (var i = 0; i < array_length(_elements); i++) {
		if (layer_get_element_type(_elements[i]) == 4) {
			var _spr = layer_sprite_get_sprite(_elements[i]);
			var _yoff = sprite_get_yoffset(_spr);
			var _y = layer_sprite_get_y(_elements[i]);
			var _depth = 100000 - (((_y * 10) + (sprite_get_height(_spr) * 2 * 10)) - (_yoff * 2 * 10));
			var obj = instance_create_depth(layer_sprite_get_x(_elements[i]), _y, _depth, obj_waterable_asset);
			obj.sprite_index = _spr;
			obj.image_blend = layer_sprite_get_blend(_elements[i]);
			obj.image_index = layer_sprite_get_index(_elements[i]);
			obj.image_xscale = layer_sprite_get_xscale(_elements[i]);
			obj.image_yscale = layer_sprite_get_yscale(_elements[i]);
		}
	}

	layer_set_visible(_layer, false);
}

instance_destroy();
