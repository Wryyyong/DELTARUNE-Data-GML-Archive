if (active == 1) {
	damage = 92;
	target = 4;

	if (target != 3)
		scr_damage();

	if (target == 3)
		scr_damage_all();

	if (destroyonhit == 1)
		instance_destroy();
}
