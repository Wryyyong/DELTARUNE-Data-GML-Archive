frame = 1;
shade_assets = [1327, 7149, 1738, 4884, 6610, 6831, 1960, 6863, 5300, 3572, 3031, 8493, 6362, 340, 6051, 7877, 597, 12, 6434, 6730, 6795, 5156, 2268, 2072, 2775, 8163, 7636, 3400];

function set_assets_shadow_frame(arg0) {
	for (var i = 0; i < array_length(shade_assets); i++) {
		var found_asset_array = findsprite_all(shade_assets[i]);

		if (array_length(found_asset_array) > 0) {
			for (var ii = 0; ii < array_length(found_asset_array); ii++)
				layer_sprite_index(found_asset_array[ii], arg0);
		}
	}
}

set_assets_shadow_frame(frame);
