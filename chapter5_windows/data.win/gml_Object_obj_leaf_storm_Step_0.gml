if (!init) {
	center.x = xstart;
	center.y = ystart;

	if (target != -4) {
		offset.x = (target.x - target.sprite_xoffset) + (target.sprite_width / 2);
		offset.y = (target.y - target.sprite_yoffset) + target.sprite_height;
	}

	init = true;

	if (style == 1) {
		sprite_index = choose(spr_bush_leaf_pink, spr_bush_leaf2_pink, spr_bush_leaf3_pink);
		scr_darksize();
	}
}

if (global.pause_plat) {
	image_speed = 0;
	exit;
} else {
	image_speed = 0.25;
}

if (target != -4) {
	center.x = target.x;
	center.y = target.y;
}

var _str = 1;
var has_owner = instance_exists(owner);

if (has_owner)
	_str = owner.strength;

x = (center.x + offset.x) - (sin(siner / 8) * ((distance + start_distance + (_str * 5)) - 1));
var _yner = cos(siner / 8);
var _ys = 1;
var _ys_a = 0;

if (has_owner) {
	_ys_a = owner.ys[0];
	_ys = owner.ys[1];
}

y = center.y + ((offset.y + (_yner * (distance + start_distance) * 0.5)) * _ys);

if (start_distance > 0)
	start_distance -= 5;

var col = 32768;

if (style == 1)
	col = 16711935;

if (_yner < 0) {
	image_xscale = 1.75;
	image_yscale = 1.75;
} else {
	image_xscale = 2;
	image_yscale = 2;
}

if (downward)
	height -= floor(_str);
else
	height += floor(_str);

image_blend = merge_color(c_white, c_gray, clamp01(clamp01(-_yner) + (_ys_a / 2)));
distance += 0.25;
scr_depth(undefined, -20);

if (has_owner && owner.ys[0] > 0.5)
	depth += 1300200;

siner += (0.5 + (_str / 2));
cosiner++;
lifetime--;

if (!immortal && lifetime <= 0) {
	image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
} else if (image_alpha < 1) {
	image_alpha = scr_movetowards(image_alpha, 1, 0.25);
}
