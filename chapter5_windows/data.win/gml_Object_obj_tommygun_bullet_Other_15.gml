if (active == 1) {
	if (netskie) {
		instance_destroy();

		with (obj_netskie_enemy)
			scr_mercyadd(myself, 7);

		if (i_ex(obj_shadowman_tommygun)) {
			with (obj_dmgwriter)
				depth = obj_shadowman_tommygun.depth - 1;
		}

		exit;
	}

	if (target != 3)
		scr_damage();

	if (target == 3)
		scr_damage_all();

	if (destroyonhit == 1)
		instance_destroy();
}
