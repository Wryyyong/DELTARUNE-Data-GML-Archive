if (pulse >= 0) {
	pulse += 26;
	var i = 0;

	repeat (4) {
		if (instance_exists(child[i]) && draw_connection[i]) {
			var _dist = point_distance(dest_x, dest_y, child[i].dest_x, child[i].dest_y);

			if (pulse >= _dist && child[i].pulse < 0)
				child[i].pulse = pulse - _dist;

			if (pulse >= (_dist + pulse_length))
				pulse = -1;

			break;
		}

		i++;
	}

	if (i >= 4)
		pulse = -1;
}

if (doki_delay > 0) {
	doki_delay--;

	if (doki_delay <= 0) {
		var _doki_x = x;
		var _doki_y = y;
		var _doki_mother = id;
		var _backup_activated = false;

		if (instance_exists(doki_backup_node)) {
			with (obj_purplecontrols) {
				if (node_id == other.id) {
					_backup_activated = true;
				} else {
					var i = 0;

					repeat (4) {
						if (other.child[i] == node_id) {
							_backup_activated = true;
							break;
						}

						i++;
					}
				}
			}
		}

		if (_backup_activated) {
			_doki_x = doki_backup_node.x;
			_doki_y = doki_backup_node.y;
			_doki_mother = doki_backup_node.id;
		}

		with (instance_create_depth(_doki_x, _doki_y, 5, obj_dokiheart)) {
			visible = 0;
			mother = _doki_mother;
			act_to_change = other.act_to_change;
			image_alpha = 0;
			maxlifetime = -1;
		}
	}
}

if (speed > 0) {
	var _steer = 10;

	if (point_distance(x, y, dest_x, dest_y) >= (speed * 6)) {
		var _dest_dir = point_direction(x, y, dest_x, dest_y);

		if (_dest_dir > (direction + 180))
			_dest_dir -= 360;
		else if (_dest_dir < (direction - 180))
			_dest_dir += 360;

		if (direction > _dest_dir)
			direction -= _steer;
		else if (direction < _dest_dir)
			direction += _steer;
	} else {
		direction += (choose(-1, 1) * _steer);
	}
}
