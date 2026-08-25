timer++;

if (timer > 90) {
	image_alpha -= 0.1;
	active = 0;
}

if (y > (obj_growtangle.y + 75)) {
	image_alpha -= 0.1;
	active = 0;
}

if (image_alpha < 0)
	instance_destroy();
