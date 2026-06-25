event_inherited();

if (i_ex(hurtflash)) {
	hurtflash.x = x;
	hurtflash.y = y;
	hurtflash.image_xscale = image_xscale * xscale_mod;
	hurtflash.image_yscale = image_yscale * yscale_mod;
	hurtflash.depth = depth - 1;
}
