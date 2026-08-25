var _bounced = false;
var _bounced_forcedir = -1;
var _lane_distance = 40;

if (made == 0) {
	if (global.flag[1914] == 1)
		fuse_time += 4;

	var _overlap = false;

	if (collision_point(dest_x, dest_y, obj_dokiheart, 1, 1)) {
		_overlap = true;
	} else {
		with (obj_fusebomb) {
			if (id != other.id && grid_x == other.grid_x && grid_y == other.grid_y && has_heart) {
				_overlap = true;
				break;
			}
		}
	}

	if (_overlap) {
		var _box_x = camera_get_view_x(view_camera[0]) + 320;
		var _box_y = camera_get_view_y(view_camera[0]) + 240;

		if (instance_exists(obj_growtangle)) {
			_box_x = scr_get_box(4);
			_box_y = scr_get_box(5);
		}

		var _way = choose(0, 1);
		var _xx, _yy;

		repeat (2) {
			_xx = grid_x;
			_yy = grid_y;

			switch (_way) {
				case 0:
					switch (_xx) {
						case 0:
						case 2:
							_xx++;
							break;

						case 1:
						case 3:
							_xx--;
							break;
					}

					break;

				case 1:
					switch (_yy) {
						case 0:
						case 2:
							_yy++;
							break;

						case 1:
						case 3:
							_yy--;
							break;
					}

					break;
			}

			if (!collision_point((_box_x - (_lane_distance * 1.5)) + (_xx * _lane_distance), (_box_y - (_lane_distance * 1.5)) + (_yy * _lane_distance), obj_dokiheart, 1, 1)) {
				_overlap = false;

				with (obj_fusebomb) {
					if (id != other.id && grid_x == _xx && grid_y == _yy && (has_heart || fuse_time >= 20))
						_overlap = true;
				}

				if (!_overlap)
					break;
			}

			_way = 1 - _way;
		}

		if (_overlap) {
			_way = choose(0, 1);

			repeat (2) {
				_xx = grid_x;
				_yy = grid_y;

				switch (_way) {
					case 0:
						switch (_xx) {
							case 0:
							case 2:
								_xx--;
								break;

							case 1:
							case 3:
								_xx++;
								break;
						}

						break;

					case 1:
						switch (_yy) {
							case 0:
							case 2:
								_yy--;
								break;

							case 1:
							case 3:
								_yy++;
								break;
						}

						break;
				}

				if (_xx < 0)
					_xx += 4;

				if (_xx > 3)
					_xx -= 4;

				if (_yy < 0)
					_yy += 4;

				if (_yy > 3)
					_yy -= 4;

				if (!collision_point((_box_x - (_lane_distance * 1.5)) + (_xx * _lane_distance), (_box_y - (_lane_distance * 1.5)) + (_yy * _lane_distance), obj_dokiheart, 1, 1)) {
					_overlap = false;

					with (obj_fusebomb) {
						if (id != other.id && grid_x == _xx && grid_y == _yy && (has_heart || fuse_time >= 20))
							_overlap = true;
					}

					if (!_overlap)
						break;
				}

				_way = 1 - _way;
			}
		}

		if (!_overlap) {
			grid_x = _xx;
			grid_y = _yy;
			dest_x = (_box_x - (_lane_distance * 1.5)) + (grid_x * _lane_distance);
			dest_y = (_box_y - (_lane_distance * 1.5)) + (grid_y * _lane_distance);
		}
	}

	made = 1;
}

if (air_time <= 0) {
	frames_since_airtime++;
} else {
	frames_since_airtime = 0;
	air_time = max(0, air_time - (5.12 / air_height));

	if (air_time <= 0) {
		switch (mode) {
			case 2:
				snd_play(snd_bump);
				fuse_time = 10;
				x = dest_x;
				y = dest_y;
				break;

			default:
				mask_index = -1;
				x = dest_x;
				y = dest_y;

				with (obj_fusebomb) {
					if (id != other.id) {
						if (air_time <= 0) {
							if (grid_x == other.grid_x) {
								if (grid_y == other.grid_y) {
									_bounced = true;
									break;
								}
							}
						}
					}
				}

				if (grid_x < 0) {
					grid_x += 5;
					x += (_lane_distance * 5);
					dest_x += (_lane_distance * 5);
					_bounced = true;
				} else if (grid_x > 3) {
					grid_x -= 5;
					x -= (_lane_distance * 5);
					dest_x -= (_lane_distance * 5);
					_bounced = true;
				}

				if (grid_y < 0) {
					grid_y += 5;
					y += (_lane_distance * 5);
					dest_y += (_lane_distance * 5);
					_bounced = true;
				} else if (grid_y > 3) {
					grid_y -= 5;
					y -= (_lane_distance * 5);
					dest_y -= (_lane_distance * 5);
					_bounced = true;
				}

				if (_bounced)
					snd_play(snd_bump, 0.8, 1.02);
				else
					snd_play(snd_bump);

				break;
		}
	}
}

if (frames_since_airtime == 5) {
	snd_play(snd_bump, 0.8, 0.98);
	active = 1;

	if (global.flag[1914] == 2)
		quickburn_time = 2;
}

fuse_frame++;

if (fuse_frame >= 4)
	fuse_frame -= 4;

pulse_time++;

