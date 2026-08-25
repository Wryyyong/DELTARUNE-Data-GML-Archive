if (instance_exists(bwoosh)) {
	var draw_offset_x = 0;
	var draw_offset_y = 0;
	var idx = -1;
	var total = 0;
	var _acts = array_length(owner.__plat_acts);

	for (var i = 0; i < _acts; i++) {
		if (owner.__plat_acts[i].objectname == objectname)
			idx = i;

		if (owner.__plat_acts[i].active)
			total++;
	}

	if (total > 1) {
		draw_offset_x = lengthdir_x(20, (idx / total) * 360);
		draw_offset_y = lengthdir_y(20, (idx / total) * 360);
	}

	cx = bbox_left + (0.5 * (bbox_right - bbox_left)) + draw_offset_x;
	cy = bbox_top + (0.5 * (bbox_bottom - bbox_top)) + draw_offset_y;

	if (newx != -1)
		cx = newx + draw_offset_x;

	if (newy != -1)
		cy = newy + draw_offset_y;

	bwoosh.x = cx;
	bwoosh.y = cy;
	bwoosh.depth = 5000;
}
