if (!init) {
	init = true;

	for (var i = 0; i < array_length(checked_object_types); i++) {
		var ll = ds_list_create();
		collision_rectangle_list(bbox_left, bbox_top, bbox_right, bbox_bottom, checked_object_types[i], true, true, ll, false);

		for (i = 0; i < ds_list_size(ll); i++)
			ds_list_add(list, ds_list_find_value(ll, i));

		ds_list_destroy(ll);
	}

	for (var i = 0; i < ds_list_size(list); i++) {
		var fl = ds_list_find_value(list, i);

		if (clear_flag > 0 && global.flag[clear_flag] > 0) {
			if (clear_bit == -1)
				fl.con = 2;
			else
				fl.con = 2 * scr_get_bitmask_value(global.flag[clear_flag], clear_bit);
		}

		if (fl.con == 0)
			fl.on_water = update;
	}
}
