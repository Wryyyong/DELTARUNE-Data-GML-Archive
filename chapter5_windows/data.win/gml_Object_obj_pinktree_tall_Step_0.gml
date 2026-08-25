if (shiftoffset == 0) {
	image_blend = merge_color(c_white, c_gray, array_get(scr_platswap_yscale(), 0));
} else {
	force_yplat = true;
	var yscale = array_get(scr_platswap_yscale(), 0);
	y_plat = y_ow + shiftoffset;
}
