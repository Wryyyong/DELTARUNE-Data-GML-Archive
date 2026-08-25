function scr_rainbow_sparkles(arg0, arg1 = 1, arg2 = 0, arg3 = 0, arg4 = -1) {
	with (instance_create_depth(0, 0, arg3, obj_sparkler)) {
		time = arg0;
		condense = arg2;
		rate = arg1;
		follow = other.id;
		fixedCol = arg4;
	}
}
