if (i_ex(obj_plat_player)) {
	if (x > (room_width * 0.5))
		x = xstart + 40;
	else
		x = xstart - 40;

	plat_adjusted = true;
} else {
	x = xstart;
	plat_adjusted = false;
}
