if (visible_is_active && !visible)
	exit;

var _wall;

if (wallcollision) {
	_wall = instance_place(x, y, obj_plat_block);

	if (!instance_exists(_wall) || (_wall.is_barrier && ignore_barriers)) {
		open_x = x;
		open_y = y;
		stuck_time = 0;
	}
}

if (physics && !paused && !custom_paused) {
	if (wallcollision) {
		if (instance_exists(_wall) && !(_wall.is_barrier && ignore_barriers) && enable_unstuck_failsafe) {
			stuck_time++;

			if (stuck_time >= 3) {
				stuck_time = 0;
				var _x = x;
				var _y = y;
				x = open_x;
				y = open_y;
				_wall = instance_place(x, y, obj_plat_block);

				if (instance_exists(_wall)) {
					if (_wall.moving_platform) {
						vspeed = 0;
						ground = _wall;
						scr_plat_snap_to_ground();
					} else {
					}
				}
			}
		}

		wallhitspd = 0;
		var _distcheck = 2;
		var _checks = ceil(abs(hspeed));

		repeat (_checks) {
			_wall = instance_place(x - _distcheck, y, obj_plat_block);

			if (_wall != -4 && hspeed <= 0 && !(_wall.is_barrier && ignore_barriers)) {
				if (hspeed < 0) {
					wallhitspd = hspeed;
					hspeed = 0;
				}

				if (x > _wall.bbox_right)
					x = _wall.bbox_right + (round(x) - bbox_left) + 2;
			}

			_wall = instance_place(x + _distcheck, y, obj_plat_block);

			if (_wall != -4 && hspeed >= 0 && !(_wall.is_barrier && ignore_barriers)) {
				if (hspeed > 0) {
					wallhitspd = hspeed;
					hspeed = 0;
				}

				if (x < _wall.bbox_left)
					x = _wall.bbox_left - (bbox_right - round(x)) - 2;
			}

			_distcheck++;
		}
	}

	ground = -4;
	groundedprev = grounded;
	landspd = 0;
	var _ycheck = y + clamp(dif_y * 4, 4, 18);

	if (vspeed > 0)
		_ycheck = y + ceil(abs(vspeed) + 4);

	var _ground = scr_ground_checks(x, _ycheck, 708);
	var _slope = -4;

	if (instance_exists(_ground)) {
		if (_ground.is_slope)
			_slope = _ground;
	}

	if (vspeed >= 0) {
		var _slopecheck = -4;

		if (!ds_exists(__checklist, ds_type_list))
			__checklist = ds_list_create();

		ds_list_clear(__checklist);
		var _num = collision_rectangle_list(bbox_left - 2, (y + bbox_bottom_r) - abs(speed) - 4, bbox_right + 2, y + bbox_bottom_r + 6 + abs(speed), obj_plat_slope, 1, 1, __checklist, 0);
		var i = 0;

		repeat (5) {
			slopecheck[i] = 0;
			i++;
		}

		for (i = 0; i < _num; i++) {
			var _check = ds_list_find_value(__checklist, i);
			slopecheck[i] = ds_list_find_value(__checklist, i);

			if (_check.image_xscale > 0) {
				if (bbox_right >= min(_check.x1, _check.x2) && bbox_right <= max(_check.x1, _check.x2))
					_slopecheck = _check;
				else if (bbox_left >= min(_check.x1, _check.x2) && bbox_left <= max(_check.x1, _check.x2))
					_slopecheck = _check;
			} else if (bbox_left >= min(_check.x1, _check.x2) && bbox_left <= max(_check.x1, _check.x2)) {
				_slopecheck = _check;
			} else if (bbox_right >= min(_check.x1, _check.x2) && bbox_right <= max(_check.x1, _check.x2)) {
				_slopecheck = _check;
			}
		}

		if (instance_exists(_slopecheck))
			_slope = _slopecheck;

		if (instance_exists(_slope))
			_ground = _slope;
	}

	if (can_ride_entities) {
		var _entity = scr_ground_entity_checks(x, _ycheck);

		if (instance_exists(_entity))
			_ground = _entity;
	}

	if (instance_exists(_ground) && vspeed >= 0 && !climbing) {
		if (!grounded)
			grounded = 1;

		grounded_lastX = x;
		ground = _ground;
		gravity = 0;
		gravity_direction = 270;
		landspd = vspeed;
		vspeed = 0;
		scr_plat_snap_to_ground();
	} else {
		if (grounded) {
			grounded = 0;
			ground = -4;
		}

		gravity = entity_gravity;
		gravity_direction = 270;
		_slope = instance_place(x, y, obj_plat_slope_runner);

		if (vspeed < 0 && instance_exists(_slope)) {
			while (!instance_place(x, y - 4, obj_plat_block) && instance_place(x, y, _slope))
				y -= 4;
		}
	}

	if (grounded && instance_exists(ground)) {
		if (ground.quicksand)
			y += ground.quicksand;

		if (ground.conveyor_hspeed != 0) {
			var _change = ground.conveyor_hspeed;

			if (!instance_place(x + _change, y, obj_plat_block))
				x += _change;
		}
	}

	if (wallcollision) {
		var _ceiling = instance_place(x, y - abs(vspeed), obj_plat_block);

		if (_ceiling != -4 && !(_ceiling.is_barrier && ignore_barriers) && vspeed < 0) {
			vspeed = 0;
			y += 2;
			gravity = entity_gravity;
			gravity_direction = 270;
		}
	}

	if (vspeed > max_fallspeed)
		vspeed = max_fallspeed;
}
