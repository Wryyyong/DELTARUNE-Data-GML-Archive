if (adjustTie) {
	adjustTie++;

	if ((adjustTie % 5) == 0) {
		if (sprite_index == spr_tenna_tie_adjust_a)
			sprite_index = spr_tenna_tie_adjust_b;
		else
			sprite_index = spr_tenna_tie_adjust_a;
	}
}

if (auto_facing == 1) {
	v_vspeed = 0;
	v_hspeed = 0;

	if (fake_speed != 0) {
		v_vspeed = lengthdir_y(fake_speed, fake_direction);
		v_hspeed = lengthdir_x(fake_speed, fake_direction);
	}

	if (hspeed != 0)
		v_hspeed = hspeed;

	if (vspeed != 0)
		v_vspeed = vspeed;
}

if (debug_killtimer > 0) {
	debug_killtimer--;

	if (debug_killtimer <= 0)
		instance_destroy();
}

if (auto_depth == 1) {
	scr_depth_alt();
	depth += depthbonus;
}

sinerx = 0;
sinery = 0;

if (siner_add0 != 0) {
	siner0 += siner_add0;

	if (siner_type0 == "sin")
		sinmove = sin(siner0) * siner_amplitude0;
	else
		sinmove = cos(siner0) * siner_amplitude0;

	if (siner_visual0 == 1) {
		sinerx += lengthdir_x(sinmove, siner_direction0);
		sinery += lengthdir_y(sinmove, siner_direction0);
	} else {
		x += lengthdir_x(sinmove, siner_direction0);
		y += lengthdir_y(sinmove, siner_direction0);
	}
}

if (siner_add1 != 0) {
	siner1 += siner_add1;

	if (siner_type1 == "sin")
		sinmove = sin(siner1) * siner_amplitude1;
	else
		sinmove = cos(siner1) * siner_amplitude1;

	if (siner_visual1 == 1) {
		sinerx += lengthdir_x(sinmove, siner_direction1);
		sinery += lengthdir_y(sinmove, siner_direction1);
	} else {
		x += lengthdir_x(sinmove, siner_direction1);
		y += lengthdir_y(sinmove, siner_direction1);
	}
}

if (shakeamt > 0) {
	shaketimer--;

	if (shaketimer <= 0) {
		shakex = random_range(-shakeamt, shakeamt);
		shakey = random_range(-shakeamt, shakeamt);
		shaketimer = shaketime;
	}
} else {
	shakex = 0;
	shakey = 0;
}

step_func();
