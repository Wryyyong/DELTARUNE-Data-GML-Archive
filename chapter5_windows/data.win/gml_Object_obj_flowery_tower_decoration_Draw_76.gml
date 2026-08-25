if (!i_ex(obj_flowery_towery))
	exit;

var _towery = 921;

if (!init) {
	with (obj_flowery_towery)
		other.mid = obj_flowery_towery.x;

	init = true;
}

with (obj_flowery_towery) {
	other.rot = rotation + other.x;
	other.width = width + other.pop;
	other.height = height;
}

width -= 16;
rad = degtorad(rot);
siner = sin(rad);
depth = _towery.depth - ((siner * (100 + pop)) / 10);
