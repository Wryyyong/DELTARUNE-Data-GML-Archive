var _bounced = false;
var _bounced_forcedir = -1;
var _lane_distance = 40;

if (made == 0) {
	if (mode == 0) {
		if (global.flag[1914] == 1) {
			fuse_time += 4;
			warn_time += 4;
		}
	}

	made = 1;
}

if (air_time <= 0) {
	frames_since_airtime++;

	if (mode == 1) {
		with (obj_pink_battlemovement) {
			other.x = x - 4;
			other.y = y - 4 - (132 * ((1 + other.scale_multiplier) / 2));
		}
	}
} else {
	frames_since_airtime = 0;
	air_time = max(0, air_time - (4.48 / air_height));

	if (air_time <= 0) {
		switch (mode) {
			default:
				mask_index = -1;
				x = dest_x;
				y = dest_y;

				if (_bounced) {
					snd_play(snd_bump, 0.8, 1.02);
					scr_shakescreen();
				} else {
					snd_play(snd_bump);
					scr_shakescreen();
				}

				with (obj_dokiheart) {
					if (x > (other.x - 48) && x < (other.x + 48) && y > (other.y - 48) && y < (other.y + 48) && point_distance(other.x, other.y, x, y) > 10) {
						var _slipdir = point_direction(other.x, other.y, x, y);
						_slipdir = floor(0.5 + (_slipdir / 45)) * 45;

						if (instance_exists(obj_growtangle)) {
							if (_slipdir == 45) {
								if ((x + _lane_distance) > scr_get_box(0))
									_slipdir = 90;

								if ((y - _lane_distance) < scr_get_box(1))
									_slipdir = 0;
							}

							if (_slipdir == 135) {
								if ((x - _lane_distance) < scr_get_box(2))
									_slipdir = 90;

								if ((y - _lane_distance) < scr_get_box(1))
									_slipdir = 180;
							}

							if (_slipdir == 225) {
								if ((x - _lane_distance) < scr_get_box(2))
									_slipdir = 270;

								if ((y + _lane_distance) > scr_get_box(3))
									_slipdir = 180;
							}

							if (_slipdir == 315) {
								if ((x + _lane_distance) > scr_get_box(0))
									_slipdir = 270;

								if ((y + _lane_distance) > scr_get_box(3))
									_slipdir = 0;
							}
						}

						if (_slipdir == 0 || _slipdir == 90 || _slipdir == 180 || _slipdir == 270) {
							direction = _slipdir;
							speed = 4.1;
							friction = 0.2;
						} else {
							direction = _slipdir;
							speed = 6;
							friction = 0.3;
						}

						if ((x + lengthdir_x(speed * 10, direction)) < scr_get_box(2) || (x + lengthdir_x(speed * 10, direction)) > scr_get_box(0) || (y + lengthdir_y(speed * 10, direction)) < scr_get_box(1) || (y + lengthdir_y(speed * 10, direction)) > scr_get_box(3))
							speed = 0;
					}
				}

				break;
		}
	}
}

if (mode != 1) {
	if (frames_since_airtime == 10) {
		snd_play(snd_bump, 0.8, 0.98);
		scr_shakescreen(2);
	}
}

fuse_frame++;

if (fuse_frame >= 4)
	fuse_frame -= 4;

if (flashbang > 0) {
	flashbang = max(0, flashbang - 0.125);
} else if (scale_multiplier > 1) {
	flashbang -= 0.25;

	if (flashbang <= -1)
		flashbang = 0;
}

if (bling > 0) {
	bling_frame++;

	if ((bling >= 6 && bling_frame >= 1) || bling_frame >= 6) {
		bling_frame = 0;
		bling_dir += (0.25 + random(0.75));

		if (bling_dir >= 1)
			bling_dir -= 1;

		bling_dist += 4;
		instance_create_depth(x + lengthdir_x(bling_dist, 150 + (240 * bling_dir)), y + lengthdir_y(bling_dist, 150 + (240 * bling_dir)), depth - 1, obj_fx_pinkchargestar);
		bling--;
	}
}

image_xscale = (2 + (0.5 / max(1, fuse_time * (1/3)))) * scale_multiplier;
image_yscale = image_xscale;
fuse_time--;

