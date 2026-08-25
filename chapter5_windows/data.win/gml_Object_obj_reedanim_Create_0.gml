reeds = [];

if (layer_exists(layername)) {
	var elements = layer_get_all_elements(layername);
	var count = array_length(elements);

	for (var j = 0; j < count; j++) {
		if (layer_get_element_type(elements[j]) == 4) {
			layer_sprite_speed(elements[j], 0);
			array_push(reeds, elements[j]);
		}
	}
}

reed_count = array_length(reeds);
timer = irandom(30000);
