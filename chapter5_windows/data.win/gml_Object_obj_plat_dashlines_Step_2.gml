image_alpha += fadespeed;

if (image_alpha > 1) {
	fadespeed = 0;
	image_alpha = 1;
}

if (image_alpha <= 0) {
	instance_destroy();
	exit;
}

if (instance_exists(owner)) {
	if (variable_instance_exists(owner.id, "dashing")) {
		if (!owner.dashing)
			fadespeed = -0.1;
	}

	if (variable_instance_exists(owner.id, "run")) {
		with (owner) {
			if (impacted || stopping) {
				other.fadespeed = -0.1;
				autorun = 0;
			}
		}
	}
} else {
	fadespeed = -0.1;
}
