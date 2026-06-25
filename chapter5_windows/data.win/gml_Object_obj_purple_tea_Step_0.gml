repeat (2) {
	if (image_xscale < 1)
		image_xscale += 0.05;

	if (image_yscale < 1)
		image_yscale += 0.05;

	if (direction < 305)
		direction += 1.5;

	image_angle = direction - 270;

	if (i_ex(obj_heart))
		depth = obj_heart.depth - 1;

	if (i_ex(obj_growtangle) && y > (obj_growtangle.y + 60))
		instance_destroy();
}
