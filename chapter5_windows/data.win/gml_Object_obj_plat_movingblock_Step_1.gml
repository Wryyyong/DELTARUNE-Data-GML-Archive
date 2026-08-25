var _paused = false;

if (global.pause_plat)
	_paused = true;

if (!_paused) {
	t++;

	switch (movetype) {
		case 1:
			x = xstart + (sin(fx * t) * ax);
			y = ystart + (sin(fy * t) * ay);
			break;

		case 2:
			x = xstart + (sin(fx * t) * ax);
			y += 2;

			if (y > (room_height + 100))
				instance_destroy();

			break;
	}
}

with (obj_plat_entity) {
	if (ground == other.id)
		scr_plat_snap_to_ground();
}
