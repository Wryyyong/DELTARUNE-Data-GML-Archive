if (!init) {
	if (scr_flag_get(1889) >= 2 || scr_flag_get_ext(1303, 0) == 1) {
		con = -1;
	} else if (scr_flag_get(1889) == 1 && scr_flag_get_ext(1303, 0) == 0) {
		with (obj_mainchara)
			climb_with_caterpillars = true;
	}

	init = 1;

	if (global.plot >= 300) {
		with (obj_doorAny) {
			if (doorEntrance == 3) {
				doorFadeMusic = 0;
				doorEntrance = 9;
			}
		}
	}

	music_top_y = scr_genmarker("music_boundary_top").y;
	music_bottom_y = scr_genmarker("music_boundary_bottom").y;
	music_switch_y = mean(music_top_y, music_bottom_y);
	var target = 1198;

	if (instance_exists(obj_plat_player))
		target = 910;

	if (instance_exists(target)) {
		var musname = mus_get_name();

		if (musname != "piano_ambience.ogg" && musname != "cliff_jump_ambience.ogg") {
			if (musname != "")
				snd_free(global.currentsong[0]);

			if (target.y > music_switch_y) {
				global.currentsong[0] = snd_init("piano_ambience.ogg");
			} else {
				global.currentsong[0] = snd_init("cliff_jump_ambience.ogg");
				music_state = 1;
			}

			global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
		}
	}
}

if (muscon == 1 && !i_ex(obj_climb_kris) && instance_exists(obj_mainchara) && obj_mainchara.y > 3000) {
	muscon = 0;
	snd_free(global.currentsong[0]);
	scr_musicer("piano_ambience.ogg", 1, undefined, undefined, 30);
}

if (muscon == 0 && i_ex(obj_climb_kris) && obj_climb_kris.y > 3000) {
	muscon = 1;
	snd_free(global.currentsong[0]);
	scr_musicer("climb.ogg", undefined, undefined, undefined, 30);
}

if (musvol == 1 && i_ex(obj_mainchara) && scr_trigcheck("musfade")) {
	musvol = 0;
	mus_volume(global.currentsong[1], 0, 60);
}

if (musvol == 0 && i_ex(obj_mainchara) && scr_trigcheck("musin")) {
	musvol = 1;
	mus_volume(global.currentsong[1], 1, 60);
}

if (con == 0 && i_ex(obj_mainchara) && scr_trigcheck("cut1")) {
	if (scr_flag_get(1889) == 0)
		con = 1;
}

if ((con == 0 || con == 10) && i_ex(obj_climb_kris) && scr_trigcheck_ext("climbend", 1164)) {
	if (scr_flag_get(1889) < 2)
		con = 11;
}

with (obj_doorAnyHorz) {
	if (doorSpecial == "plat") {
		if (instance_exists(obj_plat_player))
			y = ystart;
		else
			y = -99999;
	}
}

if (con == 1) {
	con = 2;
	alarm[0] = 1;
	global.interact = 1;
}

