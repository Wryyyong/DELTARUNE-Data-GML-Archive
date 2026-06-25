petal_rate = 35;
alarm[0] = petal_rate;
preheat_count = 0;

make_petal = function(arg0 = false) {
	var _petal = instance_create_depth(random_range(bbox_left, bbox_right), bbox_bottom, depth, obj_spin_petal);

	with (_petal) {
		vspeed = 0.8 + random(0.5);

		if (arg0)
			y += (other.preheat_count * other.petal_rate * vspeed);
	}

	if (arg0)
		preheat_count++;
};

repeat (100)
	make_petal(true);
