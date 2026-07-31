if (instance_number(obj_plat_fusumawall) > 0) {
	ds_list_clear(fusuma_list);
	in_front_of_fusuma = false;
	var num = instance_place_list(x, y, 1060, fusuma_list, false);

	for (var i = 0; i < num; i++) {
		var w = ds_list_find_value(fusuma_list, i);

		if (!w.far_background && bbox_top <= (w.y + w.hook_y_offset) && !w.destroyed)
			in_front_of_fusuma = true;
	}
}
