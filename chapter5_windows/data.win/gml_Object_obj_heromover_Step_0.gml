if ((i_ex(obj_flowery_bulletcontroller) || i_ex(obj_dbulletcontroller)) && global.turntimer > 10) {
	with (obj_heroparent)
		x = scr_approach(x, camerax() - 100, 8);

	with (obj_monsterparent)
		x = scr_approach(x, camerax() + camerawidth() + 100, 8);

	with (obj_bullettester_enemy)
		x = scr_approach(x, camerax() + camerawidth() + 100, 8);
} else {
	with (obj_heroparent)
		x = scr_approach(x, xstart, 8);

	with (obj_monsterparent)
		x = scr_approach(x, xstart, 8);

	with (obj_bullettester_enemy)
		x = scr_approach(x, xstart, 8);
}
