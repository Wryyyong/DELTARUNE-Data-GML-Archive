if (mode != 2) {
	with (obj_growtangle) {
		image_xscale = other.growtangle_xscale;
		image_yscale = other.growtangle_yscale;
	}
}

with (obj_heart)
	visible = 1;

with (obj_pinknode)
	instance_destroy();

with (obj_pinknodeact)
	instance_destroy();
