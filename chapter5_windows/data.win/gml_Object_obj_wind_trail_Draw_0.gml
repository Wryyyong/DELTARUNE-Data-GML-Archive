draw_primitive_begin(pr_trianglestrip);
var _in_foreground = false;
var _arraysize = array_length(points);
var _ys_a = other.owner.ys[0];
var _ys_b = other.owner.ys[1];
var i = _arraysize - 1;

while (i >= 0) {
	if (i == (_arraysize - 1)) {
		with (points[i]) {
			if (foreground) {
				_in_foreground = true;
			} else {
				_yy = lerp(other.ystart, y, _ys_b) + (_ys_a * 40 * ((-height / 4) + 1));
				draw_vertex_color(x, _yy, other.end_color, clamp01(other.end_alpha + min(0, other.lifetime / 10)));
			}
		}
	} else if (!_in_foreground || !foreground) {
		var _prog = i / (_arraysize - 1);
		var _size = sin(_prog * pi) * (_arraysize / child_lifetime) * 4;

		if (lifetime < 14)
			_size *= max(0, lifetime / 14);

		var _col = merge_color(start_color, end_color, _prog);
		var _alpha = clamp01(lerp(start_alpha, end_alpha, _prog) + min(0, lifetime / 10)) - (_ys_a / 2);

		with (points[i]) {
			_yy = lerp(other.ystart, y, _ys_b) + (_ys_a * 40 * ((-height / 4) + 1));
			draw_vertex_color(x - (sidex * _size), _yy - (sidey * _size), _col, _alpha);
			draw_vertex_color(x + (sidex * _size), _yy + (sidey * _size), _col, _alpha);
		}

		if (foreground)
			_in_foreground = true;
	} else if (!foreground) {
	}

	i--;
}

var _yy = lerp(ystart, y, _ys_b) + (_ys_a * 40);
draw_vertex_color(x, _yy, start_color, clamp01(start_alpha + min(0, lifetime / 10)));
draw_primitive_end();
