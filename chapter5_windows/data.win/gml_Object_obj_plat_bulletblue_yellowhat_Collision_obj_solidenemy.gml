if (other.x < x && hspeed >= 0)
	exit;

if (other.x > x && hspeed <= 0)
	exit;

if (!global.pause_plat) {
	if (bounce_timer == 0) {
		if (accel == 0)
			accel = -hspeed / 30;
		else
			accel *= -1;

		hspeed = 0;
	}

	bounce_timer = 10;
}
