if (instance_exists(obj_platswap)) {
	if (obj_platswap.mode == 0) {
		instance_destroy();
		exit;
	}
}

if (instance_number(obj_petal_border) > 1) {
	instance_destroy();
	exit;
}
