if (!init) {
	init = true;

	if (foreground_effect) {
		foreground_obj = instance_create(xstart, ystart, obj_wind_trail_foreground);
		foreground_obj.depth = depth - 200;
	}
}

depth = owner.depth;

if (i_ex(owner) && owner.ys[0] > 0.5)
	depth += 1295500;

distance = lerp(100, 30, 1 - scr_ease_in(lifetime / max_lifetime, 2));

if (global.pause_plat)
	exit;

var _psuedo_depth = 0;

if (lifetime > 0) {
	x = xstart + lengthdir_x(distance, direction);
	_psuedo_depth = lengthdir_y(distance, direction);

	if (draw_foreground) {
		if (_psuedo_depth > ystart)
			foreground = true;
		else
			foreground = false;
	}

	y = ystart + (_psuedo_depth * 0.5);
	var _str = 0;

	if (i_ex(owner))
		_str = owner.trail_strength;

	if (_str > 0 && rising) {
		height = scr_ease_in(1 - ((lifetime - rise_start) / max_lifetime), 3) * 500 * _str;
		y -= height;
	}

	direction -= 10;
}

var _length = array_length(points);
var i = _length - 1;

while (i >= 0) {
	points[i].life -= 1 / child_lifetime;

	if (points[i].life < 0)
		array_delete(points, i, 1);

	i--;
}

if (lifetime > 0) {
	if (!created) {
		xlast = x;
		ylast = y;
	}

	var _point = {
		x: xlast,
		y: ylast,
		life: 1 - (1 / child_lifetime),
		depth: depth,
		height: height,
		foreground: false,
		direction: 0,
		sidex: 0,
		sidey: 0
	};

	if (foreground_effect && foreground)
		_point.foreground = true;

	if (!created) {
		_point.direction = point_direction(xlast, ylast, x, y);
		created = true;
	} else {
		_point.direction = scr_angle_lerp(point_direction(_point.x, _point.y, x, y), point_direction(lastpoint.x, lastpoint.y, _point.x, _point.y), 0.5);
	}

	_point.sidex = lengthdir_x(1, _point.direction + 90);
	_point.sidey = lengthdir_y(1, _point.direction + 90);
	lastpoint = _point;
	array_insert(points, 0, _point);
}

if (lifetime <= (0 - child_lifetime))
	instance_destroy();

lifetime--;
ylast = y;
xlast = x;
