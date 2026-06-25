if (!init) {
	init = true;

	if (!far_background) {
		var make_helper = false;

		if (instance_exists(obj_dw_fcastle_fusumadodge))
			make_helper = !instance_exists(obj_fusuma_render_helper);
		else if (instance_exists(obj_dw_fcastle_obscured_bullets))
			make_helper = !instance_exists(obj_fusuma_render_helper);

		if (make_helper) {
			var helper = instance_create(0, 0, obj_fusuma_render_helper);
			helper.mask = id;
		}
	}
}
