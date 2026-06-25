var _ys = 0;

if (i_ex(owner))
	_ys = owner.ys[0];

draw_self_offset(0, -height + cos(cosiner / 5) + (_ys * 50));
var _str = strength;

if (global.pause_plat)
	exit;

if (i_ex(owner))
	_str = owner.strength;

if (downward)
	height -= floor(_str);
else
	height += floor(_str);
