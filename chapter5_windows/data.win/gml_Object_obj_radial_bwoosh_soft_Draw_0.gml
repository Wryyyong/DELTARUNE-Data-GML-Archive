if (owner != -1 && instance_exists(owner)) {
	x = owner.x;
	y = owner.y;
}

var _alpha = (time - t) / time;

if (invert)
	_alpha = 1 - _alpha;

draw_circular_bar(x, y, 5, 5, image_blend, size, _alpha, width, additive);
