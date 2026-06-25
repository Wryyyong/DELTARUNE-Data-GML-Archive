t = 0;
depth = 10050;
var _wait = obj_platswap.transition_timemax;
wait = _wait;
letterbox_hmax = 30;
letterbox_hmin = -letterbox_hmax - 10;
letterbox_h = letterbox_hmin;
scr_lerpvar("letterbox_h", letterbox_h, letterbox_hmax, wait, 3, "out");
angle = 8;
color = c_black;
alpha = 0.75;
spacing = 40;
scr_get_vxy(0);
petals_start = 7;
petals = petals_start;
all_spawned = false;
side = 0;
count = 0;
petals_xstart = 180;
petals_ystart = -10;
petals_xoff = 0;
petals_yoff = 0;
petals_offset = -30;
petals_xspacing = 20;
petals_yspacing = 4;
petals_spacingstart = 32;
petals_spacing = petals_spacingstart;

for (var i = 0; i < petals; i++)
	petal[i] = -4;

function shift_petals() {
	var _extrapetals = petals - petals_start;
	scr_lerpvar("petals_xoff", petals_xoff, _extrapetals * petals_xspacing, 10, 3, "out");
	scr_lerpvar("petals_yoff", petals_yoff, _extrapetals * -petals_yspacing, 10, 3, "out");
	var _initlen = petals_spacingstart * petals_start;
	var _len = _initlen / petals;
	scr_lerpvar("petals_spacing", petals_spacing, _len, 10, 3, "out");
}

shift_petals();

function make_new_petal(arg0, arg1, arg2, arg3) {
	var _petal = instance_create_depth(arg1, arg2, depth - 1, obj_petal);

	with (_petal) {
		sprite_index = arg3;
		xoff = 0;
		scr_get_vxy(0);
		image_index = 0;
		image_speed = 0;
		owner = -4;
		ff = 0.1 + random(0.1);
		t += (arg0 * 7);
		image_angle = irandom(360);
		yspace = -30;
		var _yspace = 30;
		scr_lerpvar("yspace", yspace, _yspace, other.wait, 3, "out");
		spd = 0.125;
		var _spdmax = 1;
		scr_lerpvar("spd", spd, _spdmax, other.wait, 3, "in");
		xgoal = x;
		ygoal = y;

		if (global.start_in_platmode && !other.all_spawned) {
			border_fixate = 1;
			image_xscale = scale;
			image_yscale = scale;
			image_angle = 0;
		}
	}

	return _petal;
}
