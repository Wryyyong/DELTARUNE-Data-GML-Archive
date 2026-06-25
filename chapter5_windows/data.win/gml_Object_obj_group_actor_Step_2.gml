if (active) {
	if (!reinit) {
		xstart = x;
		ystart = y;
		reinit = true;
	}

	for (var i = 0; i < count; i++) {
		actor[i].x = x + offset[i].x;
		actor[i].y = y + offset[i].y;

		if (auto_depth) {
			with (actor[i])
				scr_depth();
		}
	}
} else if (reinit) {
	reinit = false;
}
