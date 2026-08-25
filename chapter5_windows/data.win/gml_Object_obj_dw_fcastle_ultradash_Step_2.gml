if (instance_exists(obj_plat_player)) {
	if (global.plot < 465 && encounterstate < 2) {
		with (obj_plat_camera)
			x = min(x, 14460);
	}
}

if (camlerp > 0 || instance_exists(obj_battlecontroller))
	cameray_set(880);
