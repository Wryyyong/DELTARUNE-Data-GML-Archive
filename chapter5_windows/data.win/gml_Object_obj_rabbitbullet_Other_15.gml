if (active == 1) {
	if (sprite_index == spr_rabbitbullet_netskie) {
		instance_destroy();

		with (obj_netskie_enemy)
			scr_mercyadd(myself, 7);

		exit;
	}

	if (target != 3)
		scr_damage();

	if (target == 3)
		scr_damage_all();

	if (destroyonhit == 1)
		instance_destroy();
}
