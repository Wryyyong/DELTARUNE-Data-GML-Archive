solve_function = function() {
};

end_function = function() {
	if (obj_ch5_DW05.con < 0) {
		with (obj_floorspike) {
			if (x < other.x) {
				image_index = 1;
				event_user(0);
			}
		}
	}
};

start_function = function() {
	with (obj_floorspike) {
		if (x < other.x) {
			collision = instance_create(x, y, obj_solidblocksized_alt);
			image_index = 0;
		}
	}
};
