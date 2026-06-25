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

if (type == 0) {
	if (instance_exists(obj_plat_camera)) {
		obj_plat_camera.x += panx;
		obj_plat_camera.y += pany;
	} else {
		__view_set(e__VW.XView, 0, __view_get(e__VW.XView, 0) + panx);
		__view_set(e__VW.YView, 0, __view_get(e__VW.YView, 0) + pany);
	}
}

if (!global.pause_plat)
	pantimer += 1;

if (type == 1) {
	if (instance_exists(obj_plat_camera)) {
		obj_plat_camera.x = lerp(startx + 320, finalx + 320, pantimer / panmax);
		obj_plat_camera.y = lerp(starty + 240, finaly + 240, pantimer / panmax);
	} else {
		__view_set(e__VW.XView, 0, lerp(startx, finalx, pantimer / panmax));
		__view_set(e__VW.YView, 0, lerp(starty, finaly, pantimer / panmax));
	}
}

if (pantimer >= panmax)
	instance_destroy();
