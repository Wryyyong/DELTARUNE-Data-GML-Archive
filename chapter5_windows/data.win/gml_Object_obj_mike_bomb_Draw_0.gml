if (con < 0)
	exit;

if (reset_blend > 0) {
	draw_set_font(scr_84_get_font("mainbig"));
	draw_set_color(merge_color(c_black, c_white, reset_blend));
	draw_text((camerax() + 320) - (0.5 * string_width(reset_text)), cameray() + 220, reset_text);
}
