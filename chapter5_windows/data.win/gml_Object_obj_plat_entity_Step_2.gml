if (visible_is_active && !visible)
	exit;

if (physics) {
	if (grounded && instance_exists(ground)) {
		if (ground.moving_platform || ground.rideable) {
			var _x = x + ground.dif_x;
			var _y = y + ground.dif_y;

			if (instance_place(_x, _y, obj_plat_block)) {
				if (!instance_place(_x, y, obj_plat_block))
					x = _x;

				if (!instance_place(x, _y, obj_plat_block))
					y = _y;
			} else {
				x = _x;
				y = _y;
			}

			if (grounded)
				scr_plat_snap_to_ground();
		}
	}
}
