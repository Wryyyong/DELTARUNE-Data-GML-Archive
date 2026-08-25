if (instance_number(obj_heart) == 1) {
	wait -= 1;
	image_xscale = _xs;
	image_yscale = _ys;

	with (c_top) {
		image_xscale = other._xs;
		x = other.x;
		y = (other.y - other._ys) + 2;
	}

	with (c_bot) {
		image_xscale = other._xs;
		x = other.x;
		y = (other.y + other._ys) - 2;
	}

	fade = scr_approach(fade, 0, 0.1);

	if (wait < -100)
		max_spd = scr_approach(max_spd, 0, 0.005);

	if (wait < 0) {
		h_spd = scr_approach(h_spd, -max_spd, 1);
		_h = 0;

		if (flowers < 2) {
			with (obj_heart) {
				if (dash_fail_x < x) {
					dash_fail_x += other.max_spd;
					dash_reset_x += other.max_spd;
				}
			}
		}

		_xs = scr_approach(_xs, 2400, 100);
		x = scr_approach(x, xstart + 1200, 50);
		alpha = scr_approach(alpha, 0.5, 0.1);

		with (obj_flower_wall) {
			if (wait <= 0) {
				if (x < obj_heart.x)
					x += abs(other.h_spd);
			}
		}

		if (!flowers && x == (xstart + 1200)) {
			random_set_seed(1);

			for (i = 0; i < 15; i++) {
				var o = instance_create(64 + irandom_range(-5, 5), (i * 12.5) + irandom_range(-5, 5), obj_flower_wall);
				o.timer = i * 5;
				o = instance_create(64 + irandom_range(-5, 5), (320 - (i * 12.5)) + irandom_range(-5, 5), obj_flower_wall);
				o.timer = i * 5;
			}

			randomize();

			with (obj_heart)
				dash_fail_x = 64;

			flowers = true;
		}
	}

	if (obj_heart.dash_h > 0) {
		if (collision_rectangle(x - _xs, y - _ys, (x - _xs) + 4, y + _ys, obj_heart, 0, 0)) {
			ripple_left = 5;
			ripple_spd = 100;
		}

		if (collision_rectangle(x + _xs, y - _ys, (x + _xs) - 4, y + _ys, obj_heart, 0, 0)) {
			ripple_right = 5;
			ripple_spd = 100;
		}
	}

	ripple_left = scr_approach(ripple_left, 0, 0.2);
	ripple_right = scr_approach(ripple_right, 0, 0.2);

	if (wait < 0) {
		while (abs(_h) >= 1) {
			if (place_meeting(x + sign(h_spd), y, obj_heart) && obj_heart.dash_act == 0)
				obj_heart.x += sign(h_spd);

			_h -= sign(_h);
		}

		while (abs(_v) >= 1) {
			if (place_meeting(x, y + sign(v_spd), obj_heart) && obj_heart.dash_act == 0)
				obj_heart.y += sign(v_spd);

			_v -= sign(_v);
		}
	}
} else {
	alpha2 -= 0.2;

	if (alpha2 <= 0) {
		with (obj_growtangle)
			y = ystart;

		instance_destroy();
	}
}
