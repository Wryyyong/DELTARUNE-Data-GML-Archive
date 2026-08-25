enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

wallcheck = 0;
press_l = 0;
press_r = 0;
press_d = 0;
press_u = 0;
bkx = 0;
bky = 0;
bkxy = 0;
jelly = 2;

if (left_h() && color != 2)
	press_l = 1;

if (right_h() && color != 2)
	press_r = 1;

if (up_h())
	press_u = 1;

if (down_h())
	press_d = 1;

px = 0;
py = 0;

if (color == 2) {
	if (dash_act == 0) {
		var _box = -4;

		with (collision_point(x + 5, y + 5, obj_flowerybox_parent, false, true)) {
			_box = id;
			other.boxh = h_spd;
			other.boxv = v_spd;
		}

		if (dash_stop <= 0) {
			if (i_ex(_box) && box_factor == 0)
				dash_h /= 2;

			if (dash_grav) {
				if (dash_delay > 0 && dash_h < 1)
					dash_delay -= (max(box_factor, 0.1) * max(1, log10(max(10, ticker))));
			} else if (dash_delay > 0 && dash_h < 1) {
				dash_delay = scr_approach(dash_delay, -1, 1);
			}

			if (dash_h != 0) {
				ticker++;

				if (ticker > 4) {
					if (dash_grav)
						dash_h = scr_approach(dash_h, 0, 4);
					else
						dash_h = scr_approach(dash_h, 0, 4);
				}

				if (queue_halve && ticker > 6) {
					halved = true;
					queue_halve = false;
					dash_h /= 2;
				}
			}

			if (button1_p()) {
				dash_charge = 0;

				if (charge_sound == 0) {
					charge_sound = snd_loop(snd_dash_charge);
					snd_volume(charge_sound, 0, 0);
					snd_volume(charge_sound, 0.25, 20);
				}
			}

			if (i_ex(_box))
				dash_buffer = 2;
			else
				dash_buffer -= 1;
		}

		if (button1_h() && dash_delay <= 0 && ((i_ex(_box) || box_factor > 0 || dash_buffer > 0) || !dash_grav)) {
			if (dash_charge < (dash_max * 0.5) && (i_ex(_box) || box_factor > 0 || !dash_grav))
				dash_charge += ((dash_max - dash_charge) * 0.33);
			else
				dash_charge = scr_approach(dash_charge, dash_max, 0.25);
		}

		if (!i_ex(_box) && dash_buffer < 0 && dash_grav)
			dash_charge = 0;

		if (dash_charge == 0 && !button1_h()) {
			if (charge_sound != 0) {
				snd_stop(charge_sound);
				charge_sound = 0;
			}
		} else if (charge_sound != 0) {
			snd_pitch(charge_sound, dash_charge / dash_max);
		}

		if (button1_r() && dash_charge >= 1 && ((i_ex(_box) || box_factor > 0 || dash_buffer > 0) || !dash_grav)) {
			if (dash_charge > (dash_max * 0.7))
				var _s = snd_play(snd_heavyswing);
			else
				var _s = snd_play(snd_smallswing);

			dash_h = max(dash_max * 0.1, dash_charge);

			if (dash_charge < 6) {
				dash_h = 4;
				dash_delay = 8;
			} else {
				instance_create_depth(x, y, depth + 1, obj_dashpath);
			}

			if (collision_line(x, y + 16, x + (dash_h + 4), y + 16, obj_growtangle, 1, 0)) {
				dash_h = 0;
			} else {
				my_inv = 1;
				grav_h = 0;
				grav_factor = 0;
				dash_delay = round((30 - dash_charge) / 2);
				slammed = false;
				ticker = 0;
				dash_charge2 = dash_charge;
				dash_charge = 0;
				tick_thresh = 0;
				halved = false;
				queue_halve = false;
				xs2 = 4;
				ys2 = 0.05;

				for (i = 0; i < 10; i++) {
					tailx[i] = 0;
					taila[i] = i + 1;
				}
			}
		}

		if (my_inv && dash_h <= 0) {
			global.inv = -1;
			my_inv = 0;
		}

		if (dash_h == 0)
			wspeed = 6 - ((dash_charge / dash_max) * 5);
		else
			wspeed = 3;

		box_factor = scr_approach(box_factor, i_ex(_box), 0.125);

		if (ticker >= (9 - (3 * (queue_halve || halved))))
			grav_factor = scr_approach(grav_factor, i_ex(_box), 1/15);

		if (dash_grav) {
			if (box_factor != 0)
				grav_h /= 2;
			else
				grav_h = scr_approach(grav_h, -20, (0.125 * wspeed) - ((grav_h / 21) * grav_factor));
		}
	}

	dash_t += 1;

	if (dash_act == 0 && x < dash_fail_x && dash_canfail && dash_grav) {
		canmove = false;
		dash_charge = 0;
		dash_t = 0;
		dash_act = 1;
		global.inv = 60;
		image_alpha = 0.5;

		with (obj_flower_wall)
			active = false;
	}

	if (dash_act == 1) {
		var wait_time = 15;

		if (dash_t == wait_time || (dash_t > wait_time && !i_ex(return_ob)))
			return_ob = instance_nearest(camerax() + (camerawidth() * 0.8), cameray() + 150, obj_flowerybox_parent);

		if (dash_t < 15)
			x = scr_approach(x, 0, 4);

		if (dash_t > wait_time) {
			grav_h = 0;
			x += ((dash_reset_x - x) * 0.125);
			y += ((return_ob.y - y) * 0.125);
			image_alpha = 1;
		}

		if (dash_t > wait_time && point_distance(x, y, dash_reset_x, return_ob.y) < 30) {
			if (place_meeting(x, y, obj_flowerybox_parent)) {
				canmove = true;
				dash_act = 0;

				with (obj_flower_wall)
					active = true;
			}
		}
	}
}

