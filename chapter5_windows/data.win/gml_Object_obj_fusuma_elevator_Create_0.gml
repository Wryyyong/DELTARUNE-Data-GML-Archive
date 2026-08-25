con = 0;
timer = 0;
init = 0;
marker_top = -4;
marker_bottom = -4;
depth = 16000200;
objects_in_elevator = [];
floorlerp = 0;
movetarget = -4;
reached_target = false;
target_flag = "";

add_to_elevator = function(arg0) {
	arg0.__elevator_offset_x = arg0.x - x;
	arg0.__elevator_offset_y = arg0.y - y;
	array_push(objects_in_elevator, arg0);
};

remove_from_elevator = function(arg0) {
	for (var i = 0; i < array_length(objects_in_elevator); i++) {
		if (objects_in_elevator[i] == arg0) {
			array_delete(objects_in_elevator, i, 1);
			break;
		}
	}
};

move_to_marker = function(arg0) {
	target_flag = arg0;

	with (obj_genmarker) {
		if (extflag == arg0)
			other.movetarget = self;
	}

	reached_target = false;
};
