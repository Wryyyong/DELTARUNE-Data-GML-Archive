foreground_effect = false;
points = [];
start_color = c_white;
end_color = c_white;
start_alpha = 1;
end_alpha = 0.5;
width = 8;
end_size = 0;
gradient = false;
rounded = false;
lifetime = 60;
child_lifetime = 20;
max_lifetime = lifetime;
xlast = ystart;
ylast = xstart;
demo = true;
siner = 0;
hingepos = new Vector2(0, 0);
depth = -9999;
trail_surf = -4;
init = false;
active = true;
created = false;
distance = 60;
fore_start = 0;
fore_end = 0;
draw_foreground = true;
foreground_obj = -4;
foreground = false;
rising = false;
rise_start = 0;
owner = -4;
height = 0;
downward = false;

DrawTrailSegment = function(arg0 = -1, arg1 = -1) {
	var _arraysize = array_length(points);

	if (arg0 == -1)
		arg0 = _arraysize - 1;

	if (arg1 == -1)
		arg1 = 0;

	for (var i = arg0; i >= arg1; i--) {
		if (i == (_arraysize - 1)) {
			with (points[i])
				draw_vertex_color(x, y, other.end_color, clamp01(other.end_alpha + min(0, other.lifetime / 10)));
		} else {
			var _prog = i / (_arraysize - 1);
			var _size = sin(_prog * pi) * (_arraysize / child_lifetime) * 4;
			var _col = merge_color(start_color, end_color, _prog);
			var _alpha = clamp01(lerp(start_alpha, end_alpha, _prog) + min(0, lifetime / 10));

			with (points[i]) {
				draw_vertex_color(x - (sidex * _size), y - (sidey * _size), _col, _alpha);
				draw_vertex_color(x + (sidex * _size), y + (sidey * _size), _col, _alpha);
			}
		}
	}
};
