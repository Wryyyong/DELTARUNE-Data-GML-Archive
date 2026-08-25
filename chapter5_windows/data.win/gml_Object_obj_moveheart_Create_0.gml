enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

burst = 0;
shift = 1;
image_alpha = 0;
flytime = 8;
orange = false;

if (instance_exists(obj_heartmarker)) {
	distx = obj_heartmarker.x;
	disty = obj_heartmarker.y;
} else if (!instance_exists(obj_growtangle)) {
	distx = __view_get(e__VW.XView, 0) + 310;
	disty = __view_get(e__VW.YView, 0) + 160;
} else {
	distx = obj_growtangle.x - 10;
	disty = obj_growtangle.y - 10;
}

if (i_ex(obj_flowery_enemy) && obj_flowery_enemy.introcon == 1) {
	distx = camerax() + 245;
	disty = cameray() + 170;
}

if (i_ex(obj_pink_enemy) && obj_pink_enemy.myattackchoice == 5) {
	depth = -99999999;
	distx = camerax() + 315;
	disty = cameray() + 200;
}

dist = point_distance(x, y, distx, disty);
move_towards_point(distx, disty, dist / flytime);
alarm[0] = flytime;
image_speed = 0;
instance_create(x, y, obj_heartburst);
