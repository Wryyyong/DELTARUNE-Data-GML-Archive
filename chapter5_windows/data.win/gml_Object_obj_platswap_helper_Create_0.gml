obj_id = -4;
init = false;
init_depth = false;
floortex = -4;
walltex = -4;
depthfades = false;
fadetime = 0;
fadestrength = 0;
darkenstrength = 0;
fade_queued = 0;
fog_color = 0;
dodraw = false;
shift_objects = [];
depthinits = [];

_initplat = function(arg0, arg1) {
	obj_id = arg0;
	init_depth = arg1;
	init_platmode();
};

init_platswap = function(arg0, arg1) {
	array_push(shift_objects, arg0);

	if (init)
		scr_script_delayed(_initplat, 1, arg0, arg1);
	else
		array_push(depthinits, arg1);
};

remove_object = function(arg0) {
	for (var i = 0; i < array_length(shift_objects); i++) {
		if (instance_exists(shift_objects[i])) {
			if (shift_objects[i].id == arg0.id) {
				array_delete(shift_objects, i, 1);
				break;
			}
		}
	}
};

find_floortex = function(arg0, arg1) {
	var li = ds_list_create();
	var floortex = -4;

	with (arg0)
		instance_place_list(x, y, arg1, li, false);

	for (var i = 0; i < ds_list_size(li); i++) {
		if (floortex == -4 || ds_list_find_value(li, i).depth < floortex.depth)
			floortex = ds_list_find_value(li, i);
	}

	ds_list_destroy(li);
	return floortex;
};

floortex_line = function(arg0) {
	var li = ds_list_create();
	var floortex = -4;
	collision_line_list(bbox_left + 4, bbox_bottom - 4, bbox_right - 4, bbox_bottom - 4, arg0, 0, 0, li, false);

	for (var i = 0; i < ds_list_size(li); i++) {
		if (floortex == -4 || ds_list_find_value(li, i).depth < floortex.depth)
			floortex = ds_list_find_value(li, i);
	}

	ds_list_destroy(li);
	return floortex;
};

init_platmode_all = function() {
	if (init)
		exit;

	for (var i = 0; i < array_length(shift_objects); i++) {
		init_depth = depthinits[i];
		obj_id = shift_objects[i];
		init_platmode();
	}

	init = true;
};

init_platmode = function() {
	with (obj_id) {
		if (other.init_depth) {
			scr_plat_set_depth_offset();

			if (other.init_depth == 1)
				scr_plat_depthcast();
			else if (other.init_depth == 2)
				scr_plat_wallcast();
		}

		if (ignore_yorigin) {
			y_plat = y;
			y_ow = y;
			walltex = -4;
			walltype = 0;
			ignore_yorigin = 1;
			floortex = other.find_floortex(self, 650);

			if (instance_exists(floortex)) {
				y_plat = floortex.y_plat_anchor;
				y_ow = y;
			} else {
				walltex = other.find_floortex(self, 445);

				if (instance_exists(walltex) && instance_exists(walltex.floortex)) {
					walltype = 1;
					floortex = walltex.floortex;
					walldist = y - floortex.bbox_bottom_ow;
					y_plat = floortex.bbox_bottom_plat + walldist;
				} else {
					walltex = other.find_floortex(self, 1305);

					if (instance_exists(walltex) && instance_exists(walltex.floortex)) {
						walltype = 2;
						floortex = walltex.floortex;
						walldist = y - floortex.bbox_top_ow;
						y_plat = floortex.bbox_top_plat + walldist;
					}
				}
			}

			if (variable_instance_exists(id, "y_plat_offset"))
				y_plat += y_plat_offset;
		} else {
			y_plat = y;
			y_ow = y;
			walltex = -4;
			walltype = 0;
			ignore_yorigin = 0;
			floortex = other.find_floortex(self, 650);

			if (instance_exists(floortex)) {
				y_plat = floortex.y - sprite_height;
				y_ow = y;
			} else {
				walltex = other.find_floortex(self, 445);

				if (instance_exists(walltex) && instance_exists(walltex.floortex)) {
					walltype = 1;
					floortex = walltex.floortex;
					walldist = y - floortex.bbox_bottom_ow;
					y_plat = floortex.bbox_bottom_plat + walldist;
				} else {
					walltex = other.find_floortex(self, 1305);

					if (instance_exists(walltex) && instance_exists(walltex.floortex)) {
						walltype = 2;
						floortex = walltex.floortex;
						walldist = y - floortex.bbox_top_ow;
						y_plat = floortex.bbox_top_plat + walldist;
					}
				}
			}

			if (variable_instance_exists(id, "y_plat_offset"))
				y_plat += y_plat_offset;
		}
	}
};
