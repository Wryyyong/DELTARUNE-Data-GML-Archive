var ww = floor(sprite_width / 40);
var hh = floor(sprite_height / 40);
var factor = 1;

if (flag > 0) {
	global.flag[flag] = 0;
	var list = ds_list_create();
	instance_place_list(x, y, 1689, list, false);

	for (var i = 0; i < ds_list_size(list); i++) {
		var elem = ds_list_find_value(list, i);
		var ff = floor(((elem.x + 10) - x) / 40) + (ww * floor(((elem.y + 10) - y) / 40));
		global.flag[flag] += ff * factor;
		factor = factor * 100;
	}

	ds_list_destroy(list);
}
