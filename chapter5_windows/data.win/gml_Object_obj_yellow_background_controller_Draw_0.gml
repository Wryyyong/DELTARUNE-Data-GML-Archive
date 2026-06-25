draw_self();
d3d_set_fog(true, c_red, 0, 1);
draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 0.4);
d3d_set_fog(false, c_orange, 0, 1);

with (obj_blue_platform) {
	if (explodetimer > 5) {
		var xa = other.x + 8;
		var ya = other.y + 20;
		draw_set_color(c_yellow);
		draw_set_alpha((25 - explodetimer) / 15);
		d_line_width_color(x, y, xa, ya, 2, 65535, scr_get_sunset_fade_color());
		draw_set_color(c_white);
		draw_set_alpha(1);
	}
}
