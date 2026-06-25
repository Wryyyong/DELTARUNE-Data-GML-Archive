function scr_wind_direction() {
	with (obj_plat_windcontroller_new)
		return winddirection;

	return -1;
}

function scr_wind_strength() {
	with (obj_plat_windcontroller_new)
		return strength;

	return 0;
}