if (canmove) {
	if (press_r == 1)
		px = wspeed;

	if (press_l == 1)
		px = -wspeed;

	if (press_d == 1)
		py = wspeed;

	if (press_u == 1)
		py = -wspeed;

	if (button2_h() && global.flag[22] == 0) {
		if (disableslow == 0) {
			px = ceil(px * 0.5);
			py = ceil(py * 0.5);
		}
	} else {
		disableslow = 0;
	}
}

remove_slow_z_buffer += 0.5;
xmeet = 0;
ymeet = 0;
xymeet = 0;

if (box_factor != 0)
	py += (boxv * box_factor);
else if (box_factor != 1)
	px = scr_approach(px, -1 + sign(px), abs(grav_h) * (0.5 - (0.5 * box_factor)));

var _px = px + dash_h + (grav_h / (3 / wspeed));
var _py = py;

if (dash_stop > 0)
	_px = px;

if (place_meeting(x + _px, y + _py, obj_battlesolid))
	xymeet = 1;

if (place_meeting(x + _px, y, obj_battlesolid)) {
	if (place_meeting(x + _px, y, obj_battlesolid)) {
		for (g = wspeed; g > 0; g -= 1) {
			mvd = 0;

			if (press_d == 0 && !place_meeting(x + _px, y - g, obj_battlesolid)) {
				y -= g;
				_py = 0;
				break;
				mvd = 1;
			}

			if (press_u == 0 && mvd == 0 && !place_meeting(x + _px, y + g, obj_battlesolid)) {
				y += g;
				_py = 0;
				break;
			}
		}
	}

	xmeet = 1;
	bkx = 0;

	if (_px > 0) {
		for (i = _px; i >= 0; i -= 1) {
			if (!place_meeting(x + i, y, obj_battlesolid)) {
				_px = i;
				bkx = 1;
				break;
			}
		}
	}

	if (_px < 0) {
		for (i = _px; i <= 0; i += 1) {
			if (!place_meeting(x + i, y, obj_battlesolid)) {
				_px = i;
				bkx = 1;
				break;
			}
		}
	}

	if (bkx == 0)
		_px = 0;
}

if (place_meeting(x, y + _py, obj_battlesolid)) {
	ymeet = 1;
	bky = 0;

	if (place_meeting(x, y + _py, obj_battlesolid)) {
		for (g = wspeed; g > 0; g -= 1) {
			mvd = 0;

			if (press_r == 0 && !place_meeting(x - g, y + _py, obj_battlesolid)) {
				x -= g;
				_px = 0;
				break;
				mvd = 1;
			}

			if (mvd == 0 && press_l == 0 && !place_meeting(x + g, y + _py, obj_battlesolid)) {
				x += g;
				_px = 0;
				break;
			}
		}
	}

	if (_py > 0) {
		for (i = _py; i >= 0; i -= 1) {
			if (!place_meeting(x, y + i, obj_battlesolid)) {
				_py = i;
				bky = 1;
				break;
			}
		}
	}

	if (_py < 0) {
		for (i = _py; i <= 0; i += 1) {
			if (!place_meeting(x, y + i, obj_battlesolid)) {
				_py = i;
				bky = 1;
				break;
			}
		}
	}

	if (bky == 0)
		_py = 0;
}

