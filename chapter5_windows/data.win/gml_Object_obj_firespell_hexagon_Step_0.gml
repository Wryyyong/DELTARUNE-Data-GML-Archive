if (con == 1) {
	direction += (rotspeed * 3);
	image_angle = direction;
	timer++;

	if (timer >= 10)
		image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
}
