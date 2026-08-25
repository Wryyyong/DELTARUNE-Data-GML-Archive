if (owner != -1 && instance_exists(owner)) {
	x = owner.x;
	y = owner.y;
}

var _color = make_color_rgb(r, g, b);
draw_circular_bar(x, y, 5, 5, _color, size, 1, width);
