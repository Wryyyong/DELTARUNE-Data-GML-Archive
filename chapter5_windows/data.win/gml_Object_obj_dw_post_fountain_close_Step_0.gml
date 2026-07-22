cx = camerax();
cy = cameray();
flowerybattlex = 1170;
flowerybattley = 104;

if (!init)
	init = 1;

if (con == 0) {
	show_debug_message_concat("cutscene start");
	currenttension = global.tension;
	con = 1;
	alarm[0] = 1;
	global.interact = 1;

	with (camera_clamper)
		x = -9999;

	if (scr_weaponcheck_inventory(34) == 1) {
		scr_weaponremove(34);
		scr_weaponget(35);
	}
}

if (con == 2) {
	con = 3;
	cutscene_master = scr_cutscene_make();
	cutscene_master.save_object[0] = id;
	customcon = 0;
	scr_maincharacters_actors();
	scr_losechar();

	if (i_ex(obj_caterpillarchara))
		instance_destroy(obj_caterpillarchara);

	c_pannable(1);
	c_pan(0, 0, 1);
	kr_actor.x = obj_krmarker.x;
	kr_actor.y = obj_krmarker.y;
	su_actor.x = obj_sumarker.x;
	su_actor.y = obj_sumarker.y;
	ra_actor.x = obj_ramarker.x;
	ra_actor.y = obj_ramarker.y;
	marker_asgore = scr_makemarker_fromstruct(findspriteinfo(spr_asgore_armor_walk_up, "DEBUG_ASSETS"), true);
	marker_asgore.orb_size = 0;
	marker_asgore.contain = false;
	marker_flowery = scr_makemarker_fromstruct(findspriteinfo(spr_flowery_walk_upright_jacket, "DEBUG_ASSETS"), true);
	marker_flowery.afterimaging = false;
	marker_flowery.rainbow = flrainbow();
	marker_flowery.rainbow_pos = 0;
	marker_flowery.timer = 0;
	marker_flowery.running_wave = false;
	marker_flowery.afterimage_alpha = 0;
	marker_flowery.mask = -4;
	marker_flowery.clash = false;

	flowertrail_draw = function() {
		if (visible)
			timer++;

		var _flowercount = 6;

		for (var i = 0; i < _flowercount; i++) {
			var _peakpercent = 0.4;
			var _fx = follow.x;
			var _localtimerseconds = max(0, (timer / 4.25) - i);
			var _positionpercent = (_localtimerseconds % _flowercount) / _flowercount;
			var _total_horizontal_space = 700;
			x = (_fx + (_total_horizontal_space * 0.5)) - (_total_horizontal_space * _positionpercent) - ((0.5 - _peakpercent) * _total_horizontal_space);
			y = (ypos + 20 + 180) - (abs(sin(_positionpercent * pi)) * 180);

			if (_positionpercent > _peakpercent)
				y = ypos + 20;

			depth = 89800;
			image_alpha = 1 - max(0, _positionpercent - _peakpercent);
			image_index = 3;
			draw_self();
		}
	};

	flowertrail = scr_dark_marker_fancy(0, 0, spr_flowery_platformtrail_good);
	flowertrail.timer = 0;
	flowertrail.follow = marker_flowery;
	flowertrail.ypos = marker_flowery.y;
	flowertrail.visible = false;
	marker_asgore.draw_func = method(marker_asgore.id, asgore_draw);
	marker_flowery.end_step_func = method(marker_flowery.id, flowery_endstep);
	marker_flowery.draw_func = method(marker_flowery.id, flowery_draw);
	flowertrail.draw_func = method(flowertrail.id, flowertrail_draw);
	c_sel_facing(kr, "u");
	c_sel_facing(su, "u");
	c_sel_facing(ra, "u");
	c_sel_sprite(su, 7624);
	c_sel_sprite(ra, 4096);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_upright_shocked);
	c_var_instance(marker_asgore, "sprite_index", spr_asgore_armor_surprised_up);
	c_wait(5);
	c_var_lerp_instance(white, "image_alpha", 1, 0, 60, 2, "out");
	c_customfunc(function() {
		with (obj_border_controller) {
			show_border(1/30);
			fade_out_overlay_layer(0, 0, 60);
		}
	});
	c_wait(60);
	c_msgside("top");
	c_speaker("susie");
	c_msgsetloc(0, "\\EZ* H..^1. hey.../", "obj_dw_post_fountain_close_slash_Step_0_gml_92_0");
	c_msgnextloc("\\Eh* Why are we still here...?/", "obj_dw_post_fountain_close_slash_Step_0_gml_95_0");
	c_facenext("ralsei", "g");
	c_msgnextloc("\\Eg* N..^1. no.../", "obj_dw_post_fountain_close_slash_Step_0_gml_98_0");
	c_facenext("flowery_s", "F");
	c_msgnextloc("\\EF* Someone..^1. just made a second Fountain!?/%", "obj_dw_post_fountain_close_slash_Step_0_gml_103_0");
	c_sel(ra);
	c_msgcmd("sprite", 517);
	c_sel(su);
	c_msgcmd("sprite", 2746);
	c_msgcmd("var", marker_flowery, "sprite_index", 8513);
	c_msgcmd("var", marker_flowery, "image_index", 1);
	c_talk_wait();
	c_snd_play(snd_knight_jump);
	c_var_lerp_instance(knight, "x", knight.xstart, 1000, 50, 2, "in");
	c_wait_if(knight, "bbox_right", ">", marker_flowery.bbox_right);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_brave_shocked);
	c_wait_if(knight, "bbox_right", ">", su_actor.bbox_right);
	c_sel_sprite(su, 6256);
	c_wait_if(knight, "bbox_right", ">", kr_actor.bbox_right);
	c_sel_facing(kr, "d");
	c_wait_if(knight, "bbox_right", ">", ra_actor.bbox_right);
	c_sel_sprite(ra, 498);
	c_wait_if(knight, "bbox_right", ">", marker_asgore.bbox_right);
	c_snd_play(snd_grab);
	c_var_instance(knight, "carryasgore", true);
	c_var_instance(marker_asgore, "visible", false);
	c_wait(25);
	c_var_instance(knight, "x", 1450);
	c_sel_facing(kr, "r");
	c_sel_sprite(su, 8220);
	c_autofacing(false);
	c_addxy(0, 14);
	c_walkdirect(obj_ramarker.x, su_actor.y + 14, 10);
	c_sel_sprite(ra, 8134);
	c_autofacing(false);
	c_walkdirect(obj_ramarker.x + 80, obj_ramarker.y, 10);
	c_wait(11);
	c_sel_sprite(su, 520);
	c_addxy(0, -14);
	c_sel_sprite(ra, 528);
	c_speaker("susie");
	c_msgsetloc(0, "\\Ed* H..^1. HEY!!!/", "obj_dw_post_fountain_close_slash_Step_0_gml_149_0");
	c_facenext("flowery_s", "E");
	c_msgnextloc("\\EE* Leaf it to me!!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_151_0");
	c_msgcmd("var", marker_flowery, "sprite_index", 5953);
	c_msgcmd("var", marker_flowery, "image_index", 2);
	c_talk_wait();
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_crouch_center_srs);
	c_var_lerp_to_instance(marker_flowery, "x", marker_flowery.xstart + 14, 8, 2, "out");
	c_snd_play(snd_wing);
	c_wait(15);
	c_customfunc(function() {
		var _stepfunc = function() {
			image_xscale += 0.0625;
			image_yscale = image_xscale;
			image_alpha -= 0.125;

			if (image_alpha <= 0)
				instance_destroy();
		};

		var _drawfunc = function() {
			if (sprite_exists(sprite_index)) {
				gpu_set_fog(true, c_white, 0, 0);
				draw_self();
				gpu_set_fog(false, c_white, 0, 0);
			}
		};

		var _marker = scr_marker_centered_frominstance(marker_flowery, true, 16777215);
		_marker.follow = marker_flowery;
		_marker.step_func = method(_marker.id, _stepfunc);
		_marker.depth = marker_flowery.depth - 1;
	});
	c_wait(8);
	c_snd_play(snd_weaponpull_fast);
	c_customfunc(function() {
		var _vfx = scr_vfxsprite(352, marker_flowery.bbox_left + 65, marker_flowery.bbox_bottom - 40, undefined, 0.8);
		_vfx.image_xscale = 2;
		_vfx.image_yscale = 2;
	});
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_run);
	c_var_instance(marker_flowery, "image_speed", 0.6);
	c_var_lerp_to_instance(marker_flowery, "x", 320, 10, 2, "out");
	c_wait(3);
	c_var_instance(marker_flowery, "afterimaging", true);
	c_var_lerp_instance(marker_flowery, "afterimage_alpha", 0, 1, 5);
	c_var_instance(marker_flowery, "depth", 89000);
	c_var_lerp_to_instance(id, "bluramt", 200, 10);
	c_var_lerp_to_instance(id, "terrain_x", -640, 10);
	c_var_lerp_to_instance(kr_actor, "x", kr_actor.x - 640, 10);
	c_var_lerp_to_instance(su_actor, "x", su_actor.x - 640, 10);
	c_var_lerp_to_instance(ra_actor, "x", ra_actor.x - 640, 10);
	c_var_instance(flowertrail, "image_blend", 0);
	c_var_instance(flowertrail, "visible", true);
	c_mus2("initloop", "Flowerman_Arrangement.ogg", 0);
	c_wait(10);
	c_var_lerp_to_instance(id, "bluramt", 8, 2);
	c_wait(2);
	c_wait(20);
	c_var_instance(marker_flowery, "x", 1000);
	c_customfunc(function() {
		camerax_set(680);
	});
	c_wait(20);
	c_customfunc(function() {
		scr_lerp_imageblend(flowertrail, c_black, c_white, 20);
	});
	c_var_lerp_instance(328, "image_alpha", 0, 0.4, 60);
	c_wait(30);
	c_var_instance(id, "camera_follow", true);
	c_var_instance(id, "camera_target", marker_flowery);
	c_var_instance(marker_flowery, "running_wave", true);
	c_var_instance(flowertrail, "visible", true);
	c_var_instance(flowertrail, "timer", 300);
	c_wait(15);
	c_wait(40);
	c_var_lerp_instance(id, "camera_xoffset", 0, 250, 45);
	c_var_instance(id, "camera_followfraction", 1);
	c_wait(45);
	c_var_instance(marker_flowery, "afterimaging", true);
	c_var_lerp_to_instance(marker_flowery, "x", 1100, 60);
	c_var_lerp_instance(328, "autoscroll_speed", pillarspeed_1, pillarspeed_1b, 15);
	c_wait(60);
	c_var_lerp_to_instance(marker_flowery, "x", 1150, 60);
	c_var_lerp_instance(328, "autoscroll_speed", pillarspeed_1b, pillarspeed_1, 15);
	c_msgzurasu(1);
	c_speaker("flowery_s");
	c_msgsetloc(0, "\\EG* Heh^1, you think you can outspeed a flower!?/%", "obj_dw_post_fountain_close_slash_Step_0_gml_231_0");
	c_talk_wait();
	c_wait_if(marker_flowery, "x", ">", 1149);
	c_wait(15);
	c_snd_play(snd_knight_jump);
	c_customfunc(function() {
		var _shrinkae = scr_marker_centered_frominstance(knight, true, 16777215);
		_shrinkae.image_xscale = 4;
		_shrinkae.image_yscale = 4;
		_shrinkae.step_func = method(_shrinkae.id, function() {
			image_xscale = lerp(image_xscale, 2, 0.4);
			image_yscale = image_xscale;
			image_alpha -= 0.05;
		});
		_shrinkae.depth = -999999;
	});
	c_var_instance(knight, "sprite_index", spr_knight_fly_wind);
	c_var_instance(knight, "image_speed", 0.5);
	c_wait(10);
	c_var_instance(knight, "aespeed", 15);
	c_wait(5);
	c_var_instance(knight, "flash", 1.25);
	c_snd_play(snd_weaponpull_fast);
	c_var_lerp_to_instance(knight, "x", 1460, 15, 2, "in");
	c_var_lerp_to_instance(marker_flowery, "x", 700, 15, 2, "in");
	c_var_lerp_to_instance(328, "autoscroll_speed", pillarspeed_2, 30);
	c_var_instance(id, "camera_target", knight);
	c_var_instance(id, "camera_xoffset", -160);
	c_var_instance(id, "camera_followfraction", 10);
	c_wait(45);
	c_customfunc(function() {
		snd_play(snd_b);

		with (knight) {
			var _excl = instance_create(bbox_right - 40, y + 40, obj_excblcon);
			_excl.alarm[0] = 30;
		}
	});
	c_wait(30);
	c_var_instance(knight, "shakeB", true);
	c_var_lerp_to_instance(id, "bluramt", 0, 35);
	c_var_lerp_to_instance(328, "autoscroll_speed", pillarspeed_3, 30);
	c_var_lerp_instance(id, "end_terrain_x", 0, -1240, 35);
	c_var_instance(id, "camera_follow", false);
	c_var_lerp_to_instance(knight, "x", 1380, 35);
	c_wait(10);
	c_wait(10);
	c_wait(15);
	c_wait(1);

	_particledraw = function() {
		rad *= 0.9;

		if (rad < 1)
			instance_destroy();

		draw_set_color(c_white);
		scr_draw_circle_lowres(x, y, rad, false);
		draw_set_color(c_black);
		scr_draw_circle_lowres(x, y, rad - 1, false);
	};

	c_customfunc(function() {
		var _pcount = 5;

		for (var i = 0; i < _pcount; i++) {
			var _particle = instance_create_depth(knight.bbox_right, knight.bbox_top + 20, knight.depth + 5, obj_marker_fancy);
			_particle.rad = 16 + random(4);
			_particle.draw_func = method(_particle.id, _particledraw);
			_particle.speed = (6 + ((i % 2) * -1 * -1)) - (sin((i / (_pcount - 1)) * pi) * 1);
			_particle.direction = 100 + ((160 / (_pcount - 1)) * i);
			_particle.friction = 0.08;
		}
	});
	c_var_instance(flowertrail, "visible", false);
	c_sndplay_x(snd_impact, 0.9, 0.95);
	c_sndplay_x(snd_impact, 0.6, 0.75);
	c_var_instance(328, "autoscroll_speed", 0);
	c_shakex(6, 6, 1);
	c_var_instance(knight, "sprite_index", spr_knight_hitting_wall);
	c_var_instance(knight, "image_speed", 0);
	c_var_instance(knight, "image_index", 1);
	c_var_instance(knight, "carryasgore", false);
	c_var_instance(knight, "shakeB", false);
	c_var_instance(knight, "aeon", false);
	c_var_instance(id, "camera_follow", false);
	c_var_lerp_instance(knight, "x", 1410, 1320, 21, 2, "out");
	c_var_lerp_instance(knight, "image_index", 1, 8, 21);
	c_var_instance(knight, "visible", true);
	c_var_instance(marker_asgore, "visible", true);
	c_var_instance(marker_asgore, "sprite_index", spr_asgore_falling);
	c_var_instance(marker_asgore, "image_speed", 0.25);
	c_var_instance(marker_asgore, "y", knight.y);
	c_var_instance(marker_asgore, "x", 1545);
	var _grv = 0.65;
	var _hgt = 190;
	c_var_instance(marker_asgore, "gravity", _grv);
	c_var_instance(marker_asgore, "vspeed", -sqrt(_hgt * (_grv * 2)));
	c_var_instance(marker_asgore, "hspeed", -2.5);
	c_var_instance(marker_asgore, "image_speed", 0.5);
	c_wait(21);
	c_var_instance(knight, "sprite_index", spr_knight_down_grab);
	c_var_lerp_instance(knight, "image_index", 0, 6, 18);
	c_wait(14);
	c_var_instance(knight, "aeon", true);
	c_var_instance(knight, "aespeed", -2);
	c_var_lerp_instance(marker_asgore, "orb_size", 10, 45, 15, 2, "out");
	c_snd_play_x(snd_knight_puff, 0.8, 1);
	c_snd_play_x(snd_spearappear, 1, 0.7);
	c_wait_if(knight, "image_index", ">=", 3);
	c_customfunc(function() {
		marker_asgore.gravity = 0;
		marker_asgore.friction = 0.6;
		marker_asgore.image_speed = 0.125;

		with (obj_lerpvar) {
			if (varname == "y" || varname == "x")
				instance_destroy();
		}
	});
	c_wait_if(marker_asgore, "vspeed", "=", 0);
	c_var_lerp_to_instance(marker_asgore, "y", 35, 40, 2, "inout");
	c_customfunc(function() {
		scr_lerpvar_instance(marker_asgore, "orb_size", marker_asgore.orb_size, 38, 40, 2, "inout");
		marker_asgore.contain = true;
	});
	c_var_instance(marker_flowery, "running_wave", false);
	c_var_instance(marker_flowery, "afterimaging", false);
	c_wait(30);
	c_var_instance(knight, "carryasgore", false);
	c_var_instance(marker_flowery, "image_speed", 0.25);
	c_var_instance(marker_flowery, "x", lamppostmask_center.x - 40);
	c_var_instance(marker_flowery, "y", lamppostmask_center.y);
	c_var_instance(marker_flowery, "depth", layer_get_depth(layer_get_id("LAMPPOSTS")) + 10);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_walk_downright_jacket);
	c_var_instance(marker_flowery, "mask", lamppostmask_center);
	c_lerp_var_instance(marker_flowery, "x", lamppostmask_center.x - 40, lamppostmask_center.x + 20, 40);
	c_wait(40);
	c_var_instance(marker_flowery, "image_speed", 0);
	c_var_instance(marker_flowery, "image_index", 0);
	c_msgzurasu(0);
	c_msgside("top");
	c_speaker("flowery_s");
	c_msgsetloc(0, "\\EE* What^1, leafing so soon?/%", "obj_dw_post_fountain_close_slash_Step_0_gml_384_0");
	c_talk_wait();
	c_var_instance(knight, "sprite_index", spr_knight_down_lookup);
	c_var_instance(knight, "image_index", 0);
	c_var_lerp_to_instance(knight, "image_index", 4, 20);
	c_wait(20);
	c_var_instance(marker_flowery, "depth", 900000);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_pose);
	c_var_instance(marker_flowery, "mask", -4);
	c_var_lerp_instance(marker_flowery, "y", lamppostmask_center.y, 210, 15, 2, "out");
	c_wait(10);
	floradinn_1 = scr_dark_marker_fancy(lamppostmask_right.x, lamppostmask_right.y + 50, spr_enemy_floradin);
	floradinn_1.mask = lamppostmask_right;
	floradinn_1.image_xscale = -2;
	floradinn_1.image_speed = 0.2;
	floradinn_1.draw_func = method(floradinn_1.id, floradin_draw);
	floradinn_2 = scr_dark_marker_fancy(lamppostmask_left.x, lamppostmask_left.y + 50, spr_enemy_floradin);
	floradinn_2.mask = lamppostmask_left;
	floradinn_2.draw_func = method(floradinn_2.id, floradin_draw);
	floradinn_2.image_xscale = -2;
	floradinn_2.image_speed = 0.2;
	c_var_lerp_instance(floradinn_1, "x", floradinn_1.xstart, floradinn_1.xstart + 80, 15);
	c_var_lerp_instance(floradinn_2, "x", floradinn_2.xstart, floradinn_2.xstart + 80, 15);
	c_wait(15);
	c_var_instance(floradinn_1, "mask", -4);
	c_var_instance(floradinn_2, "mask", -4);
	c_var_instance(floradinn_1, "depth", 900000);
	c_var_instance(floradinn_2, "depth", 900000);
	c_var_lerp_instance(floradinn_1, "y", floradinn_1.ystart, floradinn_1.ystart + 40, 15);
	c_var_lerp_instance(floradinn_2, "y", floradinn_2.ystart, floradinn_2.ystart + 40, 15);
	c_wait(15);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_idle3);
	c_var_instance(marker_flowery, "image_speed", 0.25);
	c_speaker("flowery_s");
	c_msgsetloc(0, "\\EH* You're not the only one that can start a battle!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_423_0");
	c_talk_wait();
	c_var_instance(marker_flowery, "image_speed", 0.25);
	c_var_lerp_instance(marker_flowery, "x", lamppostmask_center.x + 20, lamppostmask_center.x + 80, 7);
	c_wait(7);
	c_var_instance(marker_flowery, "depth", -500);
	c_var_instance(knight, "depth", -300);
	c_customfunc(function() {
		floweryhaver = instance_create(-999, -999, obj_caterpillar_generic);
		floweryhaver.name = "flowery";
		arbitraryenemy = instance_create(floradinn_1.x + floradinn_1.sprite_width, floradinn_1.y, obj_chaseenemy);
		global.encounterno = 230;

		with (arbitraryenemy) {
			washit = 1;
			alerttype = -1;
			encounterflag = 1477;
			myencounter = 230;
			sprite_index = spr_enemy_floradin;
			touchsprite = sprite_index;
			global.flag[54] = encounterflag;
			event_user(0);
		}

		floradinn_1.visible = false;
	});
	c_wait(10);
	c_customfunc(function() {
		with (marker_flowery) {
			scr_move_to_point_over_time(other.flowerybattlex, other.flowerybattley, 20);
			scr_afterimager(6, 3);
			sprite_index = spr_flowery_idle3;
			image_index = 0;
		}

		with (knight)
			scr_move_to_point_over_time((other.cx + 640) - 310, other.cy + 64, 20);
	});
	c_wait(25);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
	show_debug_message_concat("cutscene script complete");
}

