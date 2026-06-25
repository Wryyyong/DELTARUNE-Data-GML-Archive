trackpos = audio_sound_get_track_position(global.currentsong[1]);

if (trackpos >= 49 && trackpos <= (49 + (windduration / 30)))
	windlerper = (trackpos - 49) * 30;
else if (trackpos >= 104 && trackpos <= (104 + (windduration / 30)))
	windlerper = (trackpos - 104) * 30;
else
	windlerper = 0;

if (!init) {
	init = true;
	var layers = layer_get_all();

	for (var i = 0; i < array_length(layers); i++) {
		if (string_starts_with(layer_get_name(layers[i]), "DEPTHSORT_"))
			array_push(affected_layers, layer_get_name(layers[i]));
	}

	for (var i = 0; i < array_length(affected_layers); i++) {
		var lay = layer_get_id(affected_layers[i]);
		layer_set_visible(lay, false);
		var all_assets = layer_get_all_elements(lay);

		for (var ii = 0; ii < array_length(all_assets); ii++) {
			var layerSprite = layer_sprite_get_sprite(all_assets[ii]);
			var num = sprite_get_number(layerSprite);

			with (instance_create(layer_sprite_get_x(all_assets[ii]), layer_sprite_get_y(all_assets[ii]), obj_marker)) {
				sprite_index = layerSprite;
				image_speed = layer_sprite_get_speed(all_assets[ii]);
				image_xscale = layer_sprite_get_xscale(all_assets[ii]);
				image_yscale = layer_sprite_get_yscale(all_assets[ii]);
				basespeed = image_speed;

				if (num > 0)
					array_push(other.markers, self);

				depth = layer_get_depth(lay);
			}
		}
	}
}

if (windlerper > 0) {
	var lerpvalue = sin(degtorad((windlerper / windduration) * 180)) * windstrength;

	for (var i = 0; i < array_length(markers); i++) {
		with (markers[i])
			image_speed = lerp(basespeed, basespeed * 2, lerpvalue);
	}
}
