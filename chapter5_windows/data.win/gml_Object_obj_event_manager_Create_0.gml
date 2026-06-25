enum UnknownEnum {
	Value_0,
	Value_1
}

pad_index = -1;
event_cooldown = 0;

init = function() {
	if (os_type == os_ps5) {
		psn_load_modules();
		psn_init_np_libs("", "", "");
	}
};

set_pad_index = function(arg0) {
	if (pad_index == arg0)
		exit;

	pad_index = arg0;
};

trigger_event = function(arg0, arg1, arg2 = "n/a") {
	switch (arg0) {
		case UnknownEnum.Value_0:
			post_activity(arg1);
			break;

		default:
			break;
	}
};

post_activity = function(arg0) {
	if (os_type != os_ps5)
		exit;

	var activity_id = "activity_ch" + string(global.chapter) + "_end";
	var activity_type = "";

	switch (arg0) {
		case UnknownEnum.Value_0:
			activity_type = "activityStart";
			break;

		case UnknownEnum.Value_1:
			activity_type = "activityEnd";
			break;

		default:
			break;
	}

	var uds_map = ds_map_create();
	ds_map_add(uds_map, "activityId", activity_id);

	if (arg0 == UnknownEnum.Value_1)
		ds_map_add(uds_map, "outcome", "completed");

	psn_post_uds_event(pad_index, activity_type, uds_map);
	ds_map_destroy(uds_map);
};
