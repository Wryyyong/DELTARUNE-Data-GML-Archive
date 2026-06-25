if (is_ow && i_ex(obj_platswap) && obj_platswap.mode == 1) {
	is_ow = false;
	sprite_index = plat_sprite;
	y = ystart + plat_yoffset;
	image_xscale = plat_scale;
	image_yscale = image_xscale;
	scr_plat_depthcast();
}

if (!is_ow && i_ex(obj_platswap) && obj_platswap.mode == 0) {
	is_ow = true;
	sprite_index = ow_sprite;
	y = ystart + ow_yoffset;
	image_xscale = ow_scale;
	image_yscale = image_xscale;
	scr_depth(self, scr_depth_offset);
}
