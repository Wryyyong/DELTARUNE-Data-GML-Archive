if (!_active)
	exit;

draw_set_alpha(_alpha);
d_line_width_color(_xx, _yy, camerax() + (view_wport[0] / 2) + 5, (cameray() + (view_hport[0] / 2)) - 12, _line_width, 255, 255);
draw_set_alpha(1);