if (con == 3 && !i_ex(obj_cutscene_master)) {
	global.myfight = 1;
	global.charturn = 3;
	global.tension = 999;
	con = 4;
	scr_speaker("no_name");
	msgsetloc(0, "* Some enemies showed up!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_502_0");
	b_make(10, -6);
	timer = 0;
}

if (con == 4 && !b_ex()) {
	con = 5;
	global.typer = 96;
	msgsetloc(0, "Try running&away now!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_513_0");
	scr_enemyblcon(marker_flowery.x + 96, marker_flowery.y + 32, 14);
}

if (con == 5 && !b_ex()) {
	con = 6;
	marker_flowery.sprite_index = spr_flowery_pose;

	with (global.monsterinstance[0]) {
		scr_spareanim();
		instance_destroy();
	}

	scr_speaker("no_name");
	msgsetloc(0, "* Flowery spared Floradinn!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_532_0");
	b_make(10, -6);
}

if (con == 6 && !b_ex()) {
	marker_flowery.sprite_index = spr_flowery_pose;
	con = 7;
	global.typer = 96;
	msgsetloc(0, "Looks like it's&just you and me.../", "obj_dw_post_fountain_close_slash_Step_0_gml_543_0");
	msgnextloc("Take this!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_544_0");
	scr_enemyblcon(marker_flowery.x + 96, marker_flowery.y + 32, 14);
}

