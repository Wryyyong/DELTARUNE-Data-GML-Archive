if (!init) {
	init = 1;
	start_yscale = image_yscale;
	start_alpha = image_alpha;
}

if (flat) {
	if (mode == 0 && variable_instance_exists(id, "floortex") && instance_exists(floortex)) {
		depth = floortex.depth - 1;
		mode = 1;
		y_plat = floortex.y_plat + ((y_ow - floortex.y_ow) * 0.1);
		force_yplat = true;
	}

	var ys = scr_platswap_yscale();
	image_yscale = start_yscale;
	y = lerp(y_ow, y_plat, ys[0]);
	image_yscale = start_yscale * ys[1];
} else {
	var oldmode = mode;

	with (obj_platswap)
		other.mode = mode;

	if (oldmode != mode) {
		if (mode == 1) {
			scr_plat_depthcast();
		} else if (!flat) {
			scr_depth_ypos(y);
		} else {
		}
	}
}

if (fade == 1)
	image_alpha = array_get(scr_platswap_yscale(), 0) * start_alpha;
else if (fade == -1)
	image_alpha = (1 - array_get(scr_platswap_yscale(), 0)) * start_alpha;
