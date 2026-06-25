if (dirty) {
	var fus = -4;

	for (var i = 0; i < count; i++) {
		if (fusuma[i].id == dirty.id) {
			fus = fusuma[i];
			array_delete(fusuma, i, 1);
			break;
		}
	}

	if (fus != -4)
		array_push(fusuma, fus);

	dirty = false;
}

if (!init && first) {
	image_xscale = 2;
	image_yscale = 2;

	with (obj_fusuma_door)
		scr_fusuma_mask();

	mask_height = sprite_height;

	with (obj_plat_fusumawall) {
		if (!far_background)
			scr_fusuma_mask();
	}
}

if (!init)
	init = true;

if (array_length(fusuma) > 0 && (fusuma[count - 1].depth - 1) != depth && !far_background)
	depth = fusuma[count - 1].depth - 1;
else if (far_background)
	depth = 15775099;
