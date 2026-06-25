function scr_doom(arg0, arg1) {
	var _doom = instance_create_depth(0, 0, 0, obj_doom);

	with (_doom) {
		alarm[0] = arg1;
		target = arg0;
	}

	return _doom;
}
