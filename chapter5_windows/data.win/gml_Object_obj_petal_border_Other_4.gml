alarm[0] = 1;

for (var i = 0; i < array_length(petal); i++) {
	if (instance_exists(petal[i])) {
		with (petal[i]) {
			image_xscale = scale;
			image_yscale = scale;
			image_angle = 0;
			border_fixate = true;
		}
	}
}
