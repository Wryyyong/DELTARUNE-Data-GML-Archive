if (global.pause_plat)
	exit;

if (con == 0) {
	timer++;

	if (timer == 4)
		instance_destroy();
}
