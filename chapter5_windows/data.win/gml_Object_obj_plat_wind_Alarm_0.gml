if (global.pause_plat) {
	alarm[0] = 2;
	exit;
}

var _len = irandom(sprite_height / 2) * choose(-1, 1);
var _dir = image_angle - 90;
var _x = x + lengthdir_x(_len, _dir);
var _y = y + lengthdir_y(_len, _dir);
var no_wind = false;
var wdir = 0;

with (obj_plat_windcontroller_new) {
	if (winddirection == -1 || strength == 0)
		no_wind = true;

	wdir = winddirection;
}

timer++;

if (strength > 0 && !no_wind) {
	var cx, cx2, cy, cy2;

	if (i_ex(obj_plat_camera)) {
		cx = obj_plat_camera.x - 240;
		cx2 = obj_plat_camera.x + 240;
		cy = obj_plat_camera.y - 240;
		cy2 = obj_plat_camera.y + 240;
	} else {
		cx = camerax();
		cx2 = cx + camerawidth();
		cy = cameray();
		cy2 = cy + cameraheight();
	}

	if ((timer % 25) == 0) {
		var _skip = false;

		with (obj_battlealphaer) {
			if (cur_alpha > 0.1)
				_skip = true;
		}

		if (!_skip) {
			var randx = random_range(max(bbox_left, cx - 200), min(bbox_right, cx2 + 200));
			var randy = random_range(max(bbox_top, cy - 200), min(bbox_bottom, cy2 + 200));
			var offx = lengthdir_x(-300, wdir);
			var offy = lengthdir_y(-300, wdir);

			with (instance_create_depth(offx + randx, offy + randy, 11000, obj_plat_windswirl)) {
				direction = wdir;
				speed = 10 + irandom(20);
			}
		}
	}
}

alarm[0] = 2;