if (con == 7 && !b_ex()) {
	con = 8;
	super_freeze = instance_create_depth(cx, cy, marker_flowery.depth + 150, obj_superfreeze);
	marker_flowery.sprite_index = spr_flowery_prepare;
	marker_flowery.image_speed = 0;

	with (marker_flowery)
		scr_animate(1, 2, 0.15);

	cutscene_master = scr_cutscene_make();
	charge_markers = [];

	charge_marker_step = function() {
		image_xscale = scr_approach(image_xscale, 2, 0.13333333333333333);
		image_yscale = image_xscale;

		if (image_xscale <= 2)
			instance_destroy();

		image_alpha += 0.05;
	};

	repeat (3) {
		c_customfunc(function() {
			array_push(charge_markers, scr_marker_centered_frominstance(marker_flowery, true, 16729088));
			var _marker = charge_markers[array_length(charge_markers) - 1];
			_marker.depth = marker_flowery.depth + 10 + (array_length(charge_markers) * 10);
			_marker.image_xscale = 4;
			_marker.image_yscale = 4;
			_marker.image_alpha = 0.2;
			_marker.step_func = method(_marker.id, charge_marker_step);
			snd_play_x(snd_cardrive, 0.9, pitch_val);
			pitch_val += 0.1;
		});
		c_wait(5);
	}

	c_wait(30);
	super_after_images = [];

	super_after_images_step = function() {
		array_push(frames, {
			spr: target.sprite_index,
			xx: target.x,
			yy: target.y,
			ind: target.image_index,
			scl: target.image_xscale
		});

		if (array_length(frames) >= framecount) {
			sprite_index = frames[0].spr;
			image_index = frames[0].ind;
			x = frames[0].xx;
			y = frames[0].yy;
			image_xscale = frames[0].scl;
			image_yscale = abs(image_xscale);
			array_delete(frames, 0, 1);
		}

		image_blend = #3355FF;
	};

	super_after_images_draw = function() {
		color = #0044FF;

		if (sprite_exists(sprite_index)) {
			gpu_set_fog(true, color, 0, 0);
			draw_self();
			gpu_set_fog(false, c_white, 0, 0);
		}
	};

	c_var_instance(marker_flowery, "sprite_index", spr_flowery_run);
	c_var_instance(marker_flowery, "image_speed", 0.6);

	repeat (3) {
		c_customfunc(function() {
			array_push(super_after_images, scr_dark_marker_fancy(marker_flowery.x, marker_flowery.y, marker_flowery.sprite_index));
			var _marker = super_after_images[array_length(super_after_images) - 1];
			_marker.image_blend = #0044FF;
			_marker.frames = [];
			_marker.depth = marker_flowery.depth + 10 + (array_length(charge_markers) * 10);
			_marker.target = marker_flowery;
			_marker.step_func = method(_marker.id, super_after_images_step);
			_marker.draw_func = method(_marker.id, super_after_images_draw);
			_marker.framecount = 3 * array_length(super_after_images);
			_marker.image_alpha = 1 - (array_length(super_after_images) * 0.1);
		});
	}

	c_snd_play(snd_drake_dodge);
	c_snd_play_x(snd_drake_dodge, 0.7, 0.7);
	c_snd_play(snd_ultraswing);
	c_var_lerp_instance(super_freeze, "image_alpha", 1, 0, 15);
	c_var_lerp_instance(marker_flowery, "x", flowerybattlex, (cx + 640) - 210, 15, 3, "in");
	c_var_lerp_instance(marker_flowery, "y", flowerybattley, cy + 90, 15, 3, "in");
	c_wait(15);
	var _positions = [[0, 0], [100, -40], [54, 74], [34, -16], [132, 44], [76, -54], [22, 16], [128, 12], [42, 40], [118, -30], [132, 80], [70, -12]];
	var _attacks = [1302, 4197, 1302, 4197, 5724];

	for (var i = 0; i < (array_length(_positions) - 1); i++) {
		var _bx = (cx + 640) - 210;
		var _by = cy + 90;
		var _timebetweenhits = 4;
		c_var_instance(marker_flowery, "sprite_index", _attacks[i % array_length(_attacks)]);
		c_snd_play_x(snd_criticalswing, 0.5, choose(1.1, 1, 0.9));
		c_var_lerp_instance(marker_flowery, "x", _bx + _positions[i][0], _bx + _positions[i + 1][0], _timebetweenhits);
		c_var_lerp_instance(marker_flowery, "y", _by + _positions[i][1], _by + _positions[i + 1][1], _timebetweenhits);

		if ((_bx + _positions[i][0]) > (_bx + _positions[i + 1][0]))
			c_var_instance(marker_flowery, "image_xscale", -2);
		else
			c_var_instance(marker_flowery, "image_xscale", 2);

		if (i == 2) {
			c_var_instance(knight, "sprite_index", spr_roaringknight_static);
			c_var_add_instance(knight, "x", 80);
			c_var_instance(knight, "shake", true);
			c_var_instance(knight, "aespeed", 1);
			c_var_instance(knight, "aeon", true);
			c_var_instance(knight, "hover", false);
			c_var_instance(knight, "image_speed", 0.25);
			c_customfunc(function() {
				msgsetloc(0, "Hoo!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_704_0");
				var _blcon = scr_enemyblcon(knight.x - 48, knight.y + 24, 10);
				scr_doom(_blcon, 30);
				scr_doom(_blcon.mywriter, 29);
			});
		}

		if (i == 6) {
			c_customfunc(function() {
				msgsetloc(0, "Ha!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_715_0");
				var _blcon = scr_enemyblcon(knight.x - 48, knight.y + 96, 10);
				scr_doom(_blcon, 30);
				scr_doom(_blcon.mywriter, 29);
			});
		}

		c_instance((_bx + _positions[i + 1][0]) - 16, _by + _positions[i + 1][1] + 32, 786);
		c_shaketarget(knight);
		c_var_instance(knight, "flash", 1);
		c_snd_play_x(snd_punchheavythunder, 0.8, choose(1.1, 1.05, 1));
		c_snd_play_x(snd_impact, 0.6, choose(1.2, 1, 0.8));

		if (i != (array_length(_positions) - 2))
			c_wait(_timebetweenhits);

		if (i != (array_length(_positions) - 2))
			c_wait(max(5 - i, 1));
	}

	c_snd_play(snd_closet_impact);
	c_shaketarget(knight);
	c_var_instance(marker_flowery, "image_xscale", 2);
	c_var_lerp_instance(white, "image_alpha", 1, 0, 15, 2, "out");
	c_var_lerp_to_instance(marker_flowery, "x", cx + 350, 20);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_pose);
	c_wait(40);
	c_customfunc(function() {
		msgsetloc(0, "Heh^1,&how did you&like my jarona!?/%", "obj_dw_post_fountain_close_slash_Step_0_gml_744_0");
		var _blcon = scr_enemyblcon(marker_flowery.x + 4, marker_flowery.y + 32, 10);

		for (i = 0; i < array_length(super_after_images); i++)
			scr_doom(super_after_images[i].id, 20);
	});
	c_waitcustom();
}