if (place_meeting(x + _px, y + _py, obj_battlesolid)) {
	xymeet = 1;
	bkxy = 0;
	i = _px;
	j = _py;

	while (j != 0 || i != 0) {
		if (!place_meeting(x + i, y + j, obj_battlesolid)) {
			_px = i;
			_py = j;
			bkxy = 1;
			break;
		}

		if (abs(j) >= 1) {
			if (j > 0)
				j -= 1;

			if (j < 0)
				j += 1;
		} else {
			j = 0;
		}

		if (abs(i) >= 1) {
			if (i > 0)
				i -= 1;

			if (i < 0)
				i += 1;
		} else {
			i = 0;
		}
	}

	if (bkxy == 0) {
		_px = 0;
		_py = 0;
	}
}

if (color != 2 && !instance_exists(obj_purplecontrols)) {
	if ((x + _px) >= ((__view_get(e__VW.XView, 0) + 640) - sprite_width))
		_px = (__view_get(e__VW.XView, 0) + 640) - sprite_width - x;

	if ((x + _px) <= 0)
		_px = -x;

	if ((y + _py) <= 0)
		_py = -y;

	if ((y + _py) >= (((__view_get(e__VW.YView, 0) + 320) - sprite_height) + boundaryup))
		_py = ((__view_get(e__VW.YView, 0) + 320) - sprite_height - y) + boundaryup;
}

with (obj_purple_aim_attack) {
	ds_list_add(battle_data, {
		_x: clamp(other.x + (_px * 15), scr_get_box(2) + 10, scr_get_box(0) - 10),
		_y: clamp(other.y + (_py * 15), scr_get_box(1) + 10, scr_get_box(3) - 10)
	});
}

x += _px;
y += _py;

if (dmgnoise == 1) {
	dmgnoise = 0;
	snd_stop(snd_hurt1);
	snd_play(snd_hurt1);
}

global.inv -= 1;

if (global.inv > 0) {
	image_speed = 0.25;
} else {
	image_speed = 0;
	image_index = 0;
}

global.heartx = (x + 2) - __view_get(e__VW.XView, 0);
global.hearty = (y + 2) - __view_get(e__VW.YView, 0);

if (color == 1) {
	wspeed = 5;

	if (chargeshot_delay > 0)
		chargeshot_delay--;

	if (button1_p() || (z_hold >= 10 && z_hold <= 39 && button1_r())) {
		if (instance_number(obj_yheart_shot) < 3 && chargeshot_delay == 0) {
			instance_create(x + 10, y + 10, obj_yheart_shot);
			snd_play(snd_heartshot_dr_b);
		}
	}

	if (z_hold == 20) {
		chargeshot_sound = snd_loop(snd_chargeshot_charge);
		snd_pitch(chargeshot_sound, 0.1);
		snd_volume(chargeshot_sound, 0, 0);
		snd_volume(chargeshot_sound, 0.3, 20);
	}

	if (z_hold >= 20 && z_hold < 40)
		snd_pitch(chargeshot_sound, 0.1 + ((z_hold - 20) / 20));

	if (z_hold >= 40)
		image_index = 2;

	if (z_charge < 15)
		chargeshotcount = 0;

	if (z_hold >= 40 && button1_r()) {
		snd_stop(chargeshot_sound);
		snd_play(snd_chargeshot_fire);
		bigshot = instance_create(x + 10, y + 10, obj_yheart_shot);
		bigshot.big = 1;
		bigshot.sprite_index = spr_yheart_bigshot;
		bigshot.hspeed = 4 * f;
		bigshot.friction = -0.2 * f;
		bigshot.image_alpha = 0.5;
		bigshot.image_xscale = 0.1;
		bigshot.image_yscale = 2;
		z_hold = 0;
		chargeshot_delay = 5;
		image_index = 0;
		chargeshotcount++;
	}

	if (button1_h()) {
		z_hold_f += 1;
	} else {
		z_hold_f = 0;
		snd_stop(chargeshot_sound);
	}

	z_hold = z_hold_f * 2;
}
