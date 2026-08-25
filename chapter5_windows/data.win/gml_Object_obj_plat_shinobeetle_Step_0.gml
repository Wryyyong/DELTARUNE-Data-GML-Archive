event_inherited();

if (!i_ex(obj_plat_player))
	exit;

if (global.pause_plat)
	exit;

timer++;

if (!init) {
	scr_plat_depthcast();

	if (mode == 2)
		depth += 100000;

	shuriken_target_x = x + (40 * image_xscale);
	shuriken_target_y = y + 40;

	if (__floortex != -4)
		shuriken_target_y = __floortex.y_plat;

	init = true;
}

if (con == 0) {
	if (timer == throw_interval) {
		if (mode == 2) {
			con = 3;
			timer = 0;
		} else {
			con = 1;
			timer = 0;
		}
	}
}

if (con == 1) {
	if (timer == 5)
		scr_oflash();

	if (timer == 15) {
		sprite_index = spr_shinobeetle;

		with (instance_create(x + (0.5 * sprite_width), y + (0.5 * sprite_height), obj_plat_bulletred)) {
			var dir = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);
			direction = dir;
			speed = 10;
			depth = other.depth - 1;
		}
	}

	if (timer == 35) {
		if (mode == 1) {
			con = 2;
			timer = 0;
		} else {
			con = 0;
			timer = 0;
			sprite_index = spr_shinobeetle_pose;
		}
	}
}

if (con == 2) {
	if (timer == 1) {
		with (instance_create(x - 40, y - 10, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = other.depth - 1;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	if (timer == 7)
		instance_destroy();
}

if (con == 3) {
	if (timer == 1) {
		shuriken_target_x = get_real_x() + (10 * image_xscale);
		sprite_index = spr_shinobeetle;

		with (instance_create(x + (0.5 * sprite_width), y + (0.5 * sprite_height), obj_plat_bulletred_shuriken3d)) {
			depth = other.depth - 1;
			damage = 0;
			throw_direction = sign(other.image_xscale);
			image_angle = 135 * throw_direction;
			_dir = 135 * throw_direction;
			image_xscale = 0.2 * throw_direction;
			neutralized = 9999;
			target_x = other.shuriken_target_x;
			target_y = other.shuriken_target_y;
			throwheight = other.shuriken_throwheight;
			target_depth = depth - 100000;
			fadecolor = other.fadecolor;
			shuriken_targetflag = other.shuriken_targetflag;
			image_blend = merge_color(fadecolor, c_white, 0.2);
			x = get_real_x();
			y = get_real_y();
		}
	}

	if (timer == 20) {
		con = 0;
		timer = 0;
		sprite_index = spr_shinobeetle_pose;
	}
}
