var ys = array_get(scr_platswap_yscale(), 1);

if (sprite_index != spr_torigate_perspective_back_small && sprite_index != spr_torigate_perspective_back_dark_tall) {
	draw_set_color(c_green);
	draw_set_alpha(0.75);
	d_line_width(x - (3 * image_xscale), (y - 30) + (10 * ys) + (2 * yadjust), x + (15 * image_xscale), (y - 20 - (126 * ys)) + (2 * yadjust), 4);
	draw_set_color(c_white);
	draw_set_alpha(1);
}

draw_self();
