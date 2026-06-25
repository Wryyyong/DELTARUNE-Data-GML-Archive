function scr_get_sunset_fade_color() {
	with (obj_parallax_cliffs)
		return get_fadecolor();

	with (obj_parallax_castle_top)
		return get_fadecolor();

	return 0;
}
