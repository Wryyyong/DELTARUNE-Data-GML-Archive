if (!init) {
	init = true;

	if (global.flag[roomstateflag] == 1) {
		make_chest();

		with (obj_plat_loopboundary)
			instance_destroy();

		with (obj_overworld_dashbullet_spawner)
			instance_destroy();

		with (obj_bulletarea_neo)
			instance_destroy();
	}
}

timer++;

if (con == 1) {
	if (timer == 31)
		make_chest();
}
