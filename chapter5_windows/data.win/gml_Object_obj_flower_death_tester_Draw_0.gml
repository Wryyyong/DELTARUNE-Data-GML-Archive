if (preview == 4) {
	draw_self_ext(undefined, 2, undefined, undefined, image_xscale / 2, image_yscale / 2);
	var _angle = round(image_angle / 90) * 90;
	_angle = scr_loop(_angle, 360) / 90;
	var _size = 20;
	var _wall_a = new Vector2(_size, -_size);
	var _wall_b = new Vector2(_size, _size);

	if (_angle == 1) {
		_wall_b.x = -_size;
		_wall_b.y = -_size;
	}

	if (_angle == 2) {
		_wall_a.x = -_size;
		_wall_b.x = -_size;
	}

	if (_angle == 3) {
		_wall_a.x = -_size;
		_wall_a.y = _size;
	}

	draw_line_width(x + _wall_a.x, y + _wall_a.y, x + _wall_b.x, y + _wall_b.y, 4);
	draw_text(x, y, string(_angle));
	draw_text(x, y - 20, string(scr_loop(image_angle, 360)));
} else if (preview > 0) {
	draw_self();
}
