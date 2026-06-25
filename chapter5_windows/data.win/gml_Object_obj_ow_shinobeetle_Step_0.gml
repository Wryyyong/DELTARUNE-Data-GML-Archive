event_inherited();

if (init == 0) {
	if (global.flag[encounterflag] == 1)
		instance_destroy();

	init = 1;
}

if (con == 120) {
	if (!special) {
		btimer++;

		if (btimer == 1) {
			snd_play(snd_japanese_yo_hit2, 0.5);
			battlemarker = scr_marker_frominstance(id);

			with (battlemarker) {
				depth = other.depth;
				y += (other.fake_height * 2);
			}

			visible = 0;
			auraalph = 0;
		}

		if (btimer == 19) {
			global.flag[54] = encounterflag;
			battlemarker.depth = 500;
			scr_battle(encounterno, false, battlemarker);
			scr_doom(battlemarker, 24);
			depth = 0;
		}
	}
}

if (instance_exists(obj_battlecontroller))
	instance_destroy();

if (global.interact > 0) {
	if (_hs == 0) {
		_hs = hspeed;
		hspeed = 0;
	}

	if (_vs == 0) {
		_vs = vspeed;
		vspeed = 0;
	}

	exit;
} else {
	if (_hs != 0) {
		hspeed = _hs;
		_hs = 0;
	}

	if (_vs != 0) {
		vspeed = _vs;
		_vs = 0;
	}
}

timer++;

if (con == -2) {
	visible = 0;
	x = xstart;
	y = ystart;
	hspeed = 0;
	vspeed = 0;

	if (scr_trigcheck(trigger_extflag)) {
		con = -1;
		timer = 0;
	}
} else if (con == -1) {
	if (timer == 1) {
		scr_delay_var("visible", 1, 6);

		with (instance_create(x - 40, y - 10, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = other.depth - 1;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
		snd_play(snd_japanese_yo_hit1, 0.5);
	}

	if (do_yo_sound) {
		if (timer == 6) {
			if (is_shi) {
				image_speed = 0.25;
				x -= 10;
				y += 4;
				sprite_index = spr_scarecrow_hurt;
			} else {
				sprite_index = spr_shinobeetle_pose;
			}

			visible = 1;
		}

		if (timer == 16)
			snd_play(snd_japanese_yo, 0.75);

		if (timer == 36) {
			if (is_shi)
				con = 10;
			else
				con = 0;

			timer = 0;
			visible = 1;
			do_yo_sound = false;
		}
	} else if (timer == 6) {
		if (is_shi) {
			image_speed = 0.25;
			x -= 10;
			y += 4;
			sprite_index = spr_scarecrow_hurt;
			con = 10;
		} else {
			sprite_index = spr_shinobeetle_pose;
			con = 0;
		}

		timer = 0;
		visible = 1;
	}
} else if (con == 0) {
	var delay = 3;

	if (slow)
		delay = 12;

	if (timer == delay) {
		if (scr_trigcheck(trigger_extflag)) {
			con = 1;
			timer = 0;
		} else {
			con = 2;
			timer = 0;
		}
	}
} else if (con == 1) {
	if (timer == hopdelay) {
		var krx = 0;
		var kry = 0;

		with (obj_mainchara) {
			krx = bbox_left + ((bbox_right - bbox_right) / 2);
			kry = bbox_top + ((bbox_bottom - bbox_top) / 2);
		}

		var targx = krx;
		var targy = kry;
		var myx = bbox.x1 + ((bbox.x2 - bbox.x1) / 2);
		var myy = bbox.y1 + ((bbox.y2 - bbox.y1) / 2);
		var dir = point_direction(myx, myy, targx, targy);
		var spd = 9;

		if (slow)
			spd = 6;

		var dojump = true;

		if (activearea != "none") {
			if (!scr_trigcheck(activearea)) {
				with (daddy) {
					image_alpha = 0;
					setxy(xstart, ystart);
					con = 0;
					timer = 0;
				}

				with (instance_create((x - 80) + (20 * image_xscale), y - 10, obj_animation)) {
					sprite_index = spr_poof;
					image_xscale = 2;
					image_yscale = 2;
					image_speed = 0.5;
					depth = other.depth - 1;
				}

				snd_stop(snd_wing);
				snd_play(snd_wing);
				instance_destroy();
				exit;
			}
		}

		var blocker = instance_position(targx, targy, obj_solidenemy);

		if (instance_exists(blocker)) {
			dojump = false;
			timer = 0;
		}

		if (dojump) {
			snd_play(snd_wing, 0.8, 2);
			sprite_index = spr_shinobeetle_flutter;

			for (var i = 2; i < spd; i++) {
				var cx = {
					x1: bbox.x1 + lengthdir_x(i, dir),
					y1: bbox.y1 + lengthdir_y(i, dir),
					x2: bbox.x2 + lengthdir_x(i, dir),
					y2: bbox.y2 + lengthdir_y(i, dir)
				};
				var col = collision_rectangle(cx.x1, cx.y1, cx.x2 + i, cx.y2, obj_solidblock, false, true);

				if (!instance_exists(col))
					col = collision_rectangle(cx.x1, cx.y1, cx.x2 + i, cx.y2, obj_solidenemy, false, true);

				if (instance_exists(col)) {
					spd = i;
					break;
				}
			}

			hspeed = lengthdir_x(spd, dir);
			vspeed = lengthdir_y(spd, dir);
			facing = sign(-hspeed);
			fake_vspeed = -2;
			con = 3;
			timer = 0;
		}
	}
} else if (con == 2) {
	hopcount++;

	if (hopcount < hopmax || hopforever) {
		hspeed = 0;
		vspeed = 0;
		timer = 0;
		con = 1;
	} else if (timer == 1) {
		with (instance_create((x - 80) + (20 * image_xscale), y - 10, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = other.depth - 1;
		}

		visible = false;

		with (scr_marker_centered_frominstance(id)) {
			facing = other.facing;

			if (facing == 1)
				image_xscale = -2;

			depth = other.depth + 1;
			scr_lerpvar("image_xscale", image_xscale, 1 * sign(image_xscale), 3, 2, "out");
			scr_lerpvar("image_alpha", 1, 0, 6, 2, "out");
			scr_doom(id, 6);
		}

		con = -2;
		snd_stop(snd_wing);
		snd_play(snd_wing);
	}
} else if (con == 3) {
	fake_height += fake_vspeed;
	fake_vspeed += 0.3;

	if (fake_height >= 0) {
		con = 0;
		hspeed = 0;
		vspeed = 0;
		timer = 0;
		fake_height = 0;
		sprite_index = spr_shinobeetle;
	}
} else if (con == 10) {
	if (timer == 25) {
		scarebubloc(stringsetloc("I don't remember how I got here.", "obj_ow_shinobeetle_slash_Step_0_gml_317_0"));
		sprite_index = spr_scarecrow_idle;
	}

	if (obj_mainchara.x < (x - 100)) {
		con = 11;
		image_speed = 0.5;
		timer = 0;
		sprite_index = spr_scarecrow_smear;

		with (scarebubble)
			instance_destroy();

		scarebubloc(stringsetloc("H-hey!! Don't run, coward! Fight me!", "obj_ow_shinobeetle_slash_Step_0_gml_327_0"));
	}
}
