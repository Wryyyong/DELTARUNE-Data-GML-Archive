for (var i = 0; i < array_length(sun_glow_markers); i++) {
	with (sun_glow_markers[i])
		instance_destroy();
}

with (lay_sun)
	instance_destroy();

var empty_function = function() {
};

if (music_mode || non_music_shade_mode) {
	for (var i = 0; i < array_length(cliff_layers); i++) {
		if (layer_exists(cliff_layers[i])) {
			layer_script_begin(cliff_layers[i], empty_function);
			layer_script_end(cliff_layers[i], empty_function);
		}
	}
}

if (sun_colour > 1) {
	for (var i = 0; i < array_length(suncolor_layer_names); i++) {
		layer_script_begin(suncolor_layer_names[i], empty_function);
		layer_script_end(suncolor_layer_names[i], empty_function);
	}
}
