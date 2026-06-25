if (!init) {
	trail_surf = surface_create(room_width, room_height);
	init = true;
}

var _length = array_length(points);
var i = array_length(points) - 1;

while (i >= 0) {
	points[i].life -= 1 / lifetime;

	if (life < 0)
		array_delete(points, i, 1);

	i--;
}

var _point = {
	x: xlast,
	y: ylast,
	color: c_white,
	life: 1 - (1 / lifetime)
};
array_insert(points, 0, _point);

if (demo) {
	var _angle_a = sin(siner / 20) * 45;
	scr_debug_print_persistent("angle", string(_angle_a));
	hingepos.x = camerax() + 320 + lengthdir_x(240, 270 + (sin(siner / 20) * 45));
	hingepos.y = cameray() + lengthdir_y(240, 270 + (sin(siner / 20) * 45));
	x = hingepos.x + lengthdir_x(80, (siner * 10) % 360);
	y = hingepos.y + lengthdir_y(80, (siner * 10) % 360);
	siner++;
}

ylast = y;
xlast = x;
