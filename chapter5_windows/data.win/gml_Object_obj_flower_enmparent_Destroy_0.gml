if (!initialized)
	exit;

if (hit || hp <= 0 || hp >= 900) {
	if (size < 3)
		scr_flower_die(size);
	else
		scr_flower_die(size, undefined, undefined, coindrops, use_image_speed);

	with (__spawner)
		instance_destroy();

	if (size < 3)
		spawn_death_coins();
}
