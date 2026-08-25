if (stahp)
	exit;

make_ring();
alarm[0] = cooldown;
cooldown = scr_approach(cooldown, 20, 2);
