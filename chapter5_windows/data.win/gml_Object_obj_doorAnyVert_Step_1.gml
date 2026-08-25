if (i_ex(obj_plat_player)) {
	if (y > (room_height * 0.5))
		y = ystart + 40;
	else
		y = ystart - 40;

	plat_adjusted = true;
} else {
	y = ystart;
	plat_adjusted = false;
}
