vxprev = vx;
scr_get_vxy(0);
var _difx = floor(vx) - floor(vxprev);
var _shift = 0;
_shift = movespeed;

if (instance_exists(obj_plat_player)) {
	with (obj_plat_player) {
		if (!instance_place(x + _shift, y, obj_plat_block))
			x += _shift;

		if (grounded) {
			var _slope = instance_place(x, y - 5, obj_plat_slope_runner);

			if (instance_exists(_slope))
				ground = _slope;

			scr_plat_snap_to_ground();
		}

		if (_difx != 0) {
			scr_get_vxy(0);

			if ((x - mask_width) < vx)
				hspeed = max(0, hspeed);

			if ((x + (mask_width / 2)) > (vx + vw))
				hspeed = min(0, hspeed);
		}
	}
}

if (instance_exists(obj_plat_follower)) {
	with (obj_plat_follower) {
		if (!instance_place(x + _shift, y, obj_plat_block))
			x += _shift;

		if (grounded) {
			var _slope = instance_place(x, y - 5, obj_plat_slope_runner);

			if (instance_exists(_slope))
				ground = _slope;

			scr_plat_snap_to_ground();
		}
	}
}

x += movespeed;
