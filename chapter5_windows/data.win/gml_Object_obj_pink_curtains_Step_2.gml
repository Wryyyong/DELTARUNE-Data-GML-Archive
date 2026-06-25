if (instance_exists(obj_growtangle) && global.turntimer > 0) {
	x = obj_growtangle.x;
	y = obj_growtangle.y - 88;
} else {
	instance_destroy();
}
