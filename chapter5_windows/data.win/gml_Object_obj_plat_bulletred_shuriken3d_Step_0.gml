if (global.pause_plat)
	exit;

if (!init) {
	init = true;
	startdepth = depth;
	image_blend = merge_color(fadecolor, c_white, 0.2);
	var Mark = scr_genmarker(shuriken_targetflag);

	if (Mark != -4)
		target_x = Mark.x;
}

timer += 1;

if (con == 0) {
	var phase1 = 35;
	var phase2 = 2;
	var phase3 = ceil(abs(ystart - throwheight - target_y) / 10);
	var total = phase1 + phase2 + phase3;
	var damagetime = phase1 + phase2 + floor(0.8 * phase3);
	timerlerp = clamp01(timer / total);
	var squared_lerp = ease_in_quad(timerlerp, 0, 1, 1);
	var depth_lerp = 0.2 + (0.8 * squared_lerp);
	parallaxer = 1 - squared_lerp;
	image_xscale = depth_lerp * throw_direction;
	image_yscale = depth_lerp;
	depth = lerp(startdepth, target_depth, squared_lerp);
	var rest_spot = lerp(xstart, target_x, timerlerp);

	if (timer < phase1) {
		x = lerp(xstart, target_x, squared_lerp);
		y = lerp(ystart, ystart - throwheight, ease_out_sine(timer / phase1, 0, 1, 1));
		image_blend = merge_color(fadecolor, c_white, depth_lerp * 0.05);
	} else if (timer < (phase1 + phase2)) {
		x = lerp(xstart, target_x, squared_lerp);
		y = ystart - throwheight;
	} else {
		neutralized = false;

		if (timer == damagetime)
			damage = 60;

		image_blend = merge_color(image_blend, c_white, 0.1);
		x = lerp(xstart, target_x, squared_lerp);
		y = lerp(ystart - throwheight, target_y - 60, ease_in_quart((timer - phase1 - phase2) / phase3, 0, 1, 1));
	}

	x = get_real_x();
	y = get_real_y();

	if (!is_culled) {
		with (scr_afterimage_monochrome(255, true)) {
			image_alpha = 0.1;
			image_blend = c_red;
		}
	}

	if ((timer % 8) == 0 && !is_culled) {
		snd_stop(swingsound);
		swingsound = snd_play(motor_upper_quick_bc, depth_lerp * 0.3, 0.4 + (0.3 * timerlerp));
	}

	_dir += (throw_direction * (0.1 + (1.15 * (45 - phase3) * 0.001 * timer)));
	image_angle = _dir + 180;

	if (timer == total) {
		if (!is_culled) {
			snd_stop(swingsound);
			snd_play(motor_upper_quick_bc, 1, 0.9);
			snd_play(snd_bomb, 0.4, 1.6);
		}

		damage = 0;
		neutralized = 9999;
		con = 1;
		timer = 0;
		image_speed = 0;
		var anim = instance_create(target_x, target_y, obj_animation);

		with (anim) {
			sprite_index = spr_plat_impact_shatter;
			image_xscale = -2 * other.throw_direction;
			depth = other.depth + 1;
			image_blend = c_red;
		}

		anim = instance_create(target_x, target_y, obj_animation);

		with (anim) {
			sprite_index = spr_plat_impact_shatter;
			image_xscale = other.throw_direction;
			depth = other.depth + 1;
			image_blend = c_red;
		}
	}
}

if (con == 1) {
	if (timer >= 1) {
		vspeed = -6;
		image_speed = -1;
		_dir += (1.9 * throw_direction);
		image_angle = _dir + 180;
		image_alpha -= 0.1;
		image_xscale -= 0.02;
		image_yscale -= 0.02;

		if (image_alpha <= 0)
			instance_destroy();
	}
}
