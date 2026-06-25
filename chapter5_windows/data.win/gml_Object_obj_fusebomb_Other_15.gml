if (active == 1) {
	with (obj_pink_enemy)
		teamdamage = 84;

	with (obj_pink_enemy)
		event_user(2);

	if (!instance_exists(obj_pink_enemy))
		event_inherited();
}
