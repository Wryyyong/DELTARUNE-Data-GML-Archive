enum UnknownEnum {
	Value_0
}

update_camera();

if (hitstop)
	exit;

with (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_doorparent, 0, 0)) {
	event_user(9);
	global.flag[1389] = other.camera_distance;

	if (global.start_in_dashmode == UnknownEnum.Value_0)
		global.start_in_dashmode = other.image_xscale;
}

if (bg == 1) {
	with (obj_backgrounderparent)
		event_user(0);
}

if (instance_number(obj_dw_cliffs_tallgrass) > 0) {
	var li = ds_list_create();
	collision_rectangle_list(x - 4, bbox_top, x + 4, bbox_bottom + 10, obj_dw_cliffs_tallgrass, false, true, li, false);
	var snd = false;

	for (var i = 0; i < ds_list_size(li); i++) {
		if ((ds_list_find_value(li, i)).cut_down())
			snd = true;
	}

	if (snd)
		snd_play(snd_wing, 0.4, 0.9);

	ds_list_destroy(li);
}
