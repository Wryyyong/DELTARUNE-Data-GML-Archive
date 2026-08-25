var _cx = camerax();
var _cy = cameray();

if (!surface_exists(left_surf) || !surface_exists(right_surf))
	initialise_surfaces();

var _loop = x_pos > 640;
draw_surface_ext(left_surf, (_cx - x_pos) + (_loop * 1280), _cy + y_pos, 2, 2, 0, c_white, 1);
draw_surface_ext(left_surf, (_cx - x_pos) + (_loop * 1280), (_cy + y_pos) - 480, 2, 2, 0, c_white, 1);
draw_surface_ext(right_surf, (_cx - x_pos) + 640, _cy + y_pos, 2, 2, 0, c_white, 1);
draw_surface_ext(right_surf, (_cx - x_pos) + 640, (_cy + y_pos) - 480, 2, 2, 0, c_white, 1);

if (petal_timer <= 0) {
	repeat (abs(petal_timer) + 1) {
		var _pink = random(1) < gen_timer;
		var _ahead_pos = (x_pos * 0.5) + 30;
		var _petal_ypos = irandom_range(0, 240);
		add_petal(_ahead_pos - 320, _petal_ypos, left_surf, _pink);

		if (_ahead_pos > 600)
			_ahead_pos -= 640;

		add_petal(_ahead_pos, _petal_ypos, right_surf, _pink);
	}

	petal_timer = petal_rate;

	if (petal_rate > -3)
		petal_rate--;
}