if (con == 3) {
	con = 4;
	cutscene_master = scr_cutscene_make();
	obj_mainchara.climb_with_caterpillars = true;
	cam_pos = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE_CAMERAS");
	asgore_marker = scr_makemarker_fromstruct(findspriteinfo(spr_asgore_sitting, "CUTSCENE_SPRITES"));
	asgore_marker.image_index = 13;
	flowery_marker = scr_makemarker_fromstruct(findspriteinfo(spr_flowery_sitting, "CUTSCENE_SPRITES"));
	flowery_marker.image_index = 0;
	layer_set_visible("CUTSCENE_SCENERY", true);
	thingstohide = ds_list_create();
	var _thingscount = collision_rectangle_list(cam_pos.bbox_left, cam_pos.bbox_top, cam_pos.bbox_right, cam_pos.bbox_bottom, obj_leafplatform, false, false, thingstohide, false);
	_thingscount += collision_rectangle_list(cam_pos.bbox_left, cam_pos.bbox_top, cam_pos.bbox_right, cam_pos.bbox_bottom, obj_plat_vinehook_small, false, false, thingstohide, false);

	for (var i = 0; i < _thingscount; i++)
		ds_list_find_value(thingstohide, i).visible = false;

	scr_maincharacters_actors();
	c_pannable(1);
	c_pan_fancy(cam_pos.x, cam_pos.y, 110, {
		doround: true,

		func: function(arg0, arg1, arg2, arg3, arg4) {
			var _eased = ease_inout_quart(arg3, 0, 1, arg4);
			var newx = lerp(arg0.x, arg1, _eased);
			var newy = lerp(arg0.y, arg2, _eased);
			return {
				x: newx,
				y: newy
			};
		}
	});
	c_wait(110);
	c_var_instance(flowery_marker, "image_index", 1);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* Haha^1, hey^1, Gorey^1, look^1! This one looks like you!/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_147_0");
	c_talk_wait();
	c_var_instance(asgore_marker, "image_index", 1);
	c_speaker("asgore");
	c_msgsetloc(0, "\\E0* Ha ha^1! It does!/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_154_0");
	c_talk_wait();
	c_var_instance(asgore_marker, "image_index", 13);
	c_var_instance(flowery_marker, "image_index", 0);
	c_wait(15);
	c_var_lerp_to_instance(asgore_marker, "image_index", 17, 20);
	c_wait(20);
	c_wait(20);
	c_speaker("asgore");
	c_msgsetloc(0, "\\EX* And most of the other ones^1, look like you./%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_191_0");
	c_talk_wait();
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* ..^1. man^1, talk about great memories with my bestfriend./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_196_0");
	c_msgcmd("var", flowery_marker, "image_index", 8);
	c_facenext("asgore", "X");
	c_msgnextloc("\\EX* Yes..^1. it's certainly been^1, unforgettable!/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_199_0");
	c_msgcmd("var", asgore_marker, "image_index", 2);
	c_msgnextloc("\\E2* Just..^1. hmm./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_201_0");
	c_msgcmd("var", asgore_marker, "image_index", 6);
	c_facenext("flowery", "7");
	c_msgnextloc("\\E7* What^1, something bothering you^1, big guy?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_204_0");
	c_msgcmd("var", flowery_marker, "image_index", 2);
	c_facenext("asgore", "2");
	c_msgnextloc("\\E2* ..^1. Flowery.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_207_0");
	c_msgcmd("var", asgore_marker, "image_index", 5);
	c_msgnextloc("\\E9* Would you mind if we looked around..^1. somewhere else?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_210_0");
	c_msgcmd("var", asgore_marker, "image_index", 7);
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0* Haha^1, are you talking Diner?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_214_0");
	c_msgcmd("var", flowery_marker, "image_index", 0);
	c_facenext("asgore", "9");
	c_msgnextloc("\\E9* Well^1, no^1. Listen./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_217_0");
	c_msgcmd("var", asgore_marker, "image_index", 6);
	c_msgnextloc("\\E2* This may be a strange question^1, but.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_220_0");
	c_msgnextloc("\\E9* ..^1. have you seen anything around^1, resembling^1.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_221_0");
	c_msgnextloc("\\E2* ..^1. oh^1, I don't know./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_223_0");
	c_msgcmd("var", asgore_marker, "image_index", 7);
	c_msgnextloc("\\Eb* ..^1. a black river^1, rising out of the ground?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_225_0");
	c_msgcmd("var", asgore_marker, "image_index", 8);
	c_facenext("flowery", "A");
	c_msgnextloc("\\EA* .../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_229_0");
	c_msgcmd("var", flowery_marker, "image_index", 3);
	c_facenext("asgore", "7");
	c_msgnextloc("\\E7* I mean^1, it is a bit of an absurd question.../%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_232_0");
	c_msgcmd("var", asgore_marker, "image_index", 9);
	c_talk_wait();
	c_wait(10);
	c_var_instance(flowery_marker, "image_index", 0);
	c_wait(10);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_shrug_spin);
	c_customfunc(function() {
		with (flowery_marker)
			scr_afterimager(8, 2, true);
	});
	c_sndplay(snd_spearappear);
	var _jumptime = 30;
	var _jumpspd = 13;
	var _grav = _jumpspd / (_jumptime / 2);
	c_var_instance(flowery_marker, "x", flowery_marker.xstart + 30);
	c_var_lerp_to_instance(flowery_marker, "x", flowery_marker.xstart, _jumptime - 2);
	c_var_instance(flowery_marker, "vspeed", -_jumpspd);
	c_var_instance(flowery_marker, "gravity", _grav);
	c_var_lerp_instance(flowery_marker, "image_index", 0, 12, _jumptime - 4);
	c_wait(_jumptime - 3);
	c_var_instance(flowery_marker, "sprite_index", spr_flowery_sitting);
	c_var_instance(flowery_marker, "image_index", 6);
	c_wait(2);
	c_snd_play(snd_noise);
	c_var_instance(flowery_marker, "vspeed", 0);
	c_var_instance(flowery_marker, "gravity", 0);
	c_var_instance(asgore_marker, "image_index", 11);
	c_wait(4);
	c_speaker("flowery");
	c_msgsetloc(0, "\\EB* ..^1. heh^1. Look if it's a dream of yours^1, Gorey./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_277_0");
	c_msgnextloc("\\E3* How 'bout it^1? Tonight./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_278_0");
	c_msgnextloc("\\E6* How would you like to see..^1. a \"Dark Fountain\"?/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_279_0");
	c_talk_wait();
	c_speaker("asgore");
	c_msgsetloc(0, "\\EF* Haha^1, I think I would be.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_285_0");
	c_msgcmd("var", asgore_marker, "image_index", 8);
	c_msgnextloc("\\Eb* Very^1, very interested./%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_287_0");
	c_msgcmd("var", asgore_marker, "image_index", 12);
	c_talk_wait();
	var _krmarker = scr_heromarker("kr", "cutscene");
	var _ramarker = scr_heromarker("ra", "cutscene");
	var _sumarker = scr_heromarker("su", "cutscene");
	c_sel_facing(kr, "u");
	c_setxy(_krmarker[0], _krmarker[1]);
	c_sel_facing(su, "u");
	c_setxy(_sumarker[0], _sumarker[1]);
	c_sel_facing(ra, "u");
	c_setxy(_ramarker[0], _ramarker[1]);
	c_pan_fancy(cam_pos.x, room_height - 480, 110, {
		doround: true,

		func: function(arg0, arg1, arg2, arg3, arg4) {
			var _eased = ease_inout_quart(arg3, 0, 1, arg4);
			var newx = lerp(arg0.x, arg1, _eased);
			var newy = lerp(arg0.y, arg2, _eased);
			return {
				x: newx,
				y: newy
			};
		}
	});
	c_wait(110);
	c_speaker("susie");
	c_msgsetloc(0, "\\E5* Damnit..^1. what's that college jerk doing telling him that!?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_319_0");

	if (global.flag[1311] == 1) {
		c_facenext("ralsei", "M");
		c_msgnextloc("\\EM* Guess they never taught him how to \"shut up\" in \"college\"?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_321_0");
	} else {
		c_facenext("ralsei", "K");
		c_msgnextloc("\\EK* Guess they never taught him how to \"shut up\" in \"college\"?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_327_0");
	}

	c_facenext("susie", "C");
	c_msgnextloc("\\EC* .../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_323_0");
	c_sel(su);
	c_spritenext(3205);
	c_msgcmd("addxy", 4, 0);

	if (global.flag[1311] == 1) {
		c_facenext("ralsei", "2");
		c_msgnextloc("\\E2* I mean.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_328_0");
	} else {
		c_facenext("ralsei", "D");
		c_msgnextloc("\\ED* I mean.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_339_0");
	}

	c_sel(ra);
	c_spritenext(global.flag[24] ? 524 : 1073);

	if (scr_flag_get(24) == 0) {
		c_facenext("susie", "I");
		c_msgnextloc("\\EI* Anyway^1, any fast ideas how we can get up there!?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_332_0");
		c_sel(su);
		c_msgcmd("addxy", -4, 0);
		c_spritenext(608);
		c_facenext("ralsei", "A");
		c_msgnextloc("\\EA* Right^1! Um^1, perhaps we can use our..^1. climbing ability!?/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_337_0");
		c_sel(ra);
		c_spritenext(global.flag[24] ? 536 : 1067);
	} else {
		c_facenext("susie", "J");
		c_msgnextloc("\\EJ* Kris^1! C'mon^1! Let's go up there after them!/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_350_0");
		c_sel(su);
		c_msgcmd("addxy", -4, 0);
		c_spritenext(608);
		c_sel(ra);
		c_spritenext(global.flag[24] ? 536 : 1067);

		with (obj_climbstartertrig) {
			if (y > 5000) {
				var _replacementTrigger = instance_create_depth(x, y, 0, obj_custom_interactable_solid);
				_replacementTrigger.image_xscale = sprite_width;
				_replacementTrigger.image_yscale = sprite_height;
				_replacementTrigger.checkcount = 0;

				var _checkFunc = function() {
					myinteract = 3;
					global.interact = 1;

					if (checkcount == 0) {
						scr_speaker("susie");
						msgsetloc(0, "\\EK* (I meant by jumping^1, dumbass.)/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_374_0");
					} else {
						scr_speaker("susie");
						msgsetloc(0, "\\E5* (Stop pawing at the vine^1! We aren't using it!)/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_379_0");
						msgnextloc("\\EK* (There's a^1, y'know^1, thing in the next room!)/%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_380_0");
					}

					mydialoguer = instance_create(0, 0, obj_dialoguer);
					checkcount++;
				};

				_replacementTrigger.trigger_event = method(_replacementTrigger.id, _checkFunc);
				instance_destroy();
			}
		}
	}

	c_talk_wait();
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 4 && !i_ex(obj_cutscene_master)) {
	for (var i = 0; i < ds_list_size(thingstohide); i++)
		ds_list_find_value(thingstohide, i).visible = true;

	with (asgore_marker)
		instance_destroy();

	with (flowery_marker)
		instance_destroy();

	layer_set_visible("CUTSCENE_SCENERY", false);
	ds_list_destroy(thingstohide);
	global.interact = 0;
	global.facing = 0;
	scr_flag_set(1819, 1);
	scr_flag_set(1889, 1);

	if (scr_flag_get(24) != 0)
		scr_flag_set(1889, 2);

	con = 0;
}

