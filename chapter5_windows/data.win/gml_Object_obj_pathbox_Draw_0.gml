if (i_ex(obj_heart))
	x_offset = obj_heart.x_offset;

draw_set_colour(image_blend);

if (fade > 0) {
	draw_set_alpha(fade);
	d_line_width(((x + _xs) - 2) + x_offset, y - _ys, ((x + _xs) - 2) + x_offset, y + _ys, 4);
	d_line_width((x - _xs) + 2 + x_offset, y - _ys, (x - _xs) + 2 + x_offset, y + _ys, 4);
	draw_set_alpha(1);
}

d_line_width((x - _xs) + x_offset, (y - _ys) + 2, x + _xs + x_offset, (y - _ys) + 2, 4);
d_line_width((x - _xs) + x_offset, (y + _ys) - 2, x + _xs + x_offset, (y + _ys) - 2, 4);
draw_set_alpha(1);
