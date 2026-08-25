if (visible_is_active && !visible)
	exit;

event_inherited();

if (paused)
	exit;

if (shakeamt > 0) {
	shaketimer--;

	if (shaketimer <= 0) {
		if (shaketype == 0) {
			shakex = random_range(-shakeamt, shakeamt);
			shakey = random_range(-shakeamt, shakeamt);
		}

		if (shaketype == 1)
			shakex = random(shakeamt);

		if (shaketype == 2)
			shakex = random_range(-shakeamt, shakeamt);

		if (shaketype == 3)
			shakex = -random(shakeamt);

		if (shaketype == 4)
			shakey = random_range(-shakeamt, shakeamt);

		if (shaketype == 5)
			shakey = -random(shakeamt);

		if (shaketype == 6)
			shakey = random(shakeamt);

		shaketimer = shaketime;
	}
} else {
	shakex = 0;
	shakey = 0;
}

if (forced_anim)
	exit;

if (grounded != groundedprev && grounded && !land_anim) {
	land_anim = true;
	set_sprite(spr_land);
	image_index = 0;
	image_speed = 0.25;
}

if (key_left) {
	if (grounded && !turn_anim && hspeed > 0.1) {
		turn_anim = true;
		set_sprite(spr_turn);
		image_speed = 0.5;
	}

	image_xscale = -2;
}

if (key_right) {
	image_xscale = 2;

	if (grounded && !turn_anim && hspeed < -0.1) {
		turn_anim = true;
		set_sprite(spr_turn);
		image_speed = 0.5;
	}
}

if (grounded) {
	if (((!key_left && !key_right) || (key_left && key_right)) && !runstop_anim && !land_anim && sprite_draw == spr_run) {
		turn_anim = false;
		runstop_anim = true;
		set_sprite(spr_halt);
		image_index = 0;
		image_speed = 0.3;
	}
}

if (key_left || key_right || sprite_draw != spr_halt)
	runstop_anim = false;

if (!grounded) {
	land_anim = false;
	turn_anim = false;
	runstop_anim = false;
}

if (sprite_draw != spr_land || key_left || key_right)
	land_anim = false;

if (!land_anim && !turn_anim && !runstop_anim) {
	if (!turn_anim)
		image_speed = 0.25;

	if (grounded) {
		if (key_left || key_right)
			set_sprite(spr_run);

		if (key_left && hspeed > 0.1 && !turn_anim) {
			turn_anim = true;
			set_sprite(spr_turn);
		}

		if (key_right && hspeed < -0.1 && !turn_anim) {
			turn_anim = true;
			set_sprite(spr_turn);
		}

		if (hspeed < 0.25 && hspeed > -0.25) {
			if (!turn_anim) {
				image_speed = 0.25;
				set_sprite(spr_idle);
			}
		} else {
			if (!turn_anim)
				image_speed = 0.25 + (0.2 * (abs(hspeed) / abs(hspeed_max)));

			if (key_left && key_right) {
				turn_anim = false;
				image_speed = 0.25;
				set_sprite(spr_idle);
			}
		}
	} else {
		image_speed = 0.25;

		if (vspeed < 1)
			set_sprite(spr_jump);
		else
			set_sprite(spr_fall);
	}
}

if (jumpsquat > 0)
	set_sprite(spr_land);

if (physics)
	scr_collision_failsafe();
