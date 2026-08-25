if (obj_index == 606) {
	silent = true;
	alarm[1] = 1;
	exit;
}

var _time = 6;
var _enddelay = 2;
var _r_offset = irandom(360);

if (instance_exists(obj_platswap))
	_time = max(_time, obj_platswap.transition_time + 4);

var _radius = 25 + round(10 * (flowers / 10));
var _flowers = flowers;

for (var i = 0; i <= _flowers; i++) {
	if (instance_exists(flower[i]))
		instance_destroy(flower[i]);

	var _len = _radius;

	if (i == 0)
		_len = 0;

	var _dir = ((i / _flowers) * 360) + _r_offset;
	var _x2 = x + lengthdir_x(_len, _dir);
	var _y2 = y + lengthdir_y(_len, _dir);
	var _x = _x2 + (choose(1, -1) * (30 + irandom(60)));
	var _y = _y2 + (choose(1, -1) * (30 + irandom(60)));
	flower[i] = instance_create(_x, _y, obj_flowerfx);

	with (flower[i]) {
		var _rng = irandom(_time / 2);
		start_x = x + ((_time - _rng) * other.hspeed);
		start_y = y + ((_time - _rng) * other.vspeed);
		target_x = _x2;
		target_y = _y2;
		move_lerp_time = _time - _rng;
		colored = other.colored;
		image_blend = other.image_blend;
	}
}

audio_stop_sound(snd_enemy_appear_quick);
snd_play(snd_enemy_appear_quick);
alarm[1] = _time + _enddelay;
