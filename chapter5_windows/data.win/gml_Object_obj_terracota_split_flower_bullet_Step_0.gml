if (x < (obj_growtangle.x - 90) || x > (obj_growtangle.x + 90) || y < (obj_growtangle.y - 90) || y > (obj_growtangle.y + 90)) {
	image_alpha -= 0.1;

	if (image_alpha < 0)
		instance_destroy();
}
