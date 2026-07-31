with (obj_heart) {
	if (visible) {
		sprite_index = spr_purpleheart;
		visible = 0;
	}

	canmove = 0;
}

heartshake_x = scr_approach(-heartshake_x, 0, 2);
heartshake_y = scr_approach(-heartshake_y, 0, 2);

if (abs(heartbump_x) > 2)
	heartbump_x = scr_approach(heartbump_x, 0, 2);
else
	heartbump_x = scr_approach(heartbump_x, 0, 1);

if (abs(heartbump_y) > 2)
	heartbump_y = scr_approach(heartbump_y, 0, 2);
else
	heartbump_y = scr_approach(heartbump_y, 0, 1);

var _input_buffer_length;

switch (mode) {
	case 3:
		if (buffer_boost > 0)
			_input_buffer_length = 6;
		else
			_input_buffer_length = 2;

		break;

	case 7:
		_input_buffer_length = 4;
		break;

	default:
		_input_buffer_length = 2;
}

var _input_buffered = false;
buffer_boost = scr_approach(buffer_boost, 0, 1);
var _pressed_something;

if ((life_time < 13 && i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 203) || life_time < 5) {
} else {
	if (left_h())
		press_l++;
	else
		press_l = 0;

	if (right_h())
		press_r++;
	else
		press_r = 0;

	if (up_h())
		press_u++;
	else
		press_u = 0;

	if (down_h())
		press_d++;
	else
		press_d = 0;

	if (buffer_l > 0)
		buffer_l = clamp(buffer_l - 1, min(press_l, 1), _input_buffer_length);

	if (buffer_r > 0)
		buffer_r = clamp(buffer_r - 1, min(press_r, 1), _input_buffer_length);

	if (buffer_u > 0)
		buffer_u = clamp(buffer_u - 1, min(press_u, 1), _input_buffer_length);

	if (buffer_d > 0)
		buffer_d = clamp(buffer_d - 1, min(press_d, 1), _input_buffer_length);

	_pressed_something = 0;

	if (left_p()) {
		buffer_l = _input_buffer_length;
		_input_buffered = true;
		_pressed_something += 2;
	}

	if (right_p()) {
		buffer_r = _input_buffer_length;
		_input_buffered = true;
		_pressed_something += 1;
	}

	if (up_p()) {
		buffer_u = _input_buffer_length;
		_input_buffered = true;
		_pressed_something += 4;
	}

	if (down_p()) {
		buffer_d = _input_buffer_length;
		_input_buffered = true;
		_pressed_something += 8;
	}

	var _hold_repeat_delay = 9;

	if (!_input_buffered) {
		var _hold_strongest = max(_hold_repeat_delay, press_l, press_r, press_u, press_d);

		if (press_l >= _hold_strongest)
			buffer_l = max(1, buffer_l);

		if (press_r >= _hold_strongest)
			buffer_r = max(1, buffer_r);

		if (press_u >= _hold_strongest)
			buffer_u = max(1, buffer_u);

		if (press_d >= _hold_strongest)
			buffer_d = max(1, buffer_d);
	}

	if (_input_buffered) {
		if (buffer_l < _input_buffer_length)
			buffer_l = 0;

		if (buffer_r < _input_buffer_length)
			buffer_r = 0;

		if (buffer_u < _input_buffer_length)
			buffer_u = 0;

		if (buffer_d < _input_buffer_length)
			buffer_d = 0;
	}
}

input_activated_l = 0;
input_activated_r = 0;
input_activated_u = 0;
input_activated_d = 0;
px = 0;
py = 0;
squished = 0;
var _wspeed = 0;

with (obj_heart)
	_wspeed = wspeed;