if (con == 8 && !b_ex() && customcon == 1) {
	customcon = 0;
	c_waitcustom_end();
	con = 8.5;
	c_var_lerp_instance(white, "image_alpha", 0, 1, 15);
	c_wait(25);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_walk_downright_jacket);
	c_var_instance(marker_flowery, "image_speed", 0);
	c_var_instance(marker_flowery, "image_index", 0);
	c_var_instance(knight, "aeon", true);
	c_var_instance(knight, "shake", 0);
	c_var_instance(knight, "aespeed", -3);
	c_var_add_instance(knight, "x", 48);
	c_var_instance(knight, "sprite_index", spr_roaringknight_attack_ol);
	c_var_instance(knight, "image_speed", 0.15);
	c_var_instance(knight, "image_index", 2);
	c_wait(1);
	c_var_instance(white, "image_alpha", 0);
	c_sndplay_x(snd_wideslash_low, 0.9, 0.85);
	c_sndplay_x(snd_wideslash_low, 0.6, 1);
	c_wait(7);
	c_customfunc(function() {
		with (obj_dmgwriter_fake) {
			scr_shakeobj();
			direction = point_direction(1620, 145, x, y);
			speed = 2;
			friction = 0.1;
		}
	});
	c_var_lerp_instance(marker_flowery, "x", cx + 350, cx + 100, 15, 2, "out");
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_brave_shocked);
	c_wait_if(knight, "image_index", ">", 5);
	c_var_instance(knight, "image_speed", 0);
	c_wait(8);
	c_customfunc(function() {
		with (obj_dmgwriter_fake) {
			sever = true;
			alarm[1] = 15;
		}

		c_sndplay_x(snd_damage, 0.9, 0.85);
		c_sndplay_x(snd_damage, 0.6, 0.55);
	});
	c_wait(30);
	c_customfunc(function() {
		msgsetloc(0, "Y..^1. you can ignore&my fake statistics!?/", "obj_dw_post_fountain_close_slash_Step_0_gml_803_0");
		msgnextloc("Heh.../", "obj_dw_post_fountain_close_slash_Step_0_gml_804_0");
		msgnextloc("Who needs stats^1,&anyway!?/", "obj_dw_post_fountain_close_slash_Step_0_gml_805_0");
		msgnextloc("I've got a&bouquet of moves&where that came from!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_806_0");
		scr_enemyblcon(marker_flowery.x + 80, marker_flowery.y + 32, 14);
	});
	c_customfunc(function() {
		var _alarm = 5;

		with (obj_dmgwriter_fake)
			alarm[0] = _alarm;
	});
	c_var_instance(knight, "sprite_index", spr_roaringknight_transition_alt);
	c_var_instance(knight, "image_index", 0);
	c_var_lerp_to_instance(knight, "image_index", 9, 25);
	c_wait(25);
	c_var_instance(knight, "sprite_index", spr_roaringknight_ball);
	c_var_instance(knight, "image_index", 0);
	c_var_instance(knight, "image_speed", 0.3);
	c_waitcustom();
}

