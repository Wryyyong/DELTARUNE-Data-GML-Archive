function scr_string_format_time(arg0, arg1 = 0) {
	var _min = floor(arg0 / 60);
	var _sec = arg0 % 60;
	return string_format_zero(_min, 2, 0) + ":" + string_format_zero(_sec, 2, arg1);
}
