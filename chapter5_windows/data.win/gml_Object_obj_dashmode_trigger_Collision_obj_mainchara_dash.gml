if (!just_initiated) {
	with (other) {
		if (!stopping) {
			cam.accel = 0.1;
			snd_play(snd_wing);
			stopping = 1;
			scr_lerpvar("runspeed", runspeed, 0, 10);
			scr_lerpvar("speed", speed, 0, 15);
			alarm[2] = 15;
		}
	}
}