if (con == 8.5 || con == 8.75) {
	if (b_ex()) {
		if (obj_writer.msgno == 1) {
			marker_flowery.sprite_index = spr_flowery_shrug_upright_shakehead;
			marker_flowery.image_speed = 0.25;

			if (con == 8.5)
				con = 8.75;
		}

		if (obj_writer.msgno == 2) {
			marker_flowery.sprite_index = spr_flowery_shrug_upright_shakehead;
			marker_flowery.image_speed = 0;
			marker_flowery.image_index = 3;
		}

		if (obj_writer.msgno == 3) {
			marker_flowery.sprite_index = spr_flowery_idle3;
			marker_flowery.image_speed = 0.25;
			marker_flowery.depth = 10;
			con = 9;
			marker_flowery.y += 8;
		}
	}
}

if (con == 9 && !b_ex() && customcon == 1) {
	con = 10;
	customcon = 0;
	marker_clash = scr_dark_marker_fancy(cx + 320, cy + 140, spr_flowery_conflict);
	marker_clash.visible = false;
	marker_clash.image_speed = 0.5;
	marker_clash.depth = 100;
	c_waitcustom_end();
	c_wait(5);
	c_customfunc(function() {
		marker_flowery.x -= 12;
		marker_flowery.y -= 4;
	});
	c_var_instance(marker_flowery, "image_speed", 0.4);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_run);
	c_var_lerp_to_instance(knight, "x", cx + 250, 11, 3, "in");
	c_var_lerp_to_instance(marker_flowery, "x", cx + 285, 11, 3, "in");
	c_var_lerp_instance(white, "image_alpha", 0, 1, 11, 3, "in");
	c_wait(15);
	c_var_instance(knight, "aeon", false);
	c_customfunc(function() {
		with (obj_afterimage)
			instance_destroy();
	});
	c_var_lerp_instance(white, "image_alpha", 1, 0, 4);
	c_var_instance(knight, "visible", false);
	c_var_instance(marker_flowery, "visible", false);
	c_var_instance(marker_flowery, "x", cx + 230);
	c_var_instance(marker_clash, "visible", true);
	c_var_instance(knight, "sprite_index", spr_roaringknight_clash);
	c_var_instance(knight, "hover", false);
	c_var_instance(marker_flowery, "clash", true);
	c_customfunc(clash_effect, 0);
	c_wait(10);
	c_customfunc(function() {
		msgsetloc(0, "Seems like you&still..^1. &don't get it!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_898_0");
		scr_enemyblcon(marker_clash.x, marker_clash.bbox_bottom + 15, 15);

		with (obj_writer) {
			rate = 2;
			shake = 1;
		}
	});
	c_waitcustom();
	timer = 0;
	timergoal = -1;
	starttimer = true;
	clashstage = 0;
}

