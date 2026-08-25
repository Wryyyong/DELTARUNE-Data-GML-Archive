if (orbit) {
	var _have_orbit_target = orbit_target != -4 && i_ex(orbit_target);

	if (do_movement) {
		if (orbit_target_follow && _have_orbit_target) {
			x_center = lerp(x_center, x_target, 0.05);
			y_center = lerp(y_center, y_target, 0.1);
		} else {
			x_center = lerp(x_center, x_target, 0.05);
			y_center = lerp(y_center, y_target, 0.1);
		}
	}

	yspeed += grav;

	if (yspeed != 0) {
		y_target += yspeed;
		y_center = y_target;
	}

	orbit_dist = lerp(orbit_dist, orbit_dist_target, 0.2);
	orbit_angle += orbit_speed;
	orbit_height += (risespeed * risedir * (orbit_speed / 4));

	if (orbit_height <= orbit_maxheight)
		risedir = 1;

	if (orbit_height >= 0)
		risedir = -1;

	x = x_center + (cos(degtorad(orbit_angle)) * orbit_dist);
	y = y_center + (sin(degtorad(orbit_angle)) * orbit_dist * 0.2) + offset_y + orbit_height;
	orbit_z = sin(degtorad(orbit_angle)) * -1;
	image_blend = merge_color(c_white, c_gray, clamp01(orbit_z));

	if (_have_orbit_target)
		orbit_depth = orbit_target.depth;

	depth = orbit_depth + (orbit_z * 100);

	if (orbit_z > 0) {
		image_xscale = 1.75;
		image_yscale = 1.75;
	} else {
		image_xscale = 2;
		image_yscale = 2;
	}

	if (stop_orbit)
		orbit = false;
}

if (sparkling) {
	sparkle_timer--;

	if (sparkle_timer <= 0) {
		sparkle_timer = sparkle_timer_max;

		with (instance_create_depth(x, y, depth + 1, obj_sparkle_fake_particle)) {
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.25;
		}
	}
}

image_alpha = scr_approach(image_alpha, alive, 1/15);

if (!alive && image_alpha <= 0)
	instance_destroy();

if (orbit_eject) {
	var _angle = orbit_angle % 360;

	if (_angle > (orbit_eject_angle - orbit_eject_angle_range) && _angle < (orbit_eject_angle + orbit_eject_angle_range)) {
		orbit = false;
		direction = _angle + 90;
		speed = orbit_speed;
	}
}

if (step_func != -1)
	step_func();
