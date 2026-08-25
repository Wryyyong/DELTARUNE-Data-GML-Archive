frame = 1;
shade_assets = [1326, 7134, 1736, 4872, 6598, 6818, 1958, 6850, 5287, 3565, 3026, 8477, 6350, 340, 6038, 7861, 597, 12, 6422, 6718, 6782, 5143, 2266, 2070, 2773, 8147, 7621, 3393];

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
