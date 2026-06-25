enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

scr_84_set_draw_font("main");
draw_set_halign(fa_center);
draw_set_alpha(creditalpha);
var line_total = 0;

for (var i = 0; i < array_length(continued_text); i++)
	line_total++;

var max_height = __view_get(e__VW.HView, 0);
var max_line_height = (line_total + 1) * 16;

for (var i = 0; i < array_length(continued_text); i++) {
	var _y_offset = (max_height - max_line_height) / 2;
	var continue_alpha = creditalpha;

	if (i == (array_length(continued_text) - 1))
		continue_alpha = year_alpha;

	draw_set_alpha(continue_alpha);
	draw_text(x_pos, y_pos + (line_height * i) + _y_offset, string_hash_to_newline(continued_text[i]));
	draw_set_alpha(creditalpha);
}

draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_alpha(1);
