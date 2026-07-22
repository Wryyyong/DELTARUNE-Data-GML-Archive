if (generated)
	coindrops = 0;

event_inherited();

with (ral_hook) {
	if (ralsei_ready) {
		with (obj_plat_follower)
			ralsei_fall_down(90);
	} else if (engaged) {
		with (obj_plat_follower)
			drop_off_platform_mode(true);
	}

	instance_destroy();
}

with (flowertarget)
	targeted = -4;
