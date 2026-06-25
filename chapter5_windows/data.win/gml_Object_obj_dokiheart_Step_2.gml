var _spd = point_distance(xdraw, ydraw, x, y);

if (_spd <= (speed + 1)) {
	xdraw = x;
	ydraw = y;
} else {
	var _dir = point_direction(xdraw, ydraw, x, y);
	xdraw += lengthdir_x((_spd * 0.2) + speed, _dir);
	ydraw += lengthdir_y((_spd * 0.2) + speed, _dir);
}

if (instance_exists(mother)) {
	x = mother.x;
	y = mother.y;
}
