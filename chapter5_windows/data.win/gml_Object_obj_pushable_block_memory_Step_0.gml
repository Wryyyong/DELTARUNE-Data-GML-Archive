if (!init) {
	init = true;
	var ww = floor(sprite_width / 40);
	var hh = floor(sprite_height / 40);
	var factor = 1;

	if (flag > 0 && global.flag[flag] > 0) {
		var ff = global.flag[flag];
		var list = ds_list_create();
		instance_place_list(x, y, 1687, list, false);

		for (var i = 0; i < ds_list_size(list); i++) {
			var elem = ds_list_find_value(list, i);
			var thisidx = floor(ff / factor) % 100;
			var xx = thisidx % ww;
			var yy = floor(thisidx / ww);
			elem.x = x + (xx * 40);
			elem.y = y + (yy * 40);
			factor = factor * 100;
		}

		ds_list_destroy(list);
	}
}