if (con == 10 && !b_ex() && customcon == 1) {
	if (starttimer) {
		clashstage++;

		if (clashstage < 5) {
			if (clashstage == 1)
				clash_effect(-2);

			if (clashstage == 2)
				clash_effect(2);

			if (clashstage == 3)
				clash_effect(0);

			if (clashstage == 4)
				clash_effect(0);
		}

		starttimer = false;
		timer = 0;
		timergoal = 15;
	}

	if (timergoal != -1 && timer++ >= timergoal) {
		if (clashstage == 1) {
			marker_clash.sprite_index = spr_flowery_conflict_p1;
			msgsetloc(0, "Nothing is stronger&than.../%", "obj_dw_post_fountain_close_slash_Step_0_gml_932_0");
			scr_enemyblcon(marker_clash.x, marker_clash.bbox_bottom + 15, 15);
			starttimer = true;
		}

		if (clashstage == 2) {
			marker_clash.sprite_index = spr_flowery_conflict_p2;
			msgsetloc(0, "a..^1. Flower's..^1. dream...!/%", "obj_dw_post_fountain_close_slash_Step_0_gml_939_0");
			scr_enemyblcon(marker_clash.x, marker_clash.bbox_bottom + 15, 15);
			starttimer = true;
		}

		if (clashstage == 3) {
			marker_clash.sprite_index = spr_flowery_conflict_p3;
			starttimer = true;
		}

		if (clashstage == 4)
			starttimer = true;

		if (clashstage == 5)
			con = 11;

		timer = 0;

		with (obj_writer) {
			rate = 2;
			shake = 1;
		}
	}
}

