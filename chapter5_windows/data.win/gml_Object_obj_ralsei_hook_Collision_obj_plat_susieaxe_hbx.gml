if (instance_exists(shrub)) {
	with (shrub)
		instance_destroy();

	exit;
}

if (engaged) {
	with (obj_plat_follower) {
		if (name == "ralsei" && is_platform_mode == 3)
			ralsei_fall_down(60);
	}
}
