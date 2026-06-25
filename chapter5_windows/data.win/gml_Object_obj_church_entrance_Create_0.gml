con = -1;
customcon = 0;

if (scr_flag_get(1324) == 1) {
	layer_set_visible("BACKGROUND", false);
	layer_set_visible("BACKGROUND_Festival", true);
	layer_set_visible("ASSETS_Items_Festival", false);
	layer_set_visible("ASSETS_Items", false);
	layer_destroy("COLLISION_Items");
	var _elements = layer_get_all_elements("ASSETS_Items_Festival");

	for (var i = 0; i < array_length(_elements); i++) {
		var element = _elements[i];
		var element_marker = scr_marker(layer_sprite_get_x(element), layer_sprite_get_y(element), layer_sprite_get_sprite(element));
		element_marker.image_speed = layer_sprite_get_speed(element);

		with (element_marker)
			scr_depth();
	}

	var festival_event = instance_create(0, 0, obj_church_entrance_festival);
} else {
	var candles_readable = instance_create(370, 104, obj_readable_room1);

	with (candles_readable) {
		extflag = "candles";
		image_xscale = 2;
	}

	var extinguisher_readable = instance_create(500, 80, obj_readable_room1);

	with (extinguisher_readable) {
		extflag = "extinguisher";
		image_xscale = 0.8;
		image_yscale = 2;
	}

	var holy_readable = instance_create(250, 100, obj_readable_room1);

	with (holy_readable)
		extflag = "holy_water";

	var bookshelf_readable = instance_create(100, 100, obj_readable_room1);

	with (bookshelf_readable) {
		extflag = "bookshelf";
		image_xscale = 2;
	}

	candle_marker = scr_marker(364, 96, bg_church_entrance_items_candles);

	with (candle_marker)
		scr_depth();

	layer_set_visible("BACKGROUND", true);
	layer_set_visible("BACKGROUND_Festival", false);
	layer_set_visible("ASSETS_Items_Festival", false);
	layer_set_visible("ASSETS_Items", true);
	layer_destroy("COLLISION_Items_Festival");
}
