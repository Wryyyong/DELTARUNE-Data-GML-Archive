if (myinteract == 3) {
	if (i_ex(mydialoguer) == false) {
		instance_create(0, 0, obj_savemenu);
		myinteract = 0;
	}
}

image_alpha = 1 - array_get(scr_platswap_yscale(), 0) - cutscene_fade;

if (global.darkzone == 0) {
	image_alpha = 0.5;

	if (instance_exists(obj_mainchara)) {
		var dist = distance_to_object_bbox(id, 1198);

		if (dist <= 40)
			image_alpha = (1 - (dist / 40)) + 0.5;
	}
}
