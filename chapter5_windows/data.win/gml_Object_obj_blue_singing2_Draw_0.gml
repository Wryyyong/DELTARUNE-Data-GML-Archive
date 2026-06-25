var xpos = camerax() + 468;

for (b = 0; b < 3; b++) {
	for (a = 0; a < min(floor((timer - 20) * 16), 112); a++) {
		var _r = 128;
		var _g = 128;
		var _b = 255 - clamp(floor((timer - 20) * 6) - a, 0, 128);
		var rgb = make_color_rgb(_r, _g, _b);
		var _xx = scr_get_box(0) - (a * 2);
		var _xxx = scr_get_box(0) - ((a * 2) + 2);
		var xx = xpos - (scr_get_box(0) - (a * 2));
		var xxx = xpos - (scr_get_box(0) - ((a * 2) + 2));
		var yy = obj_growtangle.y - (((sin((xx - (timer * 7)) * 0.0225) * 32 * amp) - 80) + (80 * b));
		var yyy = obj_growtangle.y - (((sin((xxx - (timer * 7)) * 0.0225) * 32 * amp) - 80) + (80 * b));
		d_line_width_color(_xx, yy, _xxx, yyy, clamp(12 - (timer * 0.225), 2, 8), rgb, rgb);
	}
}
