with (obj_shortcut_door) {
	var ys = array_get(scr_platswap_yscale(), 0);
	image_blend = merge_color(c_white, c_black, ys * 0.5);

	if (ys > 0.5)
		depth = 1500000;
	else
		scr_depth(self);

	with (weirdlight)
		image_alpha = ys == 0;
}
