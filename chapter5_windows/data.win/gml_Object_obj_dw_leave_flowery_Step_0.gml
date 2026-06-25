if (top == 1)
	exit;

if (con == 10) {
	mus_volume(global.currentsong[1], 0, 15);

	if (instance_exists(obj_mainchara)) {
		obj_mainchara.visible = 0;
		kr_actor = instance_create_depth(obj_mainchara.x, obj_mainchara.y, obj_mainchara.depth, obj_actor);
		obj_mainchara.x = (x - 34) + 10;
		obj_mainchara.y = y + 12;
		scr_pan_to_obj(obj_mainchara, 30);
		kr_actor.sprite_index = obj_mainchara.sprite_index;
		kr_actor.__x = kris_x + 6;
		kr_actor.__y = kris_y + 20;
		obj_mainchara.cutscene = 1;

		with (kr_actor) {
			scr_set_facing_sprites("kris");
			fun = 1;
			image_speed = 0.25;
			scr_move_to_point_over_time(__x, __y, 10);
		}
	}

	su_actor = instance_create_depth(global.cinstance[0].x, global.cinstance[0].y, global.cinstance[0].depth, obj_actor);
	su_actor.sprite_index = global.cinstance[0].sprite_index;
	su_actor.tx = sus_x;
	su_actor.ty = sus_y;
	var _wait_time = 40;
	global.cinstance[0].visible = false;

	with (su_actor) {
		kr_actor = other.kr_actor;

		with (kr_actor)
			auto_depth = false;

		call_later(_wait_time, time_source_units_frames, function() {
			scr_set_facing_sprites("susie");
			scr_move_to_point_over_time(tx, ty, 20);
		}, false);
		call_later(_wait_time + 20, time_source_units_frames, function() {
			auto_depth = false;
			auto_walk = false;
			sprite_index = spr_susie_grab;
			sprite_index = spr_susie_grab_kris_lightpillar;
			image_speed = 0.25;

			with (obj_dw_leave_flowery) {
				draw_kris = false;
				snd_stop(leave_sound);
				snd_play(snd_whip_crack_only);
				scr_lerp_instance_var(white_out, "image_alpha", 0.4, 0, 10);
			}
		}, false);
		var timeadd = 8;

		if (global.flag[1358] > 1)
			timeadd = 15;

		call_later(_wait_time + 20 + timeadd, time_source_units_frames, function() {
			with (obj_dw_leave_flowery)
				stopcon = 1;
		}, false);
	}

	contimer = 0;
	con = 11;
}

if (con == 11) {
	contimer++;

	if (contimer >= 20) {
		white_out.visible = true;
		white_out.image_alpha = 0;
		scr_lerp_instance_var(white_out, "image_alpha", 0, 0.3, 50);
		leave_sound = snd_play(snd_dtrans_lw);
		draw_kris = true;
		kris_only = 1;

		with (kr_actor)
			visible = false;

		con = 12;
		contimer--;
	}
}

if (stopcon == 1) {
	global.interact = 1;
	stopcon = 2;
	stopcontimer = 0;
	global.facing = 0;

	if (global.flag[1358] == 0) {
		scr_speaker("susie");
		msgsetloc(0, "\\E5* Nope^1. Get the hell back down here./%", "obj_dw_leave_flowery_slash_Step_0_gml_127_0");
		d_make();
	}

	if (global.flag[1358] == 1) {
		scr_speaker("susie");
		msgsetloc(0, "\\E0* ..^1. you're just having fun^1, aren't you./%", "obj_dw_leave_flowery_slash_Step_0_gml_133_0");
		d_make();
	}

	if (global.flag[1358] > 1) {
	}

	scr_flag_set(1358, global.flag[1358] + 1);
}

if (stopcon == 2 && !d_ex()) {
	stopcontimer++;

	if (stopcontimer == 1) {
		with (su_actor) {
			sprite_index = dsprite;
			image_speed = 0;
			image_index = 0;
		}

		with (kr_actor) {
			snd_play(snd_jump);
			auto_walk = 0;
			sprite_index = spr_kris_jump_ball_fixed;
			image_speed = 0.25;
			var jumper = scr_jump_to_point(x, y + 40, 12, 20);
			jumper.image_speed = 0.25;
		}
	}

	if (stopcontimer == 21)
		stopcon = 3;
}

if (stopcon == 3) {
	mus_volume(global.currentsong[1], 1, 0);
	reset_pos();
	stopcon = 0;
	con = 0;
	kris_y = y - 80;
	fake_v = 0;
	draw_kris = 0;
	obj_mainchara.cutscene = 0;

	with (kr_actor) {
		obj_mainchara.x = x;
		obj_mainchara.y = y;
	}

	obj_mainchara.x -= 6;

	with (obj_mainchara)
		scr_depth();

	obj_mainchara.sprite_index = spr_krisd_dark;
	global.facing = 0;
	obj_mainchara.visible = true;
	global.cinstance[0].visible = true;

	with (su_actor) {
		global.cinstance[0].x = x;
		global.cinstance[0].y = y;
	}

	scr_caterpillar_interpolate("all");

	with (kr_actor)
		instance_destroy();

	with (su_actor)
		instance_destroy();

	global.interact = 0;
}

if (con != 0) {
}
