if (!instance_exists(obj_plat_camera))
	exit;

var _cx = obj_plat_camera.x - 320;
var _cy = obj_plat_camera.y - 240;
x = _cx + timer_x;
y = _cy + timer_y;
sprite_index = timer_mainsprite;
depth = 5050;

with (obj_plat_player) {
	if (targetmode)
		other.depth = 1495;
}

scr_darksize();

with (su_act) {
	blocked = !other.count_up;
	cx = other.x;
	cy = other.y;
	x = cx;
	y = cy;
	sprite_index = other.timer_mainsprite;
	image_xscale = 2;
	image_yscale = 2;

	with (bwoosh) {
		x = other.cx + 42;
		y = other.cy + 54;
	}
}
