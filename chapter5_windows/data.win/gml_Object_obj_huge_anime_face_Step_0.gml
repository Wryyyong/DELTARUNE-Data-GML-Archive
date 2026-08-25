event_inherited();
life_time++;

switch (mode) {
	case 0:
		switch (phase) {
			case -1:
				if (player_moved > 0 || life_time >= 50) {
					audio_play_sound(snd_rumble, 1, 1);
					life_time = 0;
					phase++;
				}

				break;

			case 0:
				var _y_goal = (scr_get_box(5) - 132) + 10;
				var _risespeed = 1.25;
				var _camerashift_x = 0;
				var _camerashift_y = 0;
				var _hastening = 1;

				if (player_moved > 0) {
					if (y > (_y_goal + 96))
						_hastening = 8;
					else if (y > (_y_goal + 80))
						_hastening = 7;
					else if (y > (_y_goal + 64))
						_hastening = 6;
					else if (y > (_y_goal + 48))
						_hastening = 5;
					else if (y > (_y_goal + 32))
						_hastening = 4;
					else if (y > (_y_goal + 16))
						_hastening = 3;
					else
						_hastening = 2;
				}

				var i = 0;

				repeat (_hastening) {
					if (i >= 1)
						life_time++;

					if (life_time < 20)
						_risespeed = 0.5;
					else if (life_time < 30)
						_risespeed = 2;
					else if (life_time < 72)
						_risespeed = 4;
					else if (life_time < 77)
						_risespeed = 2;
					else
						_risespeed = 1;

					y -= _risespeed;
					_camerashift_x = 0.1 * _risespeed;
					_camerashift_y = 0.08 * _risespeed;
					i++;
				}

				var _dust = instance_create_depth(x - random(156) - 16, camera_get_view_y(view_camera[0]) + 316 + (irandom(2) * 2), -24, obj_slidedust);
				_dust.sprite_index = spr_dust1;
				_dust.vspeed = choose(0, 0, 0, -0.625);
				x += _camerashift_x;

				with (obj_purplecontrols) {
					x += _camerashift_x;
					y += _camerashift_y;
					tire_y += _camerashift_y;
				}

				with (obj_purplebg) {
					bg_x += (_camerashift_x / 4);
					bg_y += (_camerashift_y / 4);
				}

				with (obj_growtangle) {
					x += _camerashift_x;
					y += _camerashift_y;
				}

				with (obj_heart) {
					x += _camerashift_x;
					y += _camerashift_y;
				}

				with (obj_pink_battlemovement) {
					x += _camerashift_x;
					y += _camerashift_y;
					dest_x += _camerashift_x;
				}

				if (y <= _y_goal) {
					snd_stop(snd_rumble);
					y = _y_goal;

					with (obj_purplecontrols) {
						x = floor(0.5 + x);
						y = floor(0.5 + y);
						tire_y = floor(0.5 + tire_y);
						can_move = true;
					}

					with (obj_growtangle) {
						x = floor(0.5 + x);
						y = floor(0.5 + y);
					}

					with (obj_heart) {
						x = floor(0.5 + x);
						y = floor(0.5 + y);
					}

					with (obj_pink_battlemovement) {
						x = floor(0.5 + x);
						y = floor(0.5 + y);
					}

					friction = 0;
					life_time = 0;
					phase++;
				}

				break;

			case 1:
				if (player_moved > 0 || life_time >= 30) {
					friction = 0;
					sprite_index = spr_pinkghost_angry;
					image_index = 0;
					life_time = 0;
					phase = 0;
					mode = 1;
				}

				break;
		}

		break;

	case 1:
		pattern_time++;
		var _camerashift_x = 0;
		var _cameragoal_x = camera_get_view_x(view_camera[0]) + 320;

		if (instance_exists(obj_growtangle))
			_cameragoal_x = (bbox_right * 0.25) + ((scr_get_box(4) + 16) * 0.75);

		_camerashift_x = clamp((camera_get_view_x(view_camera[0]) + 320) - _cameragoal_x, -4, 4);

		with (obj_bulletparent)
			x += _camerashift_x;

		with (obj_dokiheart) {
			x += _camerashift_x;
			xdraw += _camerashift_x;
		}

		with (obj_purplecontrols)
			x += _camerashift_x;

		with (obj_purplebg)
			bg_x += (_camerashift_x / 4);

		with (obj_growtangle)
			x += _camerashift_x;

		with (obj_heart)
			x += _camerashift_x;

		with (obj_pink_battlemovement) {
			x += _camerashift_x;
			dest_x += _camerashift_x;
		}

		x = clamp(x + 1.5, camera_get_view_x(view_camera[0]) - 160, camera_get_view_x(view_camera[0]) + 640);
		var _aggroboost = 0;
		var _aggrothreshold = 25;
		var _keep_bump_momentum = false;
		var _speedmulti;

		if (bumps <= 0) {
			_speedmulti = 32;
		} else if (bumps < 2) {
			_speedmulti = 1.5;
			_keep_bump_momentum = true;
		} else if (bumps < 3) {
			_speedmulti = 4;
			_keep_bump_momentum = true;
		} else if (bumps < 4) {
			_speedmulti = 9;
			_keep_bump_momentum = true;
		} else {
			_speedmulti = 11;
		}

		if (bumps >= 5) {
			_keep_bump_momentum = false;

			if (bumps < 6) {
				_aggroboost = 0.12;
			} else if (bumps < 7) {
				_aggroboost = 0.12;
			} else {
				_aggroboost = 0.667;
				_aggrothreshold = 29;
				_speedmulti = -0.06;
				super = 1;
			}
		}

		if (_speedmulti <= 0)
			hspeed += _speedmulti;
		else if (hspeed < 2.5)
			hspeed += (0.02 * _speedmulti);
		else if (hspeed < 4)
			hspeed += (0.01 * _speedmulti);
		else
			hspeed += (0.002 * _speedmulti);

		if (_aggroboost > 0) {
			if (bump_timer >= (_aggrothreshold - 10) && bumps >= 7) {
				var _x_edge = bbox_right;
				var _y_edge = bbox_bottom;
				sprite_index = spr_pinkghost_yell_full;
				x += (_x_edge - bbox_right);
				y += (_y_edge - bbox_bottom);
			}

			if (bump_timer >= _aggrothreshold)
				hspeed += _aggroboost;
		}

		var _jc_old = jump_cycle;
		jump_cycle += (10 * speed);

		if ((_jc_old < 180 && jump_cycle >= 180) || (_jc_old < 360 && jump_cycle >= 360))
			snd_play(snd_impact_bc, 0.5, 0.5);

		if (jump_cycle >= 360)
			jump_cycle -= 360;

		bump_timer++;
		var _we_bumped = false;

		if (place_meeting(x - 32, y, obj_growtangle)) {
			with (obj_purplecontrols) {
				if (iframes <= 0) {
					_we_bumped = true;
					event_user(0);
				}
			}
		}

		if (_we_bumped) {
			bumps++;
			bump_timer = 0;
			show_debug_message("bumps: " + string(bumps));
			snd_play(snd_pink_trip);
			snd_play(snd_impact);
			scr_shakescreen();

			if (!_keep_bump_momentum)
				speed = speed / 2;

			speed = max(1, speed - 1);

			with (obj_pinklanebullet) {
				if (friction > 0 || speed <= 1) {
					friction = 0;
					gravity_direction = direction;
					speed = 3;
					gravity = 2;
				}
			}

			if (bumps < 7) {
				var _x_edge = bbox_right;
				image_xscale = -image_xscale;
				x += (_x_edge - bbox_right);
			} else if (bumps == 7) {
				var _x_edge = bbox_right;
				var _y_edge = bbox_bottom;
				image_xscale = -abs(image_xscale);
				sprite_index = spr_pinkghost_shock_full;
				x += (_x_edge - bbox_right);
				y += (_y_edge - bbox_bottom);
			}

			if (super >= 1) {
				with (obj_shake) {
					shakex = 8;
					shakey = 8;
				}
			}

			attacked = 0;
			pattern_time = 0;
		}

		break;
}
