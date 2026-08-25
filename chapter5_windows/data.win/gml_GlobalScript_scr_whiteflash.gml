function scr_whiteflash(arg0, arg1) {
	var timer = instance_create(x, y, obj_whiteflash);
	timer.obj = arg0;
	timer.alarm[0] = arg1;

	with (arg0)
		flash_white = true;

	return timer;
}
