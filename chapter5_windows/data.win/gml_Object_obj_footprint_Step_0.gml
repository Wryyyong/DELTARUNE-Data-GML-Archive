if (timer >= lifetime) {
	image_alpha -= (1 / fadetime);

	if (image_alpha <= 0)
		instance_destroy();
} else {
	timer++;
}
