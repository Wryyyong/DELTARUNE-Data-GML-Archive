event_inherited();

with (back_marker)
	instance_destroy();

with (platform)
	instance_destroy();

with (platform_mode_target) {
	scr_set_platmode_act_active(true);
	ralsei_hanging = false;
	ralsei_ready = false;
	engaged = false;

	with (obj_plat_follower) {
		if (name == "ralsei") {
			act_busy = false;
			drop_off_platform_mode(true);
		}
	}
}
