function scr_make_fixed_size(arg0 = -1, arg1 = -1) {
	if (arg0 != -1)
		image_xscale = arg0 / sprite_get_width(sprite_index);

	if (arg1 != -1)
		image_yscale = arg1 / sprite_get_height(sprite_index);
}
