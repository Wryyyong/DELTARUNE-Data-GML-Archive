if (con == 1) {
	timer++;
	image_blend = c_white;
	image_alpha = lerp(1, 0, timer / 30);

	if (timer == 30)
		instance_destroy();
}
