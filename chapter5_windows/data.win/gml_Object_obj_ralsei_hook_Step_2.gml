if (!instance_exists(owner)) {
	instance_destroy();
	exit;
}

if (stick) {
	x = owner.x + xoffset;
	y = owner.y + yoffset;
}

if (instance_exists(shrub)) {
	ralsei_hanging = true;
	shrub.x = x + 6;
	shrub.y = y + 50;
	shrub.depth = depth - 5;
	engaged = true;

	if (_act != -4) {
		_act.active = false;

		if (newx != 0) {
			_act.newx = newx;
			_act.newy = newy;
		}
	}

	if (_actsu != -4) {
		_actsu.active = true;

		if (newx != 0) {
			_actsu.newx = newx;
			_actsu.newy = newy;
		}
	}

	with (shrub) {
		if (place_meeting(x, y, obj_plat_bulletred))
			burn();
	}

	exit;
} else if (has_shrub) {
	has_shrub = false;
	ralsei_hanging = false;
	ralsei_ready = false;
	engaged = false;
	_actsu.active = false;
}

ralsei_hanging = false;
var ra = -4;

if (engaged) {
	with (obj_plat_follower) {
		if (name == "ralsei") {
			if ((platform_mode_target == other.id || platform_mode_target == other) && is_platform_mode > 0)
				other.ralsei_hanging = true;
			else
				other.engaged = false;

			ra = self;
		}
	}
}

if (_act != -4) {
	_act.active = !ralsei_hanging && active;

	if (newx != 0) {
		_act.newx = newx;
		_act.newy = newy;
	}
}

if (_actsu != -4 && ra != -4) {
	_actsu.active = can_cut_down && ra.is_platform_mode == 3 && ralsei_hanging && active;

	if (newx != 0) {
		_actsu.newx = newx;
		_actsu.newy = newy;
	}
}

ralsei_ready = ra != -4 && ra.is_platform_mode == 3 && ralsei_hanging;

if (ralsei_ready && _act != -4 && _act.blocked) {
	with (ra)
		drop_off_platform_mode();
}
