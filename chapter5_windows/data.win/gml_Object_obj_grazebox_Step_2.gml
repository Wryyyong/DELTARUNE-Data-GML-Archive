if (instance_exists(obj_heart)) {
	sizexoff = 0;
	sizeyoff = 0;

	if (instance_exists(obj_purplecontrols)) {
		with (obj_heart) {
			other.sizexoff = -9 + (9 * image_xscale);
			other.sizeyoff = -9 + (9 * image_yscale);
		}
	}

	x = obj_heart.x + 10 + sizexoff;
	y = obj_heart.y + 10 + sizeyoff;
} else {
	instance_destroy();
}
