if (global.interact == 5)
	exit;

dancetimer += 1;
pickup_cooldown--;

if (held) {
	gravity = 0;
	vspeed = 0;
	hspeed = 0;
	image_angle = 0;
	sprite_index = spr_dw_garden_fox_held;
	image_speed = 0;

	if (global.facing == 1)
		image_xscale = 2;
	else if (global.facing == 3)
		image_xscale = -2;

	if (x != lastx || y != lasty)
		image_speed = lerp(0.15, 0.3, clamp01(abs(point_distance(lastx, lasty, x, y)) / 8));

	lastx = x;
	lasty = y;
	exit;
}

if (init == 0) {
	with (obj_mainchara)
		battle_menu_block = false;

	if (encounterflag > 0 && global.flag[encounterflag] == 1)
		instance_destroy();

	find_next_position(startdirection);
	init = 1;
}

if (idling)
	exit;

last_imageangle = ceil((image_angle - 45) / 90);

if (con == 1)
	image_index += 0.5;
else if (con > 0)
	image_index = 0;

if (con >= 0)
	scr_depth();

if (con == 1) {
	x = lerp(last_x, target_x, timer / (stepsize / startspeed));
	y = lerp(last_y, target_y, timer / (stepsize / startspeed));

	if (timer >= (stepsize / startspeed)) {
		x = target_x;
		y = target_y;
		con = 0.5;
		timer = 0;
		con = 0;
		find_next_position(nowdirection);
	}
}

if (con == 0) {
	var right = 0;
	var down = 270;
	var left = 180;
	var up = 90;
	var success = find_next_position(nowdirection % 4);

	if (!success)
		success = find_next_position(((nowdirection + 4) - 1) % 4);

	if (!success)
		success = find_next_position((nowdirection + 4 + 1) % 4);

	if (!success)
		success = find_next_position((nowdirection + 4 + 2) % 4);

	if (!success) {
		con = 2;
		timer = 0;
	}
}

if (con == 2) {
	if (timer == 20) {
		if (despawn_when_stuck) {
			con = 3;
			timer = 0;
		} else {
			con = 0;
			timer = 0;
		}
	}
}

if (con == 3) {
	if (timer >= 20) {
		bullet.x = -9999;

		if ((timer % 40) == 20) {
			var success = find_next_position(nowdirection % 4);

			if (!success)
				success = find_next_position(((nowdirection + 4) - 1) % 4);

			if (!success)
				success = find_next_position((nowdirection + 4 + 1) % 4);

			if (!success)
				success = find_next_position((nowdirection + 4 + 2) % 4);
		}

		if (timer >= ((20 * despawn_leniency) + 1)) {
			if (despawn_when_stuck == 2) {
				instance_destroy();
			} else {
				try_play_sound(301, 1, 1);
				con = 3.5;
				scr_jump_to_point(xstart, ystart, 12, 25, true);
				scr_delay_var("con", 4, 40);
				nowdirection = startdirection;
				scr_lerpvar("image_angle", image_angle, 90 * nowdirection, 25);
			}
		} else {
			image_angle -= (18 + ((timer - 20) * 0.1));
			soundpitch = 1;
		}
	} else if (global.interact == 0) {
		image_angle -= 18;
		soundpitch = 1;
	}
}

if (con == 4) {
	image_blend = c_white;
	x = xstart;
	y = ystart;
	target_x = xstart;
	target_y = ystart;
	soundpitch = 1;
	con = 0;
	timer = 0;
}

if (con == 11 && global.interact == 0) {
	image_angle -= 18;
	x = target_x;
	y = target_y;

	if (timer >= 0) {
		turnpitch = 1;
		last_x = x;
		last_y = y;
		target_x = x;
		target_y = y;

		if (nowdirection == 0) {
			stepsize = 40;
			target_x += stepsize;
		} else if (nowdirection == 1) {
			stepsize = 40;
			target_y -= stepsize;
		} else if (nowdirection == 2) {
			stepsize = 40;
			target_x -= stepsize;
		} else {
			stepsize = 40;
			target_y += stepsize;
		}

		image_angle = nowdirection * 90;
		con = 1;
		timer = 0;
		try_play_sound(172, 0.3, 0.35 + soundpitch);
		soundpitch *= 1.059;
	} else {
		soundpitch = 1;
	}
}

if (ceil((image_angle - 45) / 90) != last_imageangle) {
	try_play_sound(301, 0.3, 1 + turnpitch);
	turnpitch *= 1.059;
}

if (global.interact == 0 || con > 50)
	timer++;

if (i_ex(obj_dw_garden_shearyguide) && obj_dw_garden_shearyguide.cutscenecon == 0) {
	if (scr_trigcheck_ext("shearyguide_cutaway", self) && con < 99) {
		con = 99;

		with (obj_dw_garden_shearyguide)
			scissor_cut(other);
	}
}

if (con == 100) {
	if (timer >= 0)
		vspeed = -2;

	if (timer == 0) {
		_leaf_spawner = instance_create(x, y, obj_leaf_confetti);

		with (_leaf_spawner) {
			sprite_index = other.sprite_index;
			image_xscale = 8;
		}

		_leaf_spawner.direction = 270;
		_leaf_spawner.spread = 360;
		_leaf_spawner.count = 1;
		_leaf_spawner.visible = false;
		_leaf_spawner.strength = 1;
	}

	with (_leaf_spawner) {
		active = true;
		y = other.y;
		scr_depth();
	}

	if ((timer % 8) == 0)
		scr_shakeobj();

	image_index = timer / 2;

	if (timer >= 100) {
		con = 101;
		vspeed = -8;
		timer = 0;
	}
}

if (con == 101) {
	image_index = timer / 2;

	if (timer >= 40)
		instance_destroy();
}