switch (mode) {
	case 0:
		if (press_r >= 1)
			px = _wspeed;

		if (press_l >= 1)
			px = -_wspeed;

		if (press_d >= 1)
			py = _wspeed;

		if (press_u >= 1)
			py = -_wspeed;

		x_ongrid += other.px;
		y_ongrid += other.py;
		break;

	case 1:
		var _laneswap_speed = 20;
		var _lane_distance = 56;
		var _ytarget = (lane_y - 1) * _lane_distance;

		if (y_ongrid == _ytarget) {
			if (buffer_u >= 1 && lane_y > 0) {
				input_activated_u++;
				snd_play(snd_wing);
				lane_y--;
				var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
				_dust.image_angle = 90;
			} else if (buffer_d >= 1 && lane_y < 2) {
				input_activated_d++;
				snd_play(snd_wing);
				lane_y++;
				var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
				_dust.image_angle = 270;
			}
		}

		if (y_ongrid != _ytarget) {
			var _y_old = y_ongrid;
			y_ongrid = scr_approach(y_ongrid, _ytarget, _laneswap_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = point_direction(0, _y_old, 0, other.y_ongrid);
				_trail.speed = 1;
			}

			if (y_ongrid == _ytarget) {
				if (y_ongrid < _y_old)
					heartshake_y = -5;
				else
					heartshake_y = 5;
			}
		}

		if (press_r >= 1)
			x_ongrid = min(x_ongrid + _wspeed, 63);

		if (press_l >= 1)
			x_ongrid = max(x_ongrid - _wspeed, -63);

		bg_y += 1.5;

		if (bg_y >= 78)
			bg_y -= 24;

		break;

	case 2:
		var _laneswap_speed = 22;
		var _lane_distance = 40;

		with (obj_heart) {
			with (instance_place(x, y, obj_fusebomb_big)) {
				if (active == 1) {
					obj_purplecontrols.squished = 1;
					_laneswap_speed = 10;
				}
			}
		}

		var _xtarget = (lane_x - 1.5) * _lane_distance;
		var _ytarget = (lane_y - 1.5) * _lane_distance;

		if (x_ongrid == _xtarget) {
			if (y_ongrid == _ytarget) {
				if (buffer_l >= 1 && lane_x > 0) {
					input_activated_l++;
					snd_play(snd_wing);
					lane_x--;
					grid_direction = 180;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 180;
				} else if (buffer_r >= 1 && lane_x < 3) {
					input_activated_r++;
					snd_play(snd_wing);
					lane_x++;
					grid_direction = 0;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 0;
				} else if (buffer_u >= 1 && lane_y > 0) {
					input_activated_u++;
					snd_play(snd_wing);
					lane_y--;
					grid_direction = 90;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 90;
				} else if (buffer_d >= 1 && lane_y < 3) {
					input_activated_d++;
					snd_play(snd_wing);
					lane_y++;
					grid_direction = 270;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 270;
				}
			}
		}

		if (x_ongrid != _xtarget) {
			var _x_old = x_ongrid;
			x_ongrid = scr_approach(x_ongrid, _xtarget, _laneswap_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = point_direction(_x_old, 0, other.x_ongrid, 0);
				_trail.speed = 1;
			}

			if (x_ongrid == _xtarget) {
				if (x_ongrid < _x_old)
					heartshake_x = -5;
				else
					heartshake_x = 5;
			}
		}

		if (y_ongrid != _ytarget) {
			var _y_old = y_ongrid;
			y_ongrid = scr_approach(y_ongrid, _ytarget, _laneswap_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = point_direction(0, _y_old, 0, other.y_ongrid);
				_trail.speed = 1;
			}

			if (y_ongrid == _ytarget) {
				if (y_ongrid < _y_old)
					heartshake_y = -5;
				else
					heartshake_y = 5;
			}
		}

		bg_pulse++;

		if (x_ongrid == _xtarget) {
			if (y_ongrid == _ytarget) {
				if (bg_pulse >= 25) {
					instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_fx_purpleripple);
					bg_pulse = 0;
				}
			}
		}

		break;

	case 3:
		with (obj_growtangle)
			visible = false;

		with (obj_heart)
			visible = false;

		var _laneswap_speed = 20;

		if (rotate_travel != 0)
			_laneswap_speed = 10;

		var _lane_distance = 56;
		var _heart_dir = point_direction(0, 0, lane_x, lane_y);
		var _heart_dist = point_distance(0, 0, lane_x, lane_y);
		bg_pulse++;

		if (heart_travel == 0) {
			var _move_dir = -1;
			var _move_dir_original = -1;

			if (buffer_u >= 1)
				_move_dir_original = 90;
			else if (buffer_d >= 1)
				_move_dir_original = 270;
			else if (buffer_l >= 1)
				_move_dir_original = 180;
			else if (buffer_r >= 1)
				_move_dir_original = 0;

			if (_move_dir_original >= 0) {
				var _allowed_input_angle = 44.9;
				_move_dir = _move_dir_original - image_angle - (sign(rotate_travel) * min(rotate_speed * 5, abs(rotate_travel)));

				if (_move_dir < 0)
					_move_dir += 360;

				if (_move_dir >= 360)
					_move_dir -= 360;

				if ((_move_dir <= (0 + _allowed_input_angle) || _move_dir >= (360 - _allowed_input_angle)) || (_move_dir >= (90 - _allowed_input_angle) && _move_dir <= (90 + _allowed_input_angle)) || (_move_dir >= (180 - _allowed_input_angle) && _move_dir <= (180 + _allowed_input_angle)) || (_move_dir >= (270 - _allowed_input_angle) && _move_dir <= (270 + _allowed_input_angle)))
					_move_dir = floor(0.5 + (_move_dir / 90)) * 90;
				else
					_move_dir = -1;
			}

			if (_move_dir == 90) {
				if (lane_x == 0) {
					if (can_move) {
						if (lane_y > -1) {
							snd_play(snd_wing);
							var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
							_dust.image_angle = 90;
							heart_angle = 90;
							heart_travel = _lane_distance;
						} else if (_pressed_something > 0) {
							heartshake_y = -3;
						}

						lane_y = max(-1, lane_y - 1);
					} else if (_pressed_something > 0) {
						heartshake_y = -3;
					}
				}
			} else if (_move_dir == 270) {
				if (lane_x == 0) {
					if (can_move) {
						if (lane_y < 1) {
							snd_play(snd_wing);
							var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
							_dust.image_angle = 270;
							heart_angle = 270;
							heart_travel = _lane_distance;
						} else if (_pressed_something > 0) {
							heartshake_y = 3;
						}

						lane_y = min(1, lane_y + 1);
					} else if (_pressed_something > 0) {
						heartshake_y = 3;
					}
				}
			} else if (_move_dir == 180) {
				if (lane_y == 0) {
					if (can_move) {
						if (lane_x > -1) {
							snd_play(snd_wing);
							var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
							_dust.image_angle = 180;
							heart_angle = 180;
							heart_travel = _lane_distance;
						} else if (_pressed_something > 0) {
							heartshake_x = -3;
						}

						lane_x = max(-1, lane_x - 1);
					} else if (_pressed_something > 0) {
						heartshake_x = -3;
					}
				}
			} else if (_move_dir == 0 || _move_dir == 360) {
				if (lane_y == 0) {
					if (can_move) {
						if (lane_x < 1) {
							snd_play(snd_wing);
							var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
							_dust.image_angle = 0;
							heart_angle = 0;
							heart_travel = _lane_distance;
						} else if (_pressed_something > 0) {
							heartshake_x = 3;
						}

						lane_x = min(1, lane_x + 1);
					} else if (_pressed_something > 0) {
						heartshake_x = 3;
					}
				}
			}

			if (heart_travel != 0) {
				switch (_move_dir_original) {
					case 0:
						input_activated_r++;
						break;

					case 90:
						input_activated_u++;
						break;

					case 180:
						input_activated_l++;
						break;

					case 270:
						input_activated_d++;
						break;
				}
			}
		}

		if (rotate_travel == 0) {
			rotate_speed = 0;
			rotate_momentum = clamp((rotate_momentum * 0.75) - 0.1, 0, 4);

			if (can_move) {
				if (bg_pulse >= 25) {
					instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_fx_purpleripple);
					bg_pulse = 0;
				}
			}
		}

		var _rotate_travel_old = rotate_travel;

		if (rotate_travel != 0) {
			with (obj_huge_anime_face)
				player_moved = 1;

			rotate_speed = clamp(rotate_speed + 0.2, 0.2 + rotate_momentum, 10);
			image_angle = scr_approach(image_angle, image_angle + rotate_travel, rotate_speed);
			rotate_travel = scr_approach(rotate_travel, 0, rotate_speed);

			if (rotate_travel == 0) {
				if (lane_x != 0 || lane_y != 0) {
					switch (floor(0.5 + ((point_direction(0, 0, lane_x, lane_y) + image_angle) / 90)) * 90) {
						case 0:
						case 360:
							lane_x = 1;
							lane_y = 0;
							break;

						case 90:
						case 450:
							lane_x = 0;
							lane_y = -1;
							break;

						case 180:
						case 540:
							lane_x = -1;
							lane_y = 0;
							break;

						case 270:
						case -90:
							lane_x = 0;
							lane_y = 1;
							break;

						default:
							lane_x = 0;
							lane_y = 0;
					}
				}

				image_angle = 0;
				heart_angle += (sign(_rotate_travel_old - rotate_travel) * 90);

				if (heart_angle < 0)
					heart_angle += 360;

				if (heart_angle >= 360)
					heart_angle -= 360;

				rotate_momentum += 1;
				x_shake = 4;

				with (obj_dokiheart) {
					switch (floor(0.5 + ((point_direction(other.x, other.y, x, y) + other.image_angle) / 90)) * 90) {
						case 0:
						case 360:
							lane_x = 1;
							lane_y = 0;
							break;

						case 90:
						case 450:
							lane_x = 0;
							lane_y = -1;
							break;

						case 180:
						case 540:
							lane_x = -1;
							lane_y = 0;
							break;

						case 270:
						case -90:
							lane_x = 0;
							lane_y = 1;
							break;

						default:
							lane_x = 0;
							lane_y = 0;
					}
				}
			}

			if (image_angle < 0)
				image_angle += 360;

			if (image_angle >= 360)
				image_angle -= 360;

			var _x_traveled = -(rotate_travel - _rotate_travel_old) * 0.8333333333333334 * 1.570795;

			with (obj_bulletparent) {
				if (object_index != obj_pinklanebullet)
					x += _x_traveled;
			}

			with (obj_slidedust)
				x += _x_traveled;

			with (obj_purplebg)
				bg_x += (_x_traveled / 4);
		}

		var _tirecorner_angle = (image_angle % 90) + 45;
		var _tire_lift;

		if (super <= 0)
			_tire_lift = lengthdir_y(96, _tirecorner_angle);
		else
			_tire_lift = -67.88 + ((lengthdir_y(96, _tirecorner_angle) + 67.88) * (super * (2/3)));

		if (!tire_lift_activated) {
			tire_lift_activated = true;
			tire_y = y - _tire_lift;
		}

		var _y_old = y;
		y = tire_y + _tire_lift;

		with (obj_growtangle)
			y = other.y;

		with (obj_pink_battlemovement) {
			if (mode == 6) {
				dest_y = (other.tire_y + ((_tire_lift + 67.88) * 1.5)) - 184;

				if (dest_y <= y) {
					if (other.rotate_speed != 0)
						hspeed = (hspeed * 0.5) + (other.rotate_speed * 0.334 * sign(-other.rotate_travel));
				}

				if (dest_y < y)
					vspeed = min(vspeed, (dest_y - y) * 1.25);
			}
		}

		with (obj_pinklanebullet)
			y += (other.y - _y_old);

		with (obj_dokiheart)
			y += (other.y - _y_old);

		if (box_momentum != 0) {
			var _x_traveled = -other.box_momentum;
			var _box_slowdown_factor = 10;

			if (rotate_travel == 0) {
				if (random(4) < abs(other.box_momentum)) {
					var _dust = instance_create_depth((x - 78) + random(156), y + 78, -24, obj_slidedust);
					_dust.sprite_index = spr_dust1;
				}

				_x_traveled = -other.box_momentum;
				box_momentum = scr_approach(box_momentum, 0, 0.1 + (box_momentum / _box_slowdown_factor));
			} else {
				if (irandom(3) == 0) {
					var _dust = instance_create_depth(x + lengthdir_x(108, _tirecorner_angle + 180), y + lengthdir_y(108, _tirecorner_angle + 180), -24, obj_slidedust);
					_dust.sprite_index = spr_dust1;
				}

				_x_traveled = -other.box_momentum / 4;
				box_momentum = scr_approach(box_momentum, 0, 0.1 + (box_momentum / (_box_slowdown_factor * 4)));
			}

			with (obj_bulletparent) {
				if (object_index != obj_pinklanebullet)
					x += _x_traveled;
			}

			with (obj_slidedust)
				x += _x_traveled;

			with (obj_purplebg)
				bg_x += (_x_traveled / 4);
		}

		if (rotate_travel == 0 && super >= 1) {
			super--;

			if (super == 1) {
				with (instance_create_depth(x, y, depth - 2, obj_pinkmeteor)) {
					image_xscale = 3.5;
					image_yscale = 3.5;
					mother = other.id;
				}
			}

			if (super > 0)
				rotate_speed = (rotate_speed * 0.9166666666666666) - 0.5;
			else
				rotate_speed = (rotate_speed * 0.8333333333333334) - 1;

			snd_play(snd_impact, 0.7 + (super * 0.1), 0.965 + (super * 0.035));
			rotate_travel = sign(_rotate_travel_old) * 90;
		}

		if (heart_travel != 0) {
			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = other.heart_angle;
				_trail.speed = 1;
			}

			heart_travel = scr_approach(heart_travel, 0, _laneswap_speed);

			if (rotate_travel != 0) {
				with (obj_heart)
					mask_index = mask_empty;
			}

			if (heart_travel == 0) {
				with (obj_heart)
					mask_index = spr_dodgeheartmask;

				if (heart_angle > 45 && heart_angle < 135)
					heartshake_y = -5;
				else if (heart_angle >= 135 && heart_angle <= 225)
					heartshake_x = -5;
				else if (heart_angle > 225 && heart_angle < 315)
					heartshake_y = 5;
				else
					heartshake_x = 5;
			}
		}

		_heart_dir = point_direction(0, 0, lane_x, lane_y);
		_heart_dist = point_distance(0, 0, lane_x, lane_y);
		x_ongrid = lengthdir_x(_heart_dist * _lane_distance, _heart_dir + image_angle) - lengthdir_x(heart_travel, heart_angle + image_angle);
		y_ongrid = lengthdir_y(_heart_dist * _lane_distance, _heart_dir + image_angle) - lengthdir_y(heart_travel, heart_angle + image_angle);
		break;

	case 4:
	case 5:
		var _laneswap_speed = 24;
		var _lane_distance = 126;
		var _xtarget = floor(0.5 + ((lane_x - 0.5) * _lane_distance));
		var _on_lane = false;
		var _lane_scroll_speed = 1.25;
		lane_scroll += _lane_scroll_speed;

		if (lane_scroll >= 16)
			lane_scroll -= 16;

		if (x_ongrid == _xtarget) {
			_on_lane = true;

			if (buffer_l >= 1 && lane_x > 0) {
				input_activated_l++;
				snd_play(snd_wing);
				lane_x--;
				_on_lane = false;
				var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
				_dust.image_angle = 180;
			} else if (buffer_r >= 1 && lane_x < 1) {
				input_activated_r++;
				snd_play(snd_wing);
				lane_x++;
				_on_lane = false;
				var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
				_dust.image_angle = 0;
			}
		}

		if (x_ongrid != _xtarget) {
			var _x_old = x_ongrid;
			x_ongrid = scr_approach(x_ongrid, _xtarget, _laneswap_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = point_direction(_x_old, 0, other.x_ongrid, 0);
				_trail.speed = 1;
			}

			if (x_ongrid == _xtarget) {
				if (x_ongrid < _x_old)
					heartshake_x = -5;
				else
					heartshake_x = 5;
			}
		}

		var _ymovementspace;

		switch (mode) {
			default:
				_ymovementspace = 105;
				break;
		}

		if (mode == 4 || !_on_lane) {
			if (press_d >= 1)
				y_ongrid = min(y_ongrid + _wspeed, _ymovementspace - 7);

			if (press_u >= 1)
				y_ongrid = max(y_ongrid - _wspeed, -_ymovementspace + 7);
		} else {
			if (buffer_d >= _input_buffer_length)
				heartbump_y = 4;

			if (buffer_u >= _input_buffer_length)
				heartbump_y = -4;

			if (lane_x == 0)
				y_ongrid = min(y_ongrid + _lane_scroll_speed, _ymovementspace - 7);
			else
				y_ongrid = max(y_ongrid - _lane_scroll_speed, -_ymovementspace + 7);
		}

		bg_y += 1.75;

		if (bg_y >= 94)
			bg_y -= 32;

		break;

	case 6:
		var _number_of_lanes = 3;
		var _lane_distance = 64;
		var _laneswap_speed = 22;

		if (made == 0) {
			lane_x = 1;
			lane_y = 0;
			lane_joint_number = -1;
			var _box_xscale = 1.5;
			var _box_yscale = 4/3;

			with (obj_growtangle) {
				image_xscale *= _box_xscale;
				image_yscale *= _box_yscale;
			}

			maze_destination = ds_list_create();
			ds_list_add(maze_destination, 0, 1, 2);
			ds_list_shuffle(maze_destination);
			var _list_vertical_lines = ds_list_create();
			var i = 0;

			repeat (3 * _number_of_lanes) {
				switch (i) {
					case 0:
						ds_list_add(_list_vertical_lines, 12);
						break;

					case 1:
						ds_list_add(_list_vertical_lines, 14);
						break;

					case 2:
						ds_list_add(_list_vertical_lines, 17);
						break;

					case 3:
						ds_list_add(_list_vertical_lines, 21);
						break;

					case 4:
						ds_list_add(_list_vertical_lines, 26);
						break;

					case 5:
						ds_list_add(_list_vertical_lines, 29);
						break;

					case 6:
						ds_list_add(_list_vertical_lines, 32);
						break;

					case 7:
						ds_list_add(_list_vertical_lines, 35);
						break;

					default:
						ds_list_add(_list_vertical_lines, 38);
						break;
				}

				i++;
			}

			ds_list_shuffle(_list_vertical_lines);
			var _lane = _number_of_lanes;

			repeat (_number_of_lanes) {
				_lane--;
				maze_distance[_lane] = ds_list_create();
				maze_direction[_lane] = ds_list_create();
				i = 0;
				var _xx = -(_lane_distance * ((_number_of_lanes - 1) / 2)) + (_lane_distance * _lane);
				var _yy = 0;

				repeat (6) {
					var _add_dist, _add_dir;

					if ((i % 2) == 0) {
						_add_dir = 270;
						_add_dist = ds_list_find_value(_list_vertical_lines, 0);
						ds_list_delete(_list_vertical_lines, 0);
					} else {
						_add_dir = choose(180, 0);
						_add_dist = 30 + (irandom(11) * 6);
					}

					_xx += lengthdir_x(_add_dist, _add_dir);
					_yy += lengthdir_y(_add_dist, _add_dir);

					if (_xx > 96) {
						if (_add_dir == 0) {
							_xx -= lengthdir_x(_add_dist, _add_dir);
							_add_dir = 180;
							_xx += lengthdir_x(_add_dist, _add_dir);
						}
					}

					if (_xx < -96) {
						if (_add_dir == 180) {
							_xx -= lengthdir_x(_add_dist, _add_dir);
							_add_dir = 0;
							_xx += lengthdir_x(_add_dist, _add_dir);
						}
					}

					if (_xx == (-_lane_distance + (ds_list_find_value(maze_destination, _lane) * _lane_distance))) {
						if (i >= 3)
							_add_dist += 6;

						_xx += lengthdir_x(6, _add_dir);
					}

					ds_list_add(maze_direction[_lane], _add_dir);
					ds_list_add(maze_distance[_lane], _add_dist);
					i++;
				}
			}

			ds_list_destroy(_list_vertical_lines);
			var _safety = choose(0, 1, 2);
			i = 0;

			repeat (_number_of_lanes) {
				if (i != _safety) {
					_bul = scr_fire_bullet((x - _lane_distance) + (i * _lane_distance), y + 200, obj_buzzsaw, 90, 7);
					_bul.friction = 0.2;
					_bul.visible = 0;
				} else {
					instance_create_depth((x - _lane_distance) + (i * _lane_distance), y + 64, depth - 1, obj_pinkhealheart);
				}

				var _bul = scr_fire_bullet((x - _lane_distance) + (i * _lane_distance), y - 130, obj_buzzsaw, 270, 0.2);
				_bul.visible = 0;
				i++;
			}

			surface_effect = surface_create(213, 189);
		}

		var _xtarget, _ytarget;

		if (lane_joint_number < 0) {
			_xtarget = (lane_x - ((_number_of_lanes - 1) / 2)) * _lane_distance;
			_ytarget = (lane_y - 0.5) * 128;
		} else {
			_xtarget = x_target;
			_ytarget = y_target;
		}

		if (x_ongrid == _xtarget) {
			if (y_ongrid == _ytarget) {
				if (buffer_l >= 1 && lane_x > 0) {
					input_activated_l++;
					snd_play(snd_wing);
					lane_x--;
					grid_direction = 180;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 180;
				} else if (buffer_r >= 1 && lane_x < (_number_of_lanes - 1)) {
					input_activated_r++;
					snd_play(snd_wing);
					lane_x++;
					grid_direction = 0;
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 0;
				} else if (buffer_d >= 1 && lane_y < 1) {
					input_activated_d++;
					snd_play(snd_wing);
					lane_y++;
					grid_direction = 270;
					lane_joint_number = 0;
					x_target = _xtarget + lengthdir_x(ds_list_find_value(maze_distance[lane_x], lane_joint_number), ds_list_find_value(maze_direction[lane_x], lane_joint_number));
					y_target = _ytarget + lengthdir_y(ds_list_find_value(maze_distance[lane_x], lane_joint_number), ds_list_find_value(maze_direction[lane_x], lane_joint_number));
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 270;
				}
			}
		}

		if (lane_joint_number < 0) {
			if (x_ongrid != _xtarget) {
				var _x_old = x_ongrid;
				x_ongrid = scr_approach(x_ongrid, _xtarget, _laneswap_speed);

				with (obj_heart) {
					var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
					_trail.direction = point_direction(_x_old, 0, other.x_ongrid, 0);
					_trail.speed = 1;
				}

				if (x_ongrid == _xtarget) {
					if (x_ongrid < _x_old)
						heartshake_x = -5;
					else
						heartshake_x = 5;
				}
			}

			if (y_ongrid != _ytarget) {
				var _y_old = y_ongrid;
				y_ongrid = scr_approach(y_ongrid, _ytarget, _laneswap_speed);

				with (obj_heart) {
					var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
					_trail.direction = point_direction(0, _y_old, 0, other.y_ongrid);
					_trail.speed = 1;
				}

				if (y_ongrid == _ytarget) {
					if (y_ongrid < _y_old)
						heartshake_y = -5;
					else
						heartshake_y = 5;
				}
			}
		} else if (x_ongrid != _xtarget || y_ongrid != _ytarget) {
			var _x_old = x_ongrid;
			var _y_old = y_ongrid;
			x_ongrid = scr_approach(x_ongrid, _xtarget, _laneswap_speed);
			y_ongrid = scr_approach(y_ongrid, _ytarget, _laneswap_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = point_direction(_x_old, _y_old, other.x_ongrid, other.y_ongrid);
				_trail.speed = 1;
			}

			if (x_ongrid == _xtarget && y_ongrid == _ytarget) {
				lane_joint_number++;

				if (lane_joint_number < (ds_list_size(maze_distance[lane_x]) - 1)) {
					x_target += lengthdir_x(ds_list_find_value(maze_distance[lane_x], lane_joint_number), ds_list_find_value(maze_direction[lane_x], lane_joint_number));
					y_target += lengthdir_y(ds_list_find_value(maze_distance[lane_x], lane_joint_number), ds_list_find_value(maze_direction[lane_x], lane_joint_number));
				} else if (lane_joint_number < ds_list_size(maze_distance[lane_x])) {
					x_target = (ds_list_find_value(maze_destination, lane_x) - ((_number_of_lanes - 1) / 2)) * _lane_distance;
					y_target += lengthdir_y(ds_list_find_value(maze_distance[lane_x], lane_joint_number), ds_list_find_value(maze_direction[lane_x], lane_joint_number));
				} else if (lane_joint_number < (ds_list_size(maze_distance[lane_x]) + 1)) {
					y_target = 64;
				} else {
					if (y_ongrid < _y_old)
						heartshake_y = -5;
					else
						heartshake_y = 5;

					global.turntimer = min(global.turntimer, 15);
				}
			}
		}

		break;

	case 7:
		var _heart_speed_multiplier = 1;
		var _tunnel_speed_multiplier = 1;

		if (global.flag[1914] == 2) {
			_heart_speed_multiplier = 1.1;
			_tunnel_speed_multiplier = 1.2;
		}

		var _scale = 3.75 - min(tunnel_lifetime * 0.0025, (tunnel_lifetime + 30) * 0.002, (tunnel_lifetime + 135) * 0.0015, (tunnel_lifetime + 390) * 0.001);
		var _box_xscale = _scale;
		var _box_yscale = _scale;

		if (made == 0) {
			if (!surface_exists(surface_effect))
				surface_effect = surface_create(300, 300);

			pattern_list = ds_list_create();
			rotate_speed = 12 * _heart_speed_multiplier;
			pattern_phase = -2;
			heart_angle = 270;

			if (difficulty == 0)
				tutorial_time = 300;
		}

		with (obj_growtangle) {
			if (sizer >= 1) {
				image_xscale = _box_xscale;
				image_yscale = _box_yscale;
			}
		}

		if (!instance_exists(obj_pink3durgenter) && tunnel_lifetime >= 1)
			instance_create_depth(x + 1, y + 1, -5, obj_pink3durgenter);

		var _rotation_to_go = 270 - heart_angle;
		var _rotation_speed = 4 + (abs(_rotation_to_go) / 6);
		var _heart_move_limit = 35 * _box_xscale;
		var _circle_grow_limit = 224;
		var _heart_zoomin_speed = 1;
		var _circle_interval = 188;
		var _tunnel_grow_factor = 32000;
		var _tunnel_grow_addition = 0.0375;

		if (difficulty <= 0)
			tunnel_speed_base = min(tunnel_lifetime / 10, 1.5 + (tunnel_lifetime / 50), 11) * _tunnel_speed_multiplier;
		else
			tunnel_speed_base = min(1.5 + (tunnel_lifetime / 15), 6.5 + (tunnel_lifetime / 60), 8.75 + (tunnel_lifetime / 180), 11) * _tunnel_speed_multiplier;

		if ((tunnel_lifetime % 60) == 1)
			show_debug_message("tunnel_lifetime: " + string(tunnel_speed_base));

		tunnel_speed = tunnel_speed_base;

		if (_rotation_to_go != 0)
			tunnel_speed /= (1 + (_rotation_speed / 20));

		var _heart_distance_to_center = point_distance(x_ongrid, y_ongrid, 0, 0);

		if (difficulty <= 0 && life_time < 40) {
			tunnel_speed += (((240 / max(1, life_time * 0.9)) * (40 - life_time)) / 40);
		} else if (difficulty > 0 && life_time < 20) {
			tunnel_speed += (((240 / max(1, life_time * 0.9)) * (20 - life_time)) / 20);
		} else {
			i = 0;

			repeat (8) {
				if (_heart_distance_to_center < (max(34, 59 - (tunnel_speed_base * 3)) - ((i * i) / 2))) {
					if (i == 0)
						tunnel_speed = max(tunnel_speed, 2);
					else
						tunnel_speed *= (4/3);

					_heart_zoomin_speed = _heart_zoomin_speed * 0.9375;
				} else {
					break;
				}

				i++;
			}
		}

		if (tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 2)) {
			tunnel_speed = 1/3;

			if (tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 8)) {
				tunnel_speed = 0.16666666666666666;

				if (tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 15))
					tunnel_speed = 0;
			}
		}

		var _tunnel_radius_old;
		_tunnel_radius_old[7] = 0;
		var i = 0;

		if (tunnel_speed > 0) {
			repeat (8) {
				_tunnel_radius_old[i] = tunnel_radius[i];

				if (tunnel_radius[i] > 0) {
					tunnel_radius[i] = (tunnel_radius[i] * (1 + (tunnel_radius[i] / (_tunnel_grow_factor / tunnel_speed)))) + (_tunnel_grow_addition * tunnel_speed);

					if (tunnel_radius[i] > _circle_grow_limit) {
						tunnel_radius[i] = 0;

						if (tunnel_lane_layer == i)
							tunnel_lane_layer--;
					}
				}

				i++;
			}
		}

		var _starting_radius = 12;
		tunnel_timer += tunnel_speed;

		if (tunnel_timer >= _circle_interval) {
			tunnel_timer -= _circle_interval;
			i = 8;

			repeat (7) {
				i--;
				tunnel_radius[i] = tunnel_radius[i - 1];
			}

			tunnel_radius[0] = _starting_radius;

			if (tunnel_radius[i] > 0) {
				tunnel_lane_layer++;

				if (tunnel_lane_layer >= 8)
					tunnel_lane_layer--;
			}

			with (obj_pinkzap) {
				tunnel_lane_layer++;

				if (tunnel_lane_layer >= 8)
					instance_destroy();
				else if (other.tunnel_radius[tunnel_lane_layer] <= 0)
					instance_destroy();
			}

			with (obj_pinktimeoutzap) {
				tunnel_lane_layer++;

				if (tunnel_lane_layer >= 8)
					instance_destroy();
				else if (other.tunnel_radius[tunnel_lane_layer] <= 0)
					instance_destroy();
			}

			with (obj_dokiheart) {
				tunnel_lane_layer++;

				if (tunnel_lane_layer >= 8)
					instance_destroy();
				else if (other.tunnel_radius[tunnel_lane_layer] <= 0)
					instance_destroy();
			}

			var _dokidir = irandom(3) * 90;
			pattern_phase++;

			if (pattern_phase >= 1) {
				var _variant = -1;
				var _dir = -1;

				if (ds_list_size(pattern_list) <= 0) {
					var _atk = -1;

					repeat (3) {
						var _angle;

						switch (_atk) {
							case 0:
								_atk = choose(1, 3, 4);

								switch (_atk) {
									case 0:
										_angle += (90 * choose(1, 2, 3));
										break;

									case 1:
										_angle += (45 + (90 * choose(1, 2)));
										break;

									case 4:
										_angle = 45 * choose(1, 3, 5, 7);
										break;

									default:
										_angle = 45 * irandom(7);
								}

								break;

							case 1:
								_atk = choose(-1, 3);

								switch (_atk) {
									case 0:
										_angle += (45 + (90 * choose(1, 2)));
										break;

									case 1:
										_angle += (90 * choose(1, 3));
										break;

									case 4:
										_angle = 45 * choose(1, 3, 5, 7);
										break;

									default:
										_angle = 45 * irandom(7);
								}

								break;

							case 2:
								_atk = choose(-1, 0);

								switch (_atk) {
									case 0:
										_angle += (90 * choose(0, 1, 3));
										break;

									default:
										_angle = 45 * irandom(7);
								}

								break;

							case 4:
								_atk = choose(-1, 0, 3, 4);

								switch (_atk) {
									case 0:
										_angle = 90 * irandom(3);
										break;

									case 1:
										_angle = 45 * choose(1, 3, 5, 7);
										break;

									case 4:
										_angle += 90;
										break;

									default:
										_angle = 45 * irandom(7);
								}

								break;

							case 3:
								if (ds_list_size(pattern_list) >= 4) {
									if (ds_list_find_value(pattern_list, ds_list_size(pattern_list) - 4) == 3) {
										_atk = -1;
										_angle = 45 * irandom(7);
									}
								}

								if (_atk == 3)
									_atk = choose(-1, 0, 1, 2, 3, 4);

								switch (_atk) {
									case 0:
									case 2:
										_angle = 90 * irandom(3);
										break;

									case 1:
									case 4:
										_angle = 45 * choose(1, 3, 5, 7);
										break;

									default:
										_angle = 45 * irandom(7);
								}

								break;

							default:
								_atk = choose(0, 1, 2, 3, 4);

								switch (_atk) {
									case 0:
									case 2:
										_angle = 90 * irandom(3);
										break;

									case 1:
									case 4:
										_angle = 45 * choose(1, 3, 5, 7);
										break;

									default:
										_angle = 45 * irandom(7);
								}
						}

						_angle = scr_wrap(_angle, 0, 360);

						if (_atk >= 0) {
							ds_list_add(pattern_list, _atk);
							ds_list_add(pattern_list, _angle);
						} else {
							break;
						}
					}
				}

				pattern_phase -= 1;
				_variant = ds_list_find_value(pattern_list, 0);
				_dir = ds_list_find_value(pattern_list, 1);
				ds_list_delete(pattern_list, 0);
				ds_list_delete(pattern_list, 0);

				if (ds_list_size(pattern_list) <= 0)
					pattern_phase -= 1;

				var _dir_add = choose(-1, 1) * 10;
				var _multiple = 1;
				var _repeats, _moving;

				switch (_variant) {
					case 0:
						if (_dir < 0)
							_dir = 90 * irandom(3);

						_repeats = 6;
						_moving = 0;
						break;

					case 1:
						if (_dir < 0)
							_dir = 45 * choose(1, 3, 5, 7);

						_repeats = 15;
						_moving = 0;
						break;

					case 2:
						if (_dir < 0)
							_dir = 90 * irandom(3);

						_repeats = 29;
						_moving = 0;
						break;

					case 3:
						if (_dir < 0)
							_dir = 45 * irandom(7);

						_repeats = 6 + irandom(2);
						_moving = choose(-1, 1) * choose(2.5, 5);

						if (ds_list_size(pattern_list) >= 2) {
							if (ds_list_find_value(pattern_list, 0) == 4 || ds_list_find_value(pattern_list, 0) == 2 || ds_list_find_value(pattern_list, 0) == 1)
								_repeats = 6;
						}

						break;

					default:
						if (_dir < 0)
							_dir = 45 * choose(1, 3, 5, 7);

						_repeats = 6;
						_moving = 0;
						_multiple = 2;
						break;
				}

				_dokidir = -1;
				_dir = scr_wrap((_dir - ((_dir_add / 2) * (_repeats - 1))) + pattern_direction, 0, 360);
				var _multiple_angle = 360 / _multiple;
				i = 0;

				repeat (_repeats * _multiple) {
					var _zap = instance_create_depth(scr_get_box(4) + 1, scr_get_box(5) + 1, -5, obj_pinkzap);

					with (_zap) {
						direction = _dir;
						wave_dir = direction * 8;
						pattern_speed = _moving;

						if (_moving != 0) {
							if (global.flag[1914] == 2)
								pattern_speed += (sign(_moving) * 2.5);
						}

						if ((i % _repeats) == 0 || (i % _repeats) == (_repeats - 1)) {
							mode = 0;
							mask_index = mask_empty;
						}

						if (_moving != 0)
							sprite_index = spr_pinkzap_arrow;
					}

					_dir = scr_wrap(_dir + _dir_add, 0, 360);
					i++;

					if (_multiple > 1) {
						if ((i % _repeats) == 0)
							_dir = scr_wrap((_dir + _multiple_angle) - (_dir_add * _repeats), 0, 360);
					}
				}
			}

			if (tunnel_radius[5] > 0 && _dokidir >= 0) {
				var _doki = instance_create_depth(scr_get_box(4) + 1, scr_get_box(5) + 1, -5, obj_dokiheart);

				with (_doki) {
					tension_value = 3;
					maxlifetime = 600;
					direction = scr_wrap(_dokidir + other.tunnel_lane_direction, 0, 360);
				}
			}

			if (tunnel_timer > 0) {
				var _offsetfix = tunnel_timer;
				tunnel_radius[0] = (tunnel_radius[0] * (1 + ((tunnel_radius[0] / _tunnel_grow_factor) * _offsetfix))) + (_tunnel_grow_addition * _offsetfix);
			}
		}

		if (buffer_u >= 1) {
			if (heart_travel == 0 && rotate_travel == 0) {
				input_activated_u++;
				heart_travel = -1;
				tutorial_time = 0;
			}
		}

		if (buffer_d >= 1) {
			if (heart_travel == 0 && rotate_travel == 0) {
				input_activated_d++;
				heart_travel = 1;
			}
		}

		if (buffer_l >= 1) {
			if (heart_travel == 0 && rotate_travel == 0) {
				input_activated_l++;
				rotate_travel -= 90;
			}
		}

		if (buffer_r >= 1) {
			if (heart_travel == 0 && rotate_travel == 0) {
				input_activated_r++;
				rotate_travel += 90;
			}
		}

		if (heart_travel >= 1) {
			if (tunnel_lane_layer >= 7)
				heart_travel = 0;
			else if (tunnel_radius[tunnel_lane_layer + 1] <= 0)
				heart_travel = 0;
			else if (tunnel_radius[tunnel_lane_layer + 1] > _heart_move_limit)
				heart_travel = 0;
		}

		if (heart_travel <= -1) {
			if (tunnel_lane_layer > 0)
				tunnel_lane_layer--;
			else
				heart_travel = 0;
		}

		if (heart_travel >= 1) {
			if (tunnel_lane_layer < 7) {
				if (tunnel_radius[tunnel_lane_layer] > 0 && tunnel_radius[tunnel_lane_layer] <= _heart_move_limit)
					tunnel_lane_layer++;
				else
					heart_travel = 0;
			} else {
				heart_travel = 0;
			}
		}

		heart_travel = clamp(heart_travel, -1, 1);

		if (heart_travel != 0) {
			if (heart_travel == 1 || heart_travel == -1) {
				snd_play(snd_wing);

				with (obj_heart) {
					var _dust = instance_create_depth(x + (image_xscale * 9), y + (image_yscale * 9), 0, obj_pinkdust);
					_dust.image_xscale = image_xscale;
					_dust.image_yscale = image_yscale;
					_dust.image_angle = 180 + (other.heart_travel * 90);
				}
			}

			if (tunnel_radius[tunnel_lane_layer] <= 0)
				tunnel_lane_layer = max(0, tunnel_lane_layer - 1);

			var _ht_old = heart_travel;

			if (heart_travel < 0)
				heart_travel = scr_approach(heart_travel, 0, 0.2 * _heart_zoomin_speed * _heart_speed_multiplier);
			else
				heart_travel = scr_approach(heart_travel, 0, 0.2 * _heart_speed_multiplier);

			with (obj_heart) {
				var _true_radius = other.tunnel_radius[other.tunnel_lane_layer];

				if (other.heart_travel < 0)
					_true_radius = (other.tunnel_radius[other.tunnel_lane_layer] * (1 + other.heart_travel)) + (other.tunnel_radius[other.tunnel_lane_layer + 1] * -other.heart_travel);

				if (other.heart_travel > 0)
					_true_radius = (other.tunnel_radius[other.tunnel_lane_layer - 1] * other.heart_travel) + (other.tunnel_radius[other.tunnel_lane_layer] * (1 - other.heart_travel));

				image_xscale = _true_radius / 48;
				image_yscale = image_xscale;
			}

			if ((life_time % 2) == 1) {
				with (obj_heart) {
					var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
					_trail.direction = other.heart_angle;
					_trail.speed = 1;
					_trail.image_xscale = image_xscale;
					_trail.image_yscale = image_yscale;
				}
			}

			if (heart_travel == 0) {
				switch (heart_angle) {
					case 0:
					case 360:
						heartshake_x = -3;
						break;

					case 90:
						heartshake_y = 3;
						break;

					case 180:
						heartshake_x = 3;
						break;

					case 270:
						heartshake_y = -3;
						break;
				}

				if (_ht_old < 0) {
					heartshake_x = -heartshake_x;
					heartshake_y = -heartshake_y;
				}
			}
		} else {
			with (obj_heart) {
				var _true_radius = other.tunnel_radius[other.tunnel_lane_layer];
				image_xscale = _true_radius / 48;
				image_yscale = image_xscale;
			}
		}

		if (rotate_travel != 0) {
			if (rotate_travel == 90 || rotate_travel == -90) {
				snd_play(snd_wing);

				with (obj_heart) {
					var _dust = instance_create_depth(x + (image_xscale * 9), y + (image_yscale * 9), 0, obj_pinkdust);
					_dust.image_xscale = image_xscale;
					_dust.image_yscale = image_yscale;
					_dust.image_angle = 90 - other.rotate_travel;
					_dust.image_speed = _dust.image_speed / 2;
				}
			}

			var _rt_old = rotate_travel;
			heart_angle = scr_approach(heart_angle, heart_angle + rotate_travel, rotate_speed);
			rotate_travel = scr_approach(rotate_travel, 0, rotate_speed);

			with (obj_heart) {
				var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
				_trail.direction = other.heart_angle - (sign(_rt_old) * 90);
				_trail.speed = 1;
				_trail.image_xscale = image_xscale;
				_trail.image_yscale = image_yscale;
			}

			if (rotate_travel == 0) {
				switch (heart_angle) {
					case 0:
					case 360:
						heartshake_y = -3;
						break;

					case 90:
						heartshake_x = -3;
						break;

					case 180:
						heartshake_y = 3;
						break;

					case 270:
						heartshake_x = 3;
						break;
				}

				if (_rt_old < 0) {
					heartshake_x = -heartshake_x;
					heartshake_y = -heartshake_y;
				}
			}
		}

		_rotation_to_go = 270 - heart_angle;
		_rotation_speed = 4 + (abs(_rotation_to_go) / 6);
		var _rotated_amount = clamp(_rotation_to_go, -_rotation_speed, _rotation_speed);
		heart_angle += _rotated_amount;

		if (heart_angle >= 360)
			heart_angle -= 360;

		if (heart_angle < 0)
			heart_angle += 360;

		tunnel_lane_direction += _rotated_amount;

		if (tunnel_lane_direction >= 360)
			tunnel_lane_direction -= 360;

		if (tunnel_lane_direction < 0)
			tunnel_lane_direction += 360;

		pattern_direction += _rotated_amount;

		if (pattern_direction >= 360)
			pattern_direction -= 360;

		if (pattern_direction < 0)
			pattern_direction += 360;

		var _hx, _hy;

		if (heart_travel != 0 && (tunnel_lane_layer - sign(heart_travel)) >= 0 && (tunnel_lane_layer - sign(heart_travel)) < 8) {
			_hx = lengthdir_x((tunnel_radius[tunnel_lane_layer] * (1 - abs(heart_travel))) + (tunnel_radius[tunnel_lane_layer - sign(heart_travel)] * abs(heart_travel)), heart_angle);
			_hy = lengthdir_y((tunnel_radius[tunnel_lane_layer] * (1 - abs(heart_travel))) + (tunnel_radius[tunnel_lane_layer - sign(heart_travel)] * abs(heart_travel)), heart_angle);
		} else {
			_hx = lengthdir_x(tunnel_radius[tunnel_lane_layer], heart_angle);
			_hy = lengthdir_y(tunnel_radius[tunnel_lane_layer], heart_angle);
		}

		x_ongrid = _hx;
		y_ongrid = _hy;

		with (obj_growtangle) {
			other.x_ongrid = clamp(other.x_ongrid, bbox_left - x, bbox_right - x);
			other.y_ongrid = clamp(other.y_ongrid, bbox_top - y, bbox_bottom - y);
		}

		with (obj_pinkzap) {
			if (tunnel_lane_layer < 7) {
				if (tunnel_lane_layer == other.tunnel_lane_layer && mode == 1) {
					active = 1;
					mask_index = -1;
				} else {
					active = 0;
					mask_index = mask_empty;
				}

				if (tunnel_lane_layer == other.tunnel_lane_layer)
					highlight = 2;
				else if (tunnel_lane_layer == (other.tunnel_lane_layer - 1))
					highlight = 1;
				else
					highlight = 0;

				image_xscale = other.tunnel_radius[tunnel_lane_layer] / 64;
				image_yscale = image_xscale;
				var _dir = direction;
				_dir += (pattern_speed + _rotated_amount);

				if (_dir < 0)
					_dir += 360;

				if (_dir >= 360)
					_dir -= 360;

				direction = _dir;
				x = other.x + 1 + lengthdir_x(other.tunnel_radius[tunnel_lane_layer] - (image_xscale / 2), direction - (sign(pattern_speed) * 90));
				y = other.y + 1 + lengthdir_y(other.tunnel_radius[tunnel_lane_layer] - (image_yscale / 2), direction - (sign(pattern_speed) * 90));

				if (pattern_speed == 0)
					image_angle = direction + 90;
				else
					image_angle = direction;

				if (other.tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 16))
					life_time = max(99999, life_time);
			} else {
				instance_destroy();
			}
		}

		with (obj_pinktimeoutzap) {
			if (tunnel_lane_layer < 7) {
				image_xscale = other.tunnel_radius[tunnel_lane_layer] / 64;
				image_yscale = image_xscale;
				radius = other.tunnel_radius[tunnel_lane_layer] - (image_xscale / 2);

				if (other.tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 16))
					life_time = max(99999, life_time);
			} else {
				instance_destroy();
			}
		}

		with (obj_dokiheart) {
			if (tunnel_lane_layer < 7) {
				image_xscale = other.tunnel_radius[tunnel_lane_layer] / 48;
				image_yscale = image_xscale;
				direction = scr_wrap(direction + _rotated_amount, 0, 360);
				x = other.x + 1 + lengthdir_x(other.tunnel_radius[tunnel_lane_layer] - (image_xscale / 2), direction);
				y = other.y + 1 + lengthdir_y(other.tunnel_radius[tunnel_lane_layer] - (image_yscale / 2), direction);
				xdraw = x;
				ydraw = y;
				visual_scale = 2;
				image_xscale /= visual_scale;
				image_yscale /= visual_scale;

				if (other.tunnel_radius[tunnel_lane_layer] > (_heart_move_limit + 16))
					lifetime = max(99999, lifetime);
			} else {
				instance_destroy();
			}
		}

		with (obj_pink3durgenter) {
			if (instance_exists(obj_growtangle)) {
				radius = 37 * obj_growtangle.image_xscale;

				if (instance_exists(obj_heart)) {
					var _damagedir = point_direction(scr_get_box(4), scr_get_box(5), obj_heart.x + 9, obj_heart.y + 9);
					x = scr_get_box(4) + lengthdir_x(radius, _damagedir);
					y = scr_get_box(5) + lengthdir_y(radius, _damagedir);
				}
			}

			image_xscale = radius / 64;
			image_yscale = image_xscale;
		}

		with (obj_pinkdust) {
			var _dir = point_direction(other.x, other.y, x, y);
			var _dist = point_distance(other.x, other.y, x, y);
			var _origdist = _dist;
			_dir = scr_wrap(_dir + _rotated_amount, 0, 360);
			_dist = (_dist * (1 + (_dist / (_tunnel_grow_factor / other.tunnel_speed)))) + (_tunnel_grow_addition * other.tunnel_speed);
			var _scaling = max(1, _dist / _origdist);
			speed *= _scaling;
			image_xscale *= _scaling;
			image_yscale *= _scaling;
			image_angle += _rotated_amount;
			x = other.x + lengthdir_x(_dist, _dir);
			y = other.y + lengthdir_y(_dist, _dir);
		}

		with (obj_pinktrail) {
			var _spr_offset = 9;
			var _dir = point_direction(other.x, other.y, x + (_spr_offset * image_xscale), y + (_spr_offset * image_yscale));
			var _dist = point_distance(other.x, other.y, x + (_spr_offset * image_xscale), y + (_spr_offset * image_yscale));
			var _origdist = _dist;
			_dir = scr_wrap(_dir + _rotated_amount, 0, 360);
			_dist = (_dist * (1 + (_dist / (_tunnel_grow_factor / other.tunnel_speed)))) + (_tunnel_grow_addition * other.tunnel_speed);
			var _scaling = max(1, _dist / _origdist);
			speed *= _scaling;
			image_xscale *= _scaling;
			image_yscale *= _scaling;
			x = (other.x - (_spr_offset * image_xscale)) + lengthdir_x(_dist, _dir);
			y = (other.y - (_spr_offset * image_yscale)) + lengthdir_y(_dist, _dir);
		}

		i = 0;

		repeat (6) {
			if (_rotated_amount != 0) {
				var _dir = point_direction(0, 0, array_stars_x[i], array_stars_y[i]);
				var _dist = point_distance(0, 0, array_stars_x[i], array_stars_y[i]);
				array_stars_x[i] = lengthdir_x(_dist, _dir + _rotated_amount);
				array_stars_y[i] = lengthdir_y(_dist, _dir + _rotated_amount);
			}

			array_stars_x[i] = array_stars_x[i] * (1.1 + ((tunnel_speed_base - 1.5) / 24));
			array_stars_y[i] = array_stars_y[i] * (1.1 + ((tunnel_speed_base - 1.5) / 24));
			i++;
		}

		if ((array_stars_x[5] == 0 && (tunnel_lifetime % 5) == 0) || point_distance(0, 0, array_stars_x[5], array_stars_y[5]) > 200) {
			i = 0;

			repeat (5) {
				array_stars_x[i + 1] = array_stars_x[i];
				array_stars_y[i + 1] = array_stars_y[i];
				i++;
			}

			var _randir = random(360);
			var _randist = (128 + random(64)) * max(0.2, 1.15 - (tunnel_speed_base / 10));
			array_stars_x[0] = lengthdir_x(_randist, _randir);
			array_stars_y[0] = lengthdir_y(_randist, _randir);
		}

		bg_pulse++;

		if (heart_travel == 0) {
			if (rotate_travel == 0) {
				if (bg_pulse >= 25) {
					instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_fx_purpleripple);
					bg_pulse = 0;
				}
			}
		}

		if (tutorial_time > 0) {
			tutorial_time--;
			global.turntimer++;
		} else {
			tunnel_lifetime++;
		}

		break;

	case 8:
		var _laneswap_speed = 22;

		if (made == 0) {
			life_time = 0;
			pattern_phase = 0;
			pattern_time = 0;
			var _li_nodes = ds_list_create();
			var _node_dist = 54;
			var _h_multi = 2.125;

			switch (difficulty) {
				case 0:
					node_id = instance_create_depth(camerax() + 320, cameray() + 360, 0, obj_pinknode);
					ds_list_add(_li_nodes, node_id);

					with (ds_list_find_value(_li_nodes, 0)) {
						checkpoint = 2;
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 1)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 3)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					var _acts;

					with (ds_list_find_value(_li_nodes, 4))
						_acts[0] = instance_create_depth(x, y, 2, obj_pinknodeact);

					with (ds_list_find_value(_li_nodes, 5))
						_acts[1] = instance_create_depth(x, y, 2, obj_pinknodeact);

					with (ds_list_find_value(_li_nodes, 7))
						_acts[2] = instance_create_depth(x, y, 2, obj_pinknodeact);

					var _randnode = choose(2, 6, 8);

					with (ds_list_find_value(_li_nodes, _randnode)) {
						doki_delay = 45;
						act_to_change = _acts[irandom(2)];

						switch (_randnode) {
							case 2:
								doki_backup_node = ds_list_find_value(_li_nodes, choose(6, 8));
								break;

							case 6:
								doki_backup_node = ds_list_find_value(_li_nodes, choose(2, 8));
								break;

							case 8:
								doki_backup_node = ds_list_find_value(_li_nodes, choose(2, 6));
								break;
						}
					}

					break;

				case 1:
					node_id = instance_create_depth(camerax() + 320, cameray() + 360, 0, obj_pinknode);
					ds_list_add(_li_nodes, node_id);

					with (ds_list_find_value(_li_nodes, 0)) {
						checkpoint = 2;
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
						hp = 2;
					}

					with (ds_list_find_value(_li_nodes, 1)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 3)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 2))
						child[2] = ds_list_find_value(_li_nodes, 7);

					with (ds_list_find_value(_li_nodes, 4))
						child[0] = ds_list_find_value(_li_nodes, 6);

					with (ds_list_find_value(_li_nodes, 1)) {
						var _acts;
						_acts[0] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[0])
							pattern = 1;
					}

					with (ds_list_find_value(_li_nodes, 3)) {
						var _acts;
						_acts[1] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[1]) {
							pattern = 1;
							pattern_dir = 180;
						}
					}

					with (ds_list_find_value(_li_nodes, 5)) {
						doki_delay = 30;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					with (ds_list_find_value(_li_nodes, 8)) {
						doki_delay = 30;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					break;

				case 2:
					node_id = instance_create_depth(camerax() + 320, cameray() + 360, 0, obj_pinknode);
					ds_list_add(_li_nodes, node_id);

					with (ds_list_find_value(_li_nodes, 0)) {
						checkpoint = 2;
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
						hp = 4;
					}

					with (ds_list_find_value(_li_nodes, 1)) {
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 5))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 3)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * _h_multi));
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
					}

					with (ds_list_find_value(_li_nodes, 10))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));

					with (ds_list_find_value(_li_nodes, 1)) {
						var _acts;
						_acts[0] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[0])
							pattern = 1;
					}

					with (ds_list_find_value(_li_nodes, 3)) {
						var _acts;
						_acts[1] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[1]) {
							pattern = 1;
							pattern_dir = 180;
						}
					}

					with (ds_list_find_value(_li_nodes, 5)) {
						var _acts;
						_acts[2] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[2]) {
							pattern = 2;
							pattern_dir = 210;
						}
					}

					with (ds_list_find_value(_li_nodes, 7)) {
						doki_delay = 60;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					with (ds_list_find_value(_li_nodes, 8)) {
						doki_delay = 30;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					with (ds_list_find_value(_li_nodes, 9)) {
						doki_delay = 60;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					with (ds_list_find_value(_li_nodes, 12)) {
						doki_delay = 30;
						act_to_change = ds_list_find_value(_li_nodes, 0);
					}

					break;

				case 3:
					node_id = instance_create_depth(camerax() + 320, cameray() + 360, 0, obj_pinknode);
					ds_list_add(_li_nodes, node_id);

					with (ds_list_find_value(_li_nodes, 0)) {
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));
						checkpoint = 2;
					}

					node_start = ds_list_find_value(_li_nodes, 0);

					with (ds_list_find_value(_li_nodes, 1))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 2))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));

					with (ds_list_find_value(_li_nodes, 3))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));

					with (ds_list_find_value(_li_nodes, 4))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));

					with (ds_list_find_value(_li_nodes, 5))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));

					with (ds_list_find_value(_li_nodes, 6))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));

					with (ds_list_find_value(_li_nodes, 7))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 8))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));

					with (ds_list_find_value(_li_nodes, 9))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 10))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist));

					with (ds_list_find_value(_li_nodes, 11))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist * 1.5));

					with (ds_list_find_value(_li_nodes, 12))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist));

					with (ds_list_find_value(_li_nodes, 13))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 14))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist));

					with (ds_list_find_value(_li_nodes, 15))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist * 2.5));

					with (ds_list_find_value(_li_nodes, 16))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1.75));

					with (ds_list_find_value(_li_nodes, 17))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));

					with (ds_list_find_value(_li_nodes, 18))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1.25));

					with (ds_list_find_value(_li_nodes, 19))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 20))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 2));

					with (ds_list_find_value(_li_nodes, 21))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));

					with (ds_list_find_value(_li_nodes, 22))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1.25));

					with (ds_list_find_value(_li_nodes, 23))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist));

					with (ds_list_find_value(_li_nodes, 24))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 2.75));

					with (ds_list_find_value(_li_nodes, 25))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 26))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 27))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 28))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist));

					with (ds_list_find_value(_li_nodes, 29))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 30))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * 2));

					with (ds_list_find_value(_li_nodes, 31))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist * 2));

					with (ds_list_find_value(_li_nodes, 32))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1.25));

					with (ds_list_find_value(_li_nodes, 33))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 34))
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 35))
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist * 3));

					with (ds_list_find_value(_li_nodes, 36))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 37))
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist * 1));

					with (ds_list_find_value(_li_nodes, 38))
						ds_list_add(_li_nodes, fnc_make_node(0, _node_dist * 2.375));

					with (ds_list_find_value(_li_nodes, 39)) {
						var _acts;
						_acts[0] = instance_create_depth(x, y, 2, obj_pinknodeact);

						with (_acts[0]) {
							mother = other.id;
							mode = 1;
						}
					}

					var _li_size = ds_list_size(_li_nodes);

					with (ds_list_find_value(_li_nodes, 5)) {
						ds_list_add(_li_nodes, fnc_make_node(1, _node_dist * 1.25));
						draw_connection[1] = false;

						with (ds_list_find_value(_li_nodes, _li_size)) {
							child[3] = other.id;
							draw_connection[3] = true;
							checkpoint = 1;
							darkify = 1;
						}
					}

					with (ds_list_find_value(_li_nodes, 12)) {
						ds_list_add(_li_nodes, fnc_make_node(2, _node_dist * 1.25));
						draw_connection[2] = false;

						with (ds_list_find_value(_li_nodes, _li_size + 1)) {
							child[0] = other.id;
							draw_connection[0] = true;
							checkpoint = 1;
							darkify = 1;
						}
					}

					with (ds_list_find_value(_li_nodes, 23)) {
						ds_list_add(_li_nodes, fnc_make_node(3, _node_dist));
						draw_connection[3] = false;

						with (ds_list_find_value(_li_nodes, _li_size + 2)) {
							child[1] = other.id;
							draw_connection[1] = true;
							checkpoint = 1;
							darkify = 1;
						}
					}

					with (obj_pinknode) {
						direction = random(360);
						speed = 0.25;
					}

					break;
			}

			ds_list_destroy(_li_nodes);

			with (obj_pinknode)
				event_user(0);
		}

		switch (difficulty) {
			case 3:
				var _frequency = 36 + (clamp(hits - 1, 0, 4) * 2);

				switch (pattern_phase) {
					case 0:
						if (pattern_time < 2)
							pattern_time++;
						else if ((x + x_ongrid) > (camerax() + 320 + 96))
							pattern_phase++;

						pattern_time = _frequency;
						break;

					case 1:
						pattern_time++;

						if (pattern_time >= _frequency) {
							show_debug_message("_frequency: " + string(_frequency));

							with (instance_create_depth(camerax() + 320, cameray() + 140, 2, obj_pinknodeact)) {
								pattern = 3;
								node_id = other.node_start;
								heart_travel = point_distance(x, y, node_id.dest_x, node_id.dest_y);
							}

							pattern_time = 0;
						}

						if ((life_time % 12) == 0) {
							with (node_start)
								pulse = irandom(8);
						}

						break;
				}

				break;
		}

		if (instance_exists(node_id)) {
			if (can_move && heart_travel <= 0) {
				var _moved = false;
				var _old_node = node_id;

				if (buffer_l >= 1 && instance_exists(node_id.child[2])) {
					input_activated_l++;
					direction = 180;
					snd_play(snd_wing);
					_moved = true;
					node_id = node_id.child[2];
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 180;
				} else if (buffer_r >= 1 && instance_exists(node_id.child[0])) {
					input_activated_r++;
					direction = 0;
					snd_play(snd_wing);
					_moved = true;
					node_id = node_id.child[0];
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 0;
				} else if (buffer_u >= 1 && instance_exists(node_id.child[1])) {
					input_activated_u++;
					direction = 90;
					snd_play(snd_wing);
					_moved = true;
					node_id = node_id.child[1];
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 90;
				} else if (buffer_d >= 1 && instance_exists(node_id.child[3])) {
					input_activated_d++;
					direction = 270;
					snd_play(snd_wing);
					_moved = true;
					node_id = node_id.child[3];
					var _dust = instance_create_depth(x + x_ongrid, y + y_ongrid, 0, obj_pinkdust);
					_dust.image_angle = 270;
				}

				if (_moved)
					heart_travel = point_distance(_old_node.dest_x, _old_node.dest_y, node_id.dest_x, node_id.dest_y);
			}

			var _move_dir = point_direction(x + x_ongrid, y + y_ongrid, node_id.x, node_id.y);

			if (heart_travel > 0) {
				var _move_amount = min(_laneswap_speed, max(1, point_distance(x + x_ongrid, y + y_ongrid, node_id.x, node_id.y)));

				with (obj_heart) {
					var _trail = instance_create_depth(x, y, 0, obj_pinktrail);
					_trail.direction = _move_dir;
					_trail.speed = 1;
				}

				heart_travel -= _move_amount;

				if (heart_travel <= 0) {
					heart_travel = 0;

					if (direction < 45 || direction >= 315)
						heartshake_x = 5;

					if (direction >= 45 && direction < 135)
						heartshake_y = -5;

					if (direction >= 135 && direction < 225)
						heartshake_x = -5;

					if (direction >= 225 && direction < 315)
						heartshake_y = 5;

					with (node_id) {
						if (checkpoint == 1) {
							with (obj_pinknode) {
								if (checkpoint > 1)
									checkpoint = 1;
							}

							checkpoint = 2;
						}
					}
				}
			}

			x_ongrid = node_id.x - lengthdir_x(heart_travel, _move_dir) - x;
			y_ongrid = node_id.y - lengthdir_y(heart_travel, _move_dir) - y;
		}

		break;
}

x_shake = -scr_approach(x_shake, 0, 0.5);

with (obj_growtangle) {
	other.x = x;
	other.y = y;
}

with (obj_heart) {
	x = (other.x + other.x_ongrid) - (9 * image_xscale);
	y = (other.y + other.y_ongrid) - (9 * image_yscale);
}

var _input_activated = false;

if (input_activated_l) {
	buffer_l = 0;
	_input_activated = true;
}

if (input_activated_r) {
	buffer_r = 0;
	_input_activated = true;
}

if (input_activated_u) {
	buffer_u = 0;
	_input_activated = true;
}

if (input_activated_d) {
	buffer_d = 0;
	_input_activated = true;
}

if (_input_activated) {
	press_l = 1;
	press_r = 1;
	press_u = 1;
	press_d = 1;
}

made = 1;
life_time++;

if (life_time >= 30) {
	if (!instance_exists(obj_heart)) {
		with (obj_growtangle)
			visible = true;

		with (obj_heart)
			visible = true;

		instance_destroy();
	}
}
