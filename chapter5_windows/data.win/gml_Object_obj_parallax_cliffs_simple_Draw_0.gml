var _cx = camerax();
var _cy = cameray();

for (var i = 0; i < _layercount; i++) {
	with (layers[i]) {
		var _sw = sprite_get_width(sprite_index);
		var _xx = _cx + x;

		if ((_xx + (_sw * 2)) < _cx) {
			x += (_sw * 2);
			_xx = _cx + x;
		}

		draw_sprite_ext(sprite_index, 0, _xx, _cy + y, 2, 2, 0, c_white, other.image_alpha);
		draw_sprite_ext(sprite_index, 0, _xx + (2 * _sw), _cy + y, 2, 2, 0, c_white, other.image_alpha);
	}
}

moving_layers.x = _cx;
moving_layers.y = _cy;
lay_sun.x = _cx + 400;
lay_sun.y = _cy + 200;
