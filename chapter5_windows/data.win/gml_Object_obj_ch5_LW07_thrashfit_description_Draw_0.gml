if (!_enabled)
	exit;

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_font(scr_84_get_font("mainbig"));
draw_text_ext(camerax() + 390, cameray() + 300, _text[_text_index], 30, 190);
