if (global.interact == 1)
	hitstop = 2;

if (hitstop) {
	if (!speeds_stored) {
		speeds_stored = 1;
		stored_hspeed = hspeed;
		stored_vspeed = vspeed;
	}

	hspeed = 0;
	vspeed = 0;
	image_speed = 0;
	hitstop--;

	if (hitstop <= 0) {
		speeds_stored = 0;
		hspeed = stored_hspeed;
		vspeed = stored_vspeed;
	}

	scr_pause_alarms(2);
}
