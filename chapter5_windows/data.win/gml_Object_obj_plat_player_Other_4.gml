if (instance_exists(obj_runner_camera)) {
	respawn_leap_enabled = 0;

	if (instance_exists(obj_plat_follower)) {
		with (obj_plat_follower)
			respawn_leap_enabled = 0;
	}
}