scr_get_plat_followers();

if (platremindercon == 1) {
	platremindertimer++;

	if (platremindertimer == 150) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EJ* (Kris^1, remember that you can ACT by pressing ~1.)", scr_get_input_name(6), (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_finalplatforming_slash_Step_0_gml_446_0");
		actdialoguer = d_make_plat(0, 10, [-1]);
	}
}

if (i_ex(obj_plat_player) && obj_plat_player.targetmode) {
	if (i_ex(actdialoguer))
		instance_destroy(actdialoguer);

	platremindercon = 2;
}

if (con == 11) {
	con = 12;
	alarm[0] = 1;
	snd_pitch_time(global.currentsong[1], 0.3, 160);
	snd_volume(global.currentsong[1], 0, 220);
	global.interact = 1;
	global.facing = 0;
	obj_climb_kris.input_locked = true;
	obj_climb_kris.camera = false;
}

if (con == 13) {
	con = 14;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_wait(80);
	c_speaker("susie");
	c_msgsetloc(0, "\\EB* Nah^1. Climbing ain't it^1, dude./", "obj_dw_garden_finalplatforming_slash_Step_0_gml_480_0");
	c_facenext("ralsei", "J");
	c_msgnextloc("\\EJ* M-Maybe if we all stretched a little bit?/", "obj_dw_garden_finalplatforming_slash_Step_0_gml_482_0");
	c_facenext("susie", "B");
	c_msgnextloc("\\EB* .../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_484_0");
	c_facenext("ralsei", "D");
	c_msgnextloc("\\ED* OK^1, fine./%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_486_0");
	c_talk_wait();
	c_customfunc(function() {
		with (obj_climb_kris)
			forceclimb = 2;
	}, []);
	c_wait(120);
	c_customfunc(function() {
		with (obj_climb_kris)
			instance_destroy();

		with (obj_climb_susie)
			instance_destroy();

		with (obj_mainchara) {
			cutscene = false;
			freeze = false;
		}
	}, []);
	var krmarker = scr_heromarker("kr", "climbcut");
	var ramarker = scr_heromarker("ra", "climbcut");
	var sumarker = scr_heromarker("su", "climbcut");
	c_sel(kr);
	c_setxy(krmarker[0], krmarker[1]);
	c_facing("u");
	c_sel(ra);
	c_setxy(ramarker[0], ramarker[1]);
	c_facing("u");
	c_sel(su);
	c_setxy(sumarker[0], sumarker[1]);
	c_facing("u");
	c_pannable(1);
	c_panobj(kr_actor, 60);
	c_wait(60);
	c_mus("piano_ambience.ogg");
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E4* There must be some way we can get up there.../", "obj_dw_garden_finalplatforming_slash_Step_0_gml_524_0");
	c_facenext("susie", "0");
	c_msgnextloc("\\E0* Guess we should take a look./%", "obj_dw_garden_finalplatforming_slash_Step_0_gml_526_0");
	c_talk();
	c_wait_talk();
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 14 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	obj_mainchara.climb_with_caterpillars = false;
	scr_flag_set(1889, 2);
	con = 0;
}

