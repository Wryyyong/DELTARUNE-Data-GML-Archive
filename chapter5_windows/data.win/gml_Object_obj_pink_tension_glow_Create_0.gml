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

apparent = 0;
alphamod = 1;
apparent = global.tension;
current = global.tension;
tsiner = 0;
healthbar_surf = -1;
change = 0;
changetimer = 15;
flashsiner = 0;
maxed = 0;
tamt = 0;

with (obj_tensionbar) {
	other.x = x;
	other.y = y;
}

draw_w_offset = function(arg0 = 0, arg1 = 0, arg2 = 0) {
	var xx = x;
	var yy = __view_get(e__VW.YView, 0) + 40;
	var z = 1;
};
