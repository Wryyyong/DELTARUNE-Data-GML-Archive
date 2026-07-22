frame = 1;
shade_assets = [1326, 7135, 1736, 4873, 6598, 6819, 1958, 6851, 5288, 3566, 3026, 8478, 6350, 340, 6039, 7862, 597, 12, 6422, 6718, 6783, 5144, 2266, 2070, 2773, 8148, 7622, 3394];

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