if (!susietalked && i_ex(obj_climb_susie)) {
	susietalked = true;

	with (obj_climb_susie) {
		if (!collision_rectangle(x - 1, y - 10, x + 1, y - 10, obj_solidenemy, false, false)) {
			other.susietalked = false;
			break;
		}
	}

	if (susietalked) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E5* Stop messing around^1, idiot!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_finalplatforming_slash_Step_0_gml_559_0");
		d_make_plat(0, 10);
	}
}

if (i_ex(obj_plat_player)) {
	if (obj_plat_player.y < music_switch_y) {
		if (music_state == 0) {
			music_state = 1;
			snd_free(global.currentsong[0]);
			global.currentsong[0] = snd_init("cliff_jump_ambience.ogg");
			global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
		}

		snd_volume(global.currentsong[1], clamp01(inverselerp(music_switch_y, music_top_y, obj_plat_player.y)), 0);
	} else {
		if (music_state == 1) {
			music_state = 0;
			snd_free(global.currentsong[0]);
			global.currentsong[0] = snd_init("piano_ambience.ogg");
			global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
		}

		snd_volume(global.currentsong[1], clamp01(inverselerp(music_switch_y, music_bottom_y, obj_plat_player.y)), 0);
	}
}

if (music_state == 1) {
	with (obj_leafpetals) {
		if (wind_direction >= 195)
			wind_direction -= 0.2;

		if (wind_speed <= 450)
			wind_speed += 0.6;
	}

	with (obj_cliff_wind_animator)
		speed_up = true;
} else {
	with (obj_leafpetals) {
		if (wind_direction < 265)
			wind_direction += 0.2;

		if (wind_speed > 16)
			wind_speed -= 0.6;
	}

	with (obj_cliff_wind_animator)
		speed_up = false;
}

if (i_ex(obj_mainchara) && obj_mainchara.y < 4000)
	obj_mainchara.climb_with_caterpillars = false;

if (i_ex(obj_climb_kris) && obj_climb_kris.y < 4000)
	obj_climb_kris.input_locked = false;
