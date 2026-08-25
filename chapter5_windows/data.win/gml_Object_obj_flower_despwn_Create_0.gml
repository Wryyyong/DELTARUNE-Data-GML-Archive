flowers = 6 + irandom(4);
var _r_offset = irandom(360);
var _time = 24;
var _radius = 35 + round(10 * (flowers / 10));
var _flowers = flowers;

for (var i = 0; i <= _flowers; i++) {
	var _len = _radius;

	if (i == 0)
		_len = 0;

	var _dir = ((i / _flowers) * 360) + _r_offset;
	var _x2 = x + lengthdir_x(_len, _dir);
	var _y2 = y + lengthdir_y(_len, _dir);
	var _x = _x2 + (choose(1, -1) * (30 + irandom(60)));
	var _y = _y2 + (choose(1, -1) * (30 + irandom(60)));
	flower[i] = instance_create(_x2, _y2, obj_flowerfx);

	with (flower[i]) {
		var _rng = irandom(8);
		colored = true;
		image_blend = other.image_blend;
		start_x = x;
		start_y = y;
		target_x = _x;
		target_y = _y;
		mode = 1;
		move_lerp_time = _time - _rng;
		alpha_lerp_time = _time - _rng;
		image_alpha = 1;
	}
}

scr_doom(id, 30);
