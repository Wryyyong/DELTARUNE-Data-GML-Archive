timer++;

if (timer > 4) {
}

if (con == 1) {
	image_alpha -= 0.2;

	if (image_alpha < 0)
		instance_destroy();
}
