event_inherited();
timer++;

if (con == 1) {
	con = 2;
	image_index = 1;
	foxmarker = instance_create(x + 20, y + 20, obj_marker);
	snd_play(snd_wing);

	with (foxmarker) {
		sprite_index = spr_dw_garden_fox_held;
		var target_dir = 1;
		image_yscale = 2;
		depth = 50000;
		image_speed = 0.25;

		if (other.mode == 1) {
			if (instance_exists(obj_mainchara)) {
				if ((obj_mainchara.x + 19) > x)
					target_dir = -1;
			}
		} else {
			with (obj_caterpillarchara) {
				if (x > (obj_mainchara.x + 40))
					target_dir = -1;
			}
		}

		if (other.mode == 2)
			target_dir = 1;

		image_xscale = 2 * target_dir;

		if (other.mode == 2) {
			scr_jump_to_point(x, obj_mainchara.y + 140, 12, 20);
		} else {
			if (other.mode == 1)
				scr_jump_to_point(x + (other.targetxmult * 40 * target_dir), obj_mainchara.y + (60 * other.targetymult), 12, 20);
			else
				scr_jump_to_point(obj_mainchara.x + 20 + (other.targetxmult * 40 * target_dir), obj_mainchara.y + (60 * other.targetymult), 12, 20);

			global.facing = 2 - target_dir;

			with (obj_caterpillarchara)
				facing[target] = global.facing;
		}

		if (other.targetymult > 1)
			target_dir = 4;

		scr_depth(id);
	}

	scr_delay_var("con", 3, 20);
}

if (instance_exists(solidblock)) {
	with (solidblock) {
		var _remx = x;
		var _remy = y;
		x = other.x;
		y = other.y;

		if (place_meeting(x, y, obj_mainchara)) {
			x = _remx;
			y = _remy;
		}
	}
}

if (con == 3) {
	foxmarker.sprite_index = spr_dw_garden_fox_idle;

	if (mode == 2) {
		with (instance_create(foxmarker.x - 80, foxmarker.y - 100, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 45000;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
		scr_doom(foxmarker, 4);
		global.interact = 0;
		con = 6;
		timer = 0;
	} else if (mode == 1) {
		foxmarker.sprite_index = spr_dw_garden_fox_run;
		foxmarker.image_speed = 0.5;
		foxmarker.hspeed = 6 * foxmarker.image_xscale;
		snd_play(snd_escaped);

		with (obj_dw_cliff_netskieclimb)
			on_fox_flee();

		con = 3.1;
	} else {
		foxmarker.image_xscale = -foxmarker.image_xscale;
		con = 4;
		timer = 0;
		snd_play(snd_tensionhorn);
		scr_script_delayed(snd_play_pitch, 8, 399, 1.1);
	}
}

if (con == 3.1) {
	with (foxmarker) {
		var mark = instance_place(x, y, obj_solidenemy_2);

		if (scr_trigcheck_ext("lowdepth", self))
			scr_depth(self, -135000);
		else
			scr_depth();

		if (mark != -4) {
			hspeed = lengthdir_x(12, mark.image_angle + 90);
			vspeed = lengthdir_y(12, mark.image_angle + 90);

			if (hspeed != 0)
				image_xscale = sign(hspeed) * 2;
		}

		if (scr_trigcheck_ext("foxkill", self)) {
			instance_destroy();
			global.interact = 0;
		}
	}
}

if (con == 4) {
	if (timer == 12) {
		with (instance_create(foxmarker.x - 80, foxmarker.y - 100, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 45000;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	if (timer == 18) {
		foxmarker.sprite_index = spr_tree_fox_idle;
		foxmarker.image_xscale = -foxmarker.image_xscale;
		foxmarker.y -= 60;
		foxmarker.x -= 0.5 * foxmarker.sprite_width;
	}

	if (timer == 36) {
		foxmarker.depth = 200;

		if (foxmarker.image_xscale == -2) {
			foxmarker.image_xscale = 2;
			foxmarker.x -= sprite_width;
		}

		scr_battle(206, 0, foxmarker);
	}

	if (timer >= 80 && !i_ex(obj_battlecontroller)) {
		global.flag[encounterflag] = global.flag[50];
		con = 5;
	}
}

if (con == 5) {
	image_index = 1;
	close = 0;
}

if (con == 6) {
	if (timer == 4) {
		with (obj_dw_cliff_netskieclimb)
			make_stairs(other);
	}

	if (timer == 22) {
		with (instance_create(x - 60, y - 80, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 45000;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	if (timer == 26)
		instance_destroy();
}

if (con == 10) {
	close = 0;
	image_index = 1;
	snd_play(snd_locker);
	con = 12;
	foxmarker = instance_create(x + 20, y + 20, obj_marker);
	snd_play(snd_wing);

	with (foxmarker) {
		sprite_index = spr_dw_garden_fox_held;
		var target_dir = 1;
		image_yscale = 2;
		depth = 50000;
		image_speed = 0.25;

		if (obj_mainchara.x > other.x)
			target_dir = -1;

		image_xscale = 2 * target_dir;
		scr_jump_to_point(x + (80 * target_dir), y + 40, 12, 20);
		global.facing = 2 - target_dir;

		with (obj_caterpillarchara)
			facing[target] = global.facing;
	}

	scr_delay_var("con", 13, 20);
	scr_delay_var("timer", 0, 20);
}

if (con == 13) {
	if (timer == 1) {
		with (instance_create(x - 80, y - 100, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = 45000;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	if (timer == 5) {
		foxmarker2 = instance_create(x + 20, y + 20, obj_marker);

		with (foxmarker2) {
			sprite_index = spr_dw_garden_fox_idle;
			var target_dir = 1;
			image_yscale = 2;
			depth = 50000;
			image_speed = 0.25;
			image_xscale = 2 * target_dir;
		}

		x = -999;
	}

	if (timer == 17) {
		con = 14;
		foxmarker.init = false;
		foxmarker2.init = false;
		array_push(obj_dw_cliff_netskieclimb.congaline, foxmarker);
		array_push(obj_dw_cliff_netskieclimb.congaline, foxmarker2);
	}
}

if (con == 14) {
	with (foxmarker)
		scr_depth();

	with (foxmarker2)
		scr_depth();
}

if (con == 25) {
	con = 26;
	image_index = 1;
	foxmarker = instance_create(x + 20, y + 20, obj_marker);
	snd_play(snd_wing);

	with (foxmarker) {
		sprite_index = spr_dw_garden_fox_held;
		var target_dir = other.dir;
		image_yscale = 2;
		depth = 50000;
		image_speed = 0.25;
		image_xscale = 2 * target_dir;
		scr_jump_to_point(other.x + 20 + (60 * target_dir), other.y + 20, 12, 20);
	}

	scr_delay_var("con", 27, 20);
}

if (con == 27) {
	foxmarker.sprite_index = spr_dw_garden_fox_run;
	foxmarker.hspeed = 12 * dir;

	with (foxmarker)
		scr_depth();

	con = 9999;
	image_index = 1;
	close = 0;
	timer = 0;
	snd_play(snd_escaped);
}

if (evil && con == 0) {
	with (scr_afterimage_monochrome(255, true))
		image_alpha = 0.3;

	if (place_meeting(x, y, obj_mainchara)) {
		evil = false;
		event_user(0);
	}
}