switch (fuse_time) {
	case 8:
		image_yscale = 2.25;
		image_xscale = image_yscale * 0.9;
		break;

	case 7:
		image_yscale = 3;
		image_xscale = image_yscale * 0.8;
		break;

	case 6:
		image_yscale = 3.25;
		image_xscale = image_yscale * 0.9;
		break;

	case 5:
		image_yscale = 3.5;
		image_xscale = image_yscale;
		break;

	case 4:
		image_yscale = 3.75;
		image_xscale = image_yscale;
		break;

	case 3:
		image_yscale = 3.9;
		image_xscale = image_yscale * 1.05;
		break;

	case 2:
	case 1:
	case 0:
		image_yscale = 4;
		image_xscale = image_yscale * 1.1;
		break;

	default:
		if (grow <= 1) {
			if (pulse_time >= 15 || (pulse_time >= 6 && fuse_time <= 36)) {
				pulse_time = 0;
				image_xscale = 2.75;
				image_yscale = 2.75;
			}

			image_xscale = max(2, (2 + ((image_xscale - 2) * 0.8)) - 0.01);
			image_yscale = max(2, (2 + ((image_yscale - 2) * 0.8)) - 0.01);
			break;
		}

		if (pulse_time >= 15)
			pulse_time = 0;

		image_xscale = max(2, (2 + ((image_xscale - 2) * 0.8)) - 0.01);
		image_yscale = max(2, (2 + ((image_yscale - 2) * 0.8)) - 0.01);
}

fuse_time--;

if (air_time <= 0) {
	if (quickburn_time > 0.01) {
		quickburn_time -= (1/3);

		if (frac(quickburn_time) < 0.01 || frac(quickburn_time) > 0.99)
			fuse_time -= 1;
	} else {
		quickburn_time = -1;
	}

	if (place_meeting(x, y, obj_heart)) {
		if (mode == 1) {
			if (frames_since_airtime >= 5)
				fuse_time = min(fuse_time, 1);
		} else {
			snd_play(snd_pombark);
			_bounced = true;

			if (frames_since_airtime > 1) {
				with (obj_purplecontrols)
					_bounced_forcedir = grid_direction;
			}
		}
	} else if (frames_since_airtime >= 10 && place_meeting(x, y, obj_pinkbombexplosion)) {
		if (inside_the_grid)
			fuse_time = min(fuse_time, 3);
	}
} else {
	fuse_time = max(fuse_time, 1);

	if (warn_time >= fuse_time)
		warn_time = fuse_time;
}

var _fuselength_scale = 1;

if (mode == 1)
	_fuselength_scale = 2;

image_index = clamp((fuse_time * _fuselength_scale) / 20, 0, 4);
image_speed = 0;

if (_bounced) {
	if (_bounced_forcedir != -1)
		bounce_dir = _bounced_forcedir;
	else if (bounce_dir == -1)
		bounce_dir = 180;

	grid_x += floor(0.5 + lengthdir_x(1, bounce_dir));
	grid_y += floor(0.5 + lengthdir_y(1, bounce_dir));
	dest_x += lengthdir_x(_lane_distance, bounce_dir);
	dest_y += lengthdir_y(_lane_distance, bounce_dir);
	air_height = 24;
	air_time = 1;
	alarm[0] = 1;
}

if (fuse_time <= 0) {
	snd_play(snd_explosion_mmx);
	scr_shakescreen();

	if (grow > 1) {
		with (obj_shake) {
			shakex = 13;
			shakey = 13;
		}
	}

	var _boom = instance_create_depth(x, y, -10, obj_pinkbombexplosion);
	_boom.image_xscale = _boom.image_xscale * grow;
	_boom.image_yscale = _boom.image_yscale * grow;
	var _dir = 0;

	repeat (4) {
		var _xx = x;
		var _yy = y;

		do {
			_xx += lengthdir_x(24, _dir);
			_yy += lengthdir_y(24, _dir);

			with (instance_place(_xx, _yy, obj_dokiheart)) {
				if (speed == 0) {
					if (lifetime >= 24)
						instance_destroy();
				}
			}

			_boom = instance_create_depth(_xx, _yy, -10, obj_pinkbombexplosion);
			_boom.sprite_index = spr_fusebomb_explosion_2;

			if (!inside_the_grid && (_dir == 0 || _dir == 180))
				_boom.mask_index = spr_fusebomb_explosion_2_oldmask;

			_boom.image_angle = _dir + 270;
			_boom.image_xscale = _boom.image_xscale * grow;
			_boom.image_yscale = _boom.image_yscale * grow;
		} until (_xx < camera_get_view_x(view_camera[0]) || _xx > (camera_get_view_x(view_camera[0]) + 640) || _yy < camera_get_view_y(view_camera[0]) || _yy > (camera_get_view_y(view_camera[0]) + 480));

		_dir += 90;
	}

	if (grow > 1) {
		with (obj_pink_battlemovement) {
			phase = 99;
			sprite_index = spr_pink_front_burnt;
			image_index = 0;
			image_speed = 0;
			y -= 24;
		}
	}

	with (instance_place(x, y, obj_dokiheart))
		instance_destroy();

	if (has_heart && x > scr_get_box(2) && x < scr_get_box(0) && y > scr_get_box(1) && y < scr_get_box(3)) {
		_boom = instance_create_depth(x, y, depth + 1, obj_dokiheart);
		_boom.tension_value = 3;
		_boom.maxlifetime = 150;
	}

	instance_destroy();
}
