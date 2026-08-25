function turnofflayers(arg0 = "CUT") {
	var lay = layer_get_all();

	for (var i = 0; i < array_length(lay); i++) {
		if (string_pos(arg0, layer_get_name(lay[i])) > 0)
			layer_set_visible(lay[i], false);
	}
}
