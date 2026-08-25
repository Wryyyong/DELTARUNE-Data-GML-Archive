if (init == 0) {
	init = 1;

	with (obj_genmarker) {
		if (extflag == "topfloor")
			other.marker_top = self;

		if (extflag == "bottomfloor")
			other.marker_bottom = self;
	}

	floorlerp = lerp(1, 0, (y - marker_top.y) / marker_bottom.y);
}

if (movetarget != -4) {
	y = scr_approach(y, movetarget.y, 8);
	reached_target = y == movetarget.y;
}

floorlerp = lerp(1, 0, (y - marker_top.y) / (marker_bottom.y - marker_top.y));
