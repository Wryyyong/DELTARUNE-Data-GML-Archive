function scr_have_jackenstein() {
	var have_jack = scr_get_total_recruits(4) > 0 && scr_flag_get(1580) == 0;
	return have_jack;
}
