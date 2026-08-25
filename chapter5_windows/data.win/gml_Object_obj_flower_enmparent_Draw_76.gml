shakeremx = x;
shakeremy = y;

if (!global.pause_plat) {
	x += random_range(-shake, shake);
	y += random_range(-shake, shake);
}

x += draw_offset_x;
y += draw_offset_y;

if (instance_exists(hurtflash)) {
	hurtflash.x = x;
	hurtflash.y = y;
	hurtflash.image_xscale = image_xscale;
	hurtflash.image_yscale = image_yscale;
	hurtflash.depth = depth - 1;
}

scr_prepare_parallax_draw(parallax_depth, 0.6);
