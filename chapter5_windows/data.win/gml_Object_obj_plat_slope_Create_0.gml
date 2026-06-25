moving_platform = false;
rideable = 0;
is_entity = 0;
is_slope = 0;
conveyor_hspeed = 0;
quicksand = 0;
depth = 3000;
is_slope = 1;
plattype = 0;

function set_slope() {
	x1 = x;
	y1 = y;
	x2 = x + sprite_width;
	y2 = y - sprite_height;
	m = (y2 - y1) / (x2 - x1);
}

set_slope();
