if (con == 0 && was_colliding) {
	was_colliding--;

	if (was_colliding == 0)
		image_speed = choose(0.15, 0.2, 0.25);
}
