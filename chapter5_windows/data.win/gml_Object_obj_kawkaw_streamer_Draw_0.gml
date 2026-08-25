draw_set_color(make_color_hsv(0, 0, 48));
draw_set_alpha(1);

for (var i = max_trail; i > 0; i--)
	d_line_width(xx[i], yy[i], xx[i - 1], yy[i - 1], 2);

draw_set_color(c_white);
