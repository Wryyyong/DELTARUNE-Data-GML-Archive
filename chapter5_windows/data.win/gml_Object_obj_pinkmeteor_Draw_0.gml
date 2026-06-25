var _freeze = false;

if (phase == 1) {
	if (life_time < 4) {
		draw_set_color(c_white);
		draw_set_alpha(0.5);
		var _ell_radius = (4 - life_time) * 24;
		d_ellipse(x - _ell_radius, y - 16 - (_ell_radius / 6), x + _ell_radius, (y - 16) + (_ell_radius / 6), false);
		draw_set_alpha(1);
	}

	var _rx = x + (max(0, life_time - 2) * (1 - ((life_time % 2) * 2)));
	var _ry = y;

	switch (life_time) {
		case 0:
		case 1:
			_ry -= 8;
			break;

		case 2:
		case 3:
			_ry += 6;
			break;
	}

	var _flash_alpha = clamp(life_time / 15, 0, 1);

	switch (life_time) {
		case 0:
		case 5:
		case 6:
			_flash_alpha = 1;
			break;
	}

	draw_set_color(c_white);
	draw_set_alpha(2/3);
	var _yy = y - (30 * image_yscale);
	var i = 0;

	repeat (5) {
		var _dir = lightray_dir[i];
		var _dist = lightray_dist[i];
		draw_primitive_begin(pr_trianglestrip);
		draw_vertex(x, _yy);
		draw_vertex(x + lengthdir_x(_dist * 0.98, _dir - 2.5), _yy + (lengthdir_y(_dist * 0.9 * 0.98, _dir - 2.5) * 0.9));
		draw_vertex(x + lengthdir_x(_dist * 0.98, _dir + 2.5), _yy + (lengthdir_y(_dist * 0.9 * 0.98, _dir + 2.5) * 0.9));
		draw_vertex(x + lengthdir_x(_dist * 0.98, _dir), _yy + lengthdir_y(_dist * 0.98, _dir));
		draw_primitive_end();
		i++;
	}

	draw_set_alpha(1/3);
	i = 0;

	repeat (5) {
		var _dir = lightray_dir[i];
		var _dist = lightray_dist[i];
		draw_primitive_begin(pr_trianglestrip);
		draw_vertex(x, _yy);
		draw_vertex(x + lengthdir_x(_dist, _dir - 5), _yy + lengthdir_y(_dist * 0.9, _dir - 5));
		draw_vertex(x + lengthdir_x(_dist, _dir + 5), _yy + lengthdir_y(_dist * 0.9, _dir + 5));
		draw_vertex(x + lengthdir_x(_dist, _dir), _yy + lengthdir_y(_dist, _dir));
		draw_primitive_end();
		i++;
	}
}

if (phase == 2) {
	var _radius = (life_time - 5) * 96;
	var _alpha = clamp(1 - ((life_time - 5) / 7), 0, 1) * 0.8;

	if (_alpha > 0) {
		draw_set_alpha(_alpha);
		d_circle(x, y - 80, _radius, false);

		if (_radius > 16) {
			draw_set_color(c_black);
			d_circle(x, y - 80, _radius - 16, false);
		}

		draw_set_alpha(1);
	}

	_radius = (640 / max(0.5, life_time * 1.25)) - life_time;

	if (_radius > 0) {
		draw_set_color(c_white);
		d_circle(x, y - 80, _radius, false);
	}
}

draw_set_alpha(heat_alpha);
d_rectangle_color(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), camera_get_view_x(view_camera[0]) + 640, camera_get_view_y(view_camera[0]) + 480, 65535, 65535, 255, 255, false);
draw_set_alpha(1);
