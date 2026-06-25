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

creditalpha = 1;
y_pos = __view_get(e__VW.YView, 0);
x_pos = __view_get(e__VW.XView, 0) + (__view_get(e__VW.WView, 0) / 2);
line_height = 20;
continued_text[0] = stringsetloc("To be continued", "obj_credits_ch5_slash_Create_0_gml_25_0");
continued_text[1] = stringsetloc("in Chapter 6", "obj_credits_ch5_slash_Create_0_gml_26_0");
year_alpha = 0;
scr_lerpvar("year_alpha", -1, 1, 120);
alarm[0] = 180;
alarm[1] = 330;
