inst = -4;

wave_started = function(arg0) {
	if (spawn_at_end)
		exit;

	if (arg0 == startwave) {
		inst = instance_create(x, y, object_idx);
		inst.image_xscale = image_xscale;
		inst.image_yscale = image_yscale;
		inst.image_angle = image_angle;
	}
};

wave_ended = function(arg0) {
	if (arg0 == endwave) {
		if (!spawn_at_end) {
			instance_destroy(inst);
		} else {
			inst = instance_create(x, y, object_idx);
			inst.image_xscale = image_xscale;
			inst.image_yscale = image_yscale;
			inst.image_angle = image_angle;
		}
	}
};