if (air_time <= 0) {
	if (frames_since_airtime >= 15 && place_meeting(x, y, obj_pinkbombexplosion)) {
		if (inside_the_grid)
			fuse_time = min(fuse_time, 3);
	}
} else {
	fuse_time = max(fuse_time, 1);
}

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
	var _scaling = 8 * scale_multiplier;
	snd_play(snd_explosion_mmx, 0.975, 1);
	snd_play(snd_explosion_mmx, 0.9, 1/3);
	scr_shakescreen(13);
	var _boom = instance_create_depth(x, y, -10, obj_pinkbombexplosion);
	_boom.image_xscale = _boom.image_xscale * _scaling;
	_boom.image_yscale = _boom.image_yscale * _scaling;
	_boom.friendlyfire = other.friendlyfire;
	var _dir = 0;

	repeat (4) {
		var _xx = x;
		var _yy = y;

		do {
			_xx += lengthdir_x(48, _dir);
			_yy += lengthdir_y(48, _dir);

			with (obj_dokiheart) {
				if (x > (_xx - 48) && x < (_xx + 48) && y > (_yy - 48) && y < (_yy + 48) && speed == 0 && lifetime >= 24)
					instance_destroy();
			}

			_boom = instance_create_depth(_xx, _yy, -10, obj_pinkbombexplosion);
			_boom.sprite_index = spr_fusebomb_explosion_2;
			_boom.mask_index = spr_fusebomb_explosion_2_oldmask;
			_boom.image_angle = _dir + 270;
			_boom.image_xscale = _boom.image_xscale * _scaling;
			_boom.image_yscale = _boom.image_yscale * _scaling;
			_boom.friendlyfire = friendlyfire;
		} until (_xx < camera_get_view_x(view_camera[0]) || _xx > (camera_get_view_x(view_camera[0]) + 640) || _yy < camera_get_view_y(view_camera[0]) || _yy > (camera_get_view_y(view_camera[0]) + 480));

		_dir += 90;
	}

	with (collision_point(x, y, obj_dokiheart, 1, 1)) {
		if (lifetime >= 30)
			instance_destroy();
	}

	if (instance_exists(obj_growtangle)) {
		if (has_heart) {
			var _randomlist = ds_list_create();
			var _randomcycle = irandom(3);

			repeat (2) {
				switch (_randomcycle) {
					case 0:
						ds_list_add(_randomlist, 2);
						break;

					case 1:
						ds_list_add(_randomlist, 1);
						break;

					case 2:
						ds_list_add(_randomlist, 0);
						break;

					default:
						ds_list_add(_randomlist, 1);
						break;
				}

				_randomcycle++;

				if (_randomcycle > 3)
					_randomcycle = 0;
			}

			_randomcycle = irandom(ds_list_size(_randomlist) - 1);

			if (x <= scr_get_box(2) || x >= scr_get_box(0) || y <= scr_get_box(1) || y >= scr_get_box(3)) {
				_dir = point_direction(scr_get_box(4), scr_get_box(5), x, y);

				if ((_dir > 45 && _dir < 135) || (_dir > 225 && _dir < 315)) {
					if (grid_x < 1 || grid_x > 2) {
						grid_x = clamp(grid_x, 0, 3);
						_randomcycle = irandom(1);
					}
				} else if (grid_y < 1 || grid_y > 2) {
					grid_y = clamp(grid_y, 0, 3);
					_randomcycle = irandom(1);
				}
			}

			_dir = 0;

			repeat (4) {
				var _xx = (scr_get_box(4) - (_lane_distance * 1.5)) + (grid_x * _lane_distance);
				var _yy = (scr_get_box(5) - (_lane_distance * 1.5)) + (grid_y * _lane_distance);
				var i = 0;

				do {
					if (_xx > scr_get_box(2) && _xx < scr_get_box(0) && _yy > scr_get_box(1) && _yy < scr_get_box(3)) {
						_boom = instance_create_depth(_xx, _yy, depth + 1, obj_dokiheart);
						_boom.tension_value = 3;
						_boom.pulse = i;
						_boom.maxlifetime = 150;
						_boom.xdraw = (scr_get_box(4) - (_lane_distance * 1.5)) + (grid_x * _lane_distance);
						_boom.ydraw = (scr_get_box(5) - (_lane_distance * 1.5)) + (grid_y * _lane_distance);

						if (((_dir == 0 || _dir == 180) && grid_y >= 1 && grid_y <= 2) || ((_dir == 90 || _dir == 270) && grid_x >= 1 && grid_x <= 2)) {
							switch (ds_list_find_value(_randomlist, _randomcycle)) {
								case 0:
									_boom.direction = _dir + 90;
									_boom.speed = 1;
									break;

								case 1:
									_boom.speed = 0;
									break;

								default:
									_boom.direction = _dir + 270;
									_boom.speed = 1;
							}

							_boom.speed = _boom.speed * 2.9;
							_boom.friction = 0.1;
							_randomcycle++;

							if (_randomcycle >= ds_list_size(_randomlist))
								_randomcycle -= ds_list_size(_randomlist);
						} else {
							if (_dir == 0 && grid_y == 0)
								_boom.direction = _dir + 270;

							if (_dir == 0 && grid_y == 3)
								_boom.direction = _dir + 90;

							if (_dir == 180 && grid_y == 0)
								_boom.direction = _dir + 90;

							if (_dir == 180 && grid_y == 3)
								_boom.direction = _dir + 270;

							if (_dir == 90 && grid_x == 0)
								_boom.direction = _dir + 270;

							if (_dir == 90 && grid_x == 3)
								_boom.direction = _dir + 90;

							if (_dir == 270 && grid_x == 0)
								_boom.direction = _dir + 90;

							if (_dir == 270 && grid_x == 3)
								_boom.direction = _dir + 270;

							_boom.speed = _randomcycle * 2.9;
							_boom.friction = 0.1;
							_randomcycle = 1 - _randomcycle;
						}

						_xx += lengthdir_x(_lane_distance * 2, _dir);
						_yy += lengthdir_y(_lane_distance * 2, _dir);
					} else {
						_xx += lengthdir_x(_lane_distance, _dir);
						_yy += lengthdir_y(_lane_distance, _dir);
					}

					i++;
				} until ((_dir == 180 && _xx < scr_get_box(2)) || (_dir == 0 && _xx > scr_get_box(0)) || (_dir == 90 && _yy < scr_get_box(1)) || (_dir == 270 && _yy > scr_get_box(3)));

				_dir += 90;
			}

			ds_list_destroy(_randomlist);
		}
	}

	instance_destroy();
}
