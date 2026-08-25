if (con <= 0) {
	climbable.x = x;
	platform.x = -999;
}

if (con == 1) {
	overlap_timer -= 1;

	if (overlap_timer <= 0) {
		con = 2;
		climbable.x = -999;
		platform.x = x;
	}
}

if (con == 2)
	platform.y = y;

climbblocker.x = platform.x;
