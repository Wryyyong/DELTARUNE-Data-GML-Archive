if (boss && !scr_battlebg_fullalpha()) {
	var list = [1200, 1391, 425];

	with (obj_trigger_interact) {
		if (variable_instance_exists(id, "press_grass") && press_grass)
			array_push(list, id);
	}

	var arrlength = array_length(list);

	if (global.interact != 0)
		exit;

	var cx = camera_get_view_x(view_camera[0]);
	var cy = camera_get_view_y(view_camera[0]);

	if (!ds_exists(2, grasses))
		grasses = ds_list_create();

	ds_list_clear(grasses);
	collision_rectangle_list(cx - 60, cy, cx + 700, cy + 480, obj_dw_cliffs_tallgrass, false, false, grasses, false);
	var listsize = ds_list_size(grasses);

	for (var k = 0; k < listsize; k++) {
		with (ds_list_find_value(grasses, k)) {
			if (was_cut)
				continue;

			var meet = 0;

			for (var i = 0; i < arrlength; i++) {
				if (place_meeting(x, y, list[i])) {
					meet = 1;

					if (list[i].object_index == obj_caterpillarchara)
						meet = 2;

					break;
				}
			}

			touching = meet;
		}
	}
}
