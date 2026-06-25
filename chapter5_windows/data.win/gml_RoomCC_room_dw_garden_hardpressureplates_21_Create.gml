solve_function = function() {
	with (obj_dw_garden_hardpressureplates)
		con = 5;

	with (obj_camera_clamper) {
		if (image_blend == c_red)
			instance_destroy();
	}
};

end_function = function() {
	with (obj_floorspike) {
		if (x < other.x) {
			image_index = 1;
			event_user(0);
			show_debug_message_concat("turned off spike at ", x);
		}
	}
};

start_function = function() {
	with (obj_floorspike) {
		if (x < other.x) {
			collision = instance_create(x, y, obj_solidblocksized_alt);
			image_index = 0;
			show_debug_message_concat("turned on spike at ", x);
		}
	}
};
