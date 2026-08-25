exit;
scr_get_vxy(0);
t++;
var _petals = petals;
var _wait = wait;
var _petals_spawned_per_frame = 1;
var _petals_spawned = 0;
var _hp = 0;

if (instance_exists(owner))
	_hp = owner.timer / owner.timermax;

for (var i = 0; i < _petals; i++) {
	var _x = vx + petals_xstart;
	var _y = vy + petals_ystart + letterbox_h;
	_x += lengthdir_x(petals_offset + (petals_spacing * i), 180 + angle);
	_y += lengthdir_y(petals_offset + (petals_spacing * i), 180 + angle);

	if (instance_exists(petal[i])) {
		with (petal[i]) {
			var _dist = point_distance(x, y, _x, _y);

			if (border_fixate) {
				speed = 0;
				xgoal = _x;
				ygoal = _y;
				x = _x;
				y = _y;
			} else {
				move_towards_point(_x, _y, _dist * spd);

				if (_dist <= 1) {
					border_fixate = 1;
					wait = 1;
					_wait = 20;
					scaling = false;
					scr_lerpvar("image_angle", image_angle, 0, _wait, 3, "out");
					scr_lerpvar("image_xscale", image_xscale, 2, _wait, 3, "out");
					scr_lerpvar("image_yscale", image_yscale, 2, _wait, 3, "out");
					speed = 0;
					spd = 0;
					xgoal = _x;
					ygoal = _y;
					x = _x;
					y = _y;
				}
			}
		}
	} else {
		if (i >= petals_start)
			petal[i] = make_new_petal(i, x, y, 510);
		else
			petal[i] = make_new_petal(i, x, y, 7439);

		_petals_spawned++;

		if (!global.start_in_platmode && _petals_spawned >= _petals_spawned_per_frame)
			exit;
	}
}

if (_petals_spawned == 0)
	all_spawned = true;