if (con == 11 && customcon == 1 && !b_ex()) {
	c_mus2("volume", 0, 1);
	customcon = 0;
	con = 12;
	c_waitcustom_end();
	c_customfunc(function() {
		with (obj_border_controller)
			hide_border(1);
	});
	c_var_instance(marker_clash, "depth", -9999);
	c_var_instance(white, "image_blend", 0);
	c_var_instance(white, "image_alpha", 1);
	c_sndplay_x(snd_heavyswing, 1, 1);
	c_sndplay_x(snd_wideslash_low, 1, 0.7);
	c_sndplay_x(snd_impact, 1, 0.7);
	c_sndplay_x(snd_laz_c, 1, 0.7);
	c_var_instance(marker_clash, "sprite_index", spr_knight_conflict_swipe);
	c_var_instance(marker_clash, "image_speed", 0.45);
	c_var_instance(marker_clash, "image_image", 0);
	c_wait_if(marker_clash, "image_index", ">=", 12);
	c_var_instance(marker_clash, "visible", false);
	c_wait(5);

	with (white)
		double = instance_copy(false);

	with (white)
		black = instance_copy(false);

	white.double.image_alpha = 0;
	white.black.image_alpha = 0;
	white.black.image_blend = c_black;
	white.double.depth = -999999;
	white.black.depth = -9999999;
	marker_flowery.fog_amt = 0;
	marker_flowery.color = c_gray;
	marker_flowery.y += 40;
	marker_flowery.x = (camerax() + 320) - 40;
	c_var_instance(knight, "sprite_index", spr_roaringknight_attack_ol);
	c_var_instance(knight, "image_index", 5);
	c_var_instance(knight, "visible", true);
	c_var_instance(marker_flowery, "sprite_index", spr_flowery_cut2);
	c_var_instance(marker_flowery, "visible", true);
}

