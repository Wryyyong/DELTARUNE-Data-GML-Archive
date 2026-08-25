var len = array_length(ref_ds);

for (var i = 0; i < len; i++) {
	if (ds_exists(ref_ds[i], ds_type_list)) {
		ds_list_destroy(ref_ds[i]);
	} else if (ds_exists(ref_ds[i], ds_type_map)) {
		ds_map_destroy(ref_ds[i]);
	} else if (ds_exists(ref_ds[i], ds_type_grid)) {
		ds_grid_destroy(ref_ds[i]);
	} else if (ds_exists(ref_ds[i], ds_type_priority)) {
		ds_priority_destroy(ref_ds[i]);
	} else if (ds_exists(ref_ds[i], ds_type_stack)) {
		ds_stack_destroy(ref_ds[i]);
	} else if (ds_exists(ref_ds[i], ds_type_queue)) {
		ds_queue_destroy(ref_ds[i]);
	} else {
	}
}
