if (array_length(ref_object) > check_index) {
	if (!instance_exists(ref_object[check_index])) {
		if (ds_exists(ref_ds[check_index], ds_type_list))
			ds_list_destroy(ref_ds[check_index]);
		else if (ds_exists(ref_ds[check_index], ds_type_map))
			ds_map_destroy(ref_ds[check_index]);
		else if (ds_exists(ref_ds[check_index], ds_type_grid))
			ds_grid_destroy(ref_ds[check_index]);
		else if (ds_exists(ref_ds[check_index], ds_type_priority))
			ds_priority_destroy(ref_ds[check_index]);
		else if (ds_exists(ref_ds[check_index], ds_type_stack))
			ds_stack_destroy(ref_ds[check_index]);
		else if (ds_exists(ref_ds[check_index], ds_type_queue))
			ds_queue_destroy(ref_ds[check_index]);

		array_delete(ref_object, check_index, 1);
		array_delete(ref_ds, check_index, 1);
		check_index--;
	}
}

check_index++;

if (check_index >= array_length(ref_object))
	check_index = 0;

alarm[0] = 5;
