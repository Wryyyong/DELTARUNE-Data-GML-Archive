if (active == 1) {
	with (obj_pink_enemy)
		teamdamage = 84;

	if (image_xscale > 6) {
		with (obj_pink_enemy)
			teamdamage = 120;
	}

	with (obj_pink_enemy)
		event_user(2);

	if (!instance_exists(obj_pink_enemy))
		event_inherited();
}