if (con == 12) {
	var _xxxx = (camerax() + 320) - 40;
	var _yyyy = cameray() + 90;
	con = 13;
	c_wait(15);
	marker_flowery.image_speed = 0;
	marker_flowery.image_index = 0;
	c_var_instance(white, "image_blend", 16777215);
	c_var_instance(white.black, "image_alpha", 1);
	c_var_instance(marker_flowery, "image_alpha", 1);
	c_var_instance(white.double, "image_alpha", 0);
	c_var_instance(marker_flowery, "depth", -11000);
	c_var_instance(marker_flowery, "x", _xxxx);
	c_var_instance(marker_flowery, "y", _yyyy);
	c_wait(5);
	c_customfunc(function() {
		with (obj_border_controller) {
			remove_overlay_layer_all();
			add_overlay_layer(16777215, 0, 1, 40);
		}
	});
	c_var_lerp_to_instance(white.black, "image_alpha", 0, 40);
	c_wait(40);
	c_wait(40);
	c_var_lerp_to_instance(marker_flowery, "image_index", 7, 21);
	c_wait(21);
	c_wait(20);
	c_var_lerp_to_instance(white.double, "image_alpha", 1, 50);
	c_wait(65);
}

if (con == 13 && !i_ex(obj_cutscene_master)) {
	show_debug_message_concat("cutscene ended");
	room_goto(room_dw_flowery_tree);
	con = 999;
}

if (camera_follow && camera_target != -4) {
	var _xtarget = camera_target.x - 320;

	if (camera_target == knight)
		_xtarget = (knight.x + (knight.sprite_width / 2)) - 320;

	_xtarget += camera_xoffset;
	var _camx = ceil((_xtarget - cx) / camera_followfraction);
	camera_set_view_pos(view_get_camera(0), max(0, cx + _camx), cy);
}

if (tracker) {
	timer++;
	show_debug_message_concat(timer);
}

layer_x(terrain, terrain_x);
layer_x(end_terrain, end_terrain_x);
layer_x(end_lampposts, end_terrain_x);
