if (ds_map_find_value(async_load, "id") == global.savedata_async_id) {
	global.savedata_async_id = -1;
	var type;

	if (global.savedata_async_load)
		type = "load";
	else
		type = "save";

	if (ds_map_find_value(async_load, "status") < 0) {
		global.savedata_error = true;
		global.savedata_debuginfo = type + " failed: " + string(ds_map_find_value(async_load, "status"));

		if (global.savedata_async_load) {
			global.savedata = ds_map_create();
			global.savedata_async_load = false;
		}
	} else {
		global.savedata_error = false;
		global.savedata_debuginfo = type + " succeeded";

		if (global.savedata_async_load) {
			var json = buffer_read(global.savedata_buffer, buffer_string);
			global.savedata = json_decode(json);
			global.savedata_async_load = false;
		} else if (scr_is_switch_os()) {
			switch_save_data_commit();
		}
	}

	buffer_delete(global.savedata_buffer);
	global.savedata_buffer = undefined;

	if (variable_global_exists("end_game_pending")) {
		if (global.end_game_pending) {
			global.end_game_pending = false;

			if (global.launcher) {
				var target_chapter = 0;
				var loading = instance_create(0, 0, obj_screen_loading);
				loading.show_loading_screen(target_chapter, scr_chapterswitch);
				loading.depth = -1000;
			} else {
				game_restart_true();
			}
		}
	}
}
