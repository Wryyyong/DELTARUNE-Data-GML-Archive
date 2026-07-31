if (random(1) < petalwinds) {
	var _rando = random_range(-320, 320);
	make_petal(camerax() + 640 + _rando, (cameray() + 480) - _rando, petalwindspeed - random(9));
}

if (!init) {
	init = 1;

	if (global.plot < 295) {
		with (obj_platswap_statue) {
			visible = 0;
			x -= 10000;
		}
	}

	with (obj_plat_asset) {
		if (sprite_index == spr_dw_aqualamp_light) {
			image_speed = 0;
			image_index = 0;
		}
	}
}

if (con == 0) {
	con = 1;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
	wings_1 = -4;
	wings_2 = -4;
	wings_3 = -4;

	with (obj_genmarker) {
		if (extflag == "wing1")
			other.wings_1 = scr_dark_marker(x, y + 40, spr_platswap_statue_wings);

		if (extflag == "wing2")
			other.wings_2 = scr_dark_marker(x, y + 40, spr_platswap_statue_wings);

		if (extflag == "wing3")
			other.wings_3 = scr_dark_marker(x, y + 40, spr_platswap_statue_wings);
	}
}

if (con == 2) {
	con = 3;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(0, 188, 30);
	c_sel(kr);
	c_walkdirect(krpos[0].x, krpos[0].y, 30);
	c_sel(su);
	c_walkdirect(supos[0].x, supos[0].y, 30);
	c_sel(ra);
	c_walkdirect(rapos[0].x, rapos[0].y, 30);
	c_wait(31);
	c_sel(kr);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ed* This must be..^1. the feather that girl was talking about./%", "obj_dw_garden_aquashrine_slash_Step_0_gml_85_0");
	c_talk();
	c_wait_talk();
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\E0* Huh^1. Doesn't look that special.../%", "obj_dw_garden_aquashrine_slash_Step_0_gml_91_0");
	c_talk();
	c_wait_talk();
	c_wait(15);
	c_sel(kr);
	c_walkdirect(krpos[0].x, krpos[0].y - 30, 15);
	c_wait(35);
	c_facing("d");
	c_sprite(spr_kris_lift);
	c_customfunc(function() {
		scr_flag_set(24, 1);

		with (obj_platformfeather)
			instance_destroy();

		feathermarker.depth = kr_actor.depth - 100;
		feathermarker.visible = true;
		feathermarker.x = scr_spritecenter_x(kr_actor) - 12;
		feathermarker.y = krpos[0].y - 30;
		featherglow.x = feathermarker.x;
		featherglow.y = krpos[0].y - 50;

		if (!scr_keyitemcheck(25))
			scr_keyitemget(25);
	});
	c_var_lerp_instance(feathermarker, "y", krpos[0].y - 30, krpos[0].y - 50, 30, 2, "out");
	c_sound_play(snd_feather_get);
	c_mus2("volume", 0, 30);
	c_wait(30);
	c_speaker("none");
	c_msgsetloc(0, "* (You got the PETAL FEATHER!)/%", "obj_dw_garden_aquashrine_slash_Step_0_gml_125_0");
	c_talk();
	c_wait_talk();
	c_sound_play_x(snd_titan_wingshut, 1, 1.2);
	c_var_lerp_instance(featherglow, "image_alpha", 0, 1, 15);
	c_var_lerp_instance(477, "roofglow", 0, 3, 25);
	c_var_lerp_instance(wings_3, "image_index", 0, 13, 35);
	c_wait(30);
	c_sel(su);
	c_sound_play_x(snd_titan_wingshut, 1, 1.2);
	c_sprite(spr_susie_surprised_down_left);
	c_customfunc(function() {
		with (obj_plat_asset) {
			if (sprite_index == spr_dw_aqualamp_light && x < (room_width / 2))
				scr_lerpvar_instance(id, "image_index", 0, 3, 20);
		}
	});
	c_var_lerp_instance(wings_1, "image_index", 0, 13, 35);
	c_wait(30);
	c_sel(ra);
	c_sound_play_x(snd_titan_wingshut, 1, 1.2);
	c_sprite(spr_ralsei_hat_surprised_downright);
	c_customfunc(function() {
		with (obj_plat_asset) {
			if (sprite_index == spr_dw_aqualamp_light && x > (room_width / 2))
				scr_lerpvar_instance(id, "image_index", 0, 3, 20);
		}
	});
	c_var_lerp_instance(wings_2, "image_index", 0, 13, 35);
	c_wait(20);
	c_customfunc(function(arg0) {
		var cl = instance_create(arg0.x - 100, arg0.y - 100, obj_plat_cam_nudgezone);
		cl.nudgey = -80;
		cl.image_xscale = 20;
		cl.image_yscale = 20;
	}, kr_actor);
	c_wait(30);
	c_sound_play(snd_feather_get_secondpart);
	c_customfunc(function() {
		sound_volume(wind_sound, 0.1, 25);

		with (obj_grassanim_new) {
			anim_length = 4;
			scr_lerpvar("anim_speed", 0.2, 0.8, 15);
		}
	});
	c_var_instance(id, "petalwinds", 1);
	c_var_lerp_instance(id, "petalwindspeed", petalwindspeedmin, petalwindspeedmax, 35);
	c_wait(35);
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(function() {
		with (featherglow) {
		}

		with (obj_platswap) {
			transition_timemax = 140;
			event_user(0);

			with (obj_platswap_prop)
				depth_type = 1;
		}

		with (obj_plat_camera) {
			lerptimemax = 140;
			nudgey = -80;
			scr_delay_var("lerptimemax", 15, 140);
		}

		with (obj_plat_cam_nudgezone) {
			scr_lerpvar("nudgey", nudgey, 0, 140, 1, "out");
			scr_doom(self, 140);
		}
	});
	c_var_instance(hat, "visible", true);
	c_var_instance(hat, "x", rapos[0].x);
	c_var_instance(hat, "y", rapos[0].y);
	c_var_instance(hat, "gravity", -0.1);
	c_var_instance(hat, "hspeed", -3);
	c_var_instance(hat, "friction", -0.02);
	c_lerp_var_instance(featherglow, "image_alpha", 1, 0, 30);
	c_lerp_var_instance(feathermarker, "image_alpha", 1, 0, 30);
	c_wait(100);
	c_var_lerp_instance(id, "petalwinds", 1, 0, 20);
	c_lerp_var_instance(819, "anim_speed", 0.8, 0.2, 20);
	c_customfunc(function() {
		sound_volume(wind_sound, 0, 25);

		with (obj_grassanim_new) {
			anim_length = 9;
			anim_speed = 0.2;
		}
	});
	c_sel(kr);
	c_facing("d");
	c_mus2("volume", 1, 30);
	c_wait(80);
	c_pannable(0);
	c_terminatekillactors();
}

if (con == 3 && !i_ex(obj_cutscene_master)) {
	scr_flag_set(1311, 0);

	with (obj_plat_follower) {
		if (name == "ralsei")
			get_preset(2);
	}

	global.interact = 0;
	global.facing = 0;
	platcon = 1;
	con = -99;
}

if (platcon > 0 && !global.pause_plat && i_ex(obj_plat_player)) {
	scr_get_plat_followers();

	if (plat_susie == -4 || plat_ralsei == -4)
		exit;

	plattimer++;
	plat_susie.important = true;
	plat_ralsei.important = true;

	if (platcon == 1) {
		if (plattimer < 5) {
			plat_susie.caterpillarmode = 0;
			plat_ralsei.caterpillarmode = 0;
			plat_susie.state = 1;
			plat_ralsei.state = 1;
			platmemory = [obj_plat_player.x, obj_plat_player.y];
		}

		if (plattimer == 15) {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E6* I feel..^1. light?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_423_0");
			d_make_plat(0, 1);
		}

		if (plattimer == 255) {
			scr_speaker("ralsei");
			msgsetsubloc(0, "\\Ed* Should we try..^1. going back down?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_430_0");
			d_make_plat(0, 1);
		}

		if (plattimer >= 15 && (platmemory[0] != obj_plat_player.x || platmemory[1] != obj_plat_player.y)) {
			platcon = 2;
			plattimer = 0;
		}
	} else if (platcon == 2) {
		if (!obj_plat_player.grounded) {
			if (obj_plat_player.jumping)
				platcon = 5;
			else if (obj_plat_player.y >= 800)
				platcon = 3;

			plattimer = 0;
		}
	} else if (platcon == 3) {
		if (d_plat_exists(0) && plattimer <= 1)
			plattimer = -30;

		if (plattimer < 0) {
			if (obj_plat_player.jumping)
				platcon = 5;
		}

		if (plattimer == 1) {
			scr_speaker("susie");
			msgsetsubloc(0, "\\EZ* H-hey^1! Kris!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_464_0");
			d_make_plat(0, 2);
			platcon = 4;
			plattimer = 0;
		}
	} else if (platcon == 4) {
		if (obj_plat_player.jumping) {
			platcon = 5;
			plattimer = 0;

			with (plat_susie)
				restore_animation();

			with (plat_ralsei)
				restore_animation();
		} else if (obj_plat_player.grounded) {
			platcon = 4.1;
			plat_susie.state = 1;
			plat_susie.followtarget = "sumove1";
		}
	} else if (platcon == 4.1) {
		if (plat_susie.grounded && plat_susie.y >= 800) {
			plat_ralsei.state = 1;
			plat_ralsei.followtarget = "ramove1";
			plat_susie.state = 0;
			platcon = 4.2;
			plattimer = 0;
		}

		if (obj_plat_player.jumping) {
			platcon = 5;
			plattimer = 0;
		}
	} else if (platcon == 4.2) {
		if (plattimer == 15) {
			plat_susie.state = 1;
			plat_susie.followtarget = "__nothing";
			scr_speaker("susie");
			msgsetsubloc(0, "\\EE* Huh^1, it's safe...?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_498_0");
			d_make_plat(0, 2);
		}

		if (plat_ralsei.followtarget == "ramove1" && plat_ralsei.grounded && plat_ralsei.y >= 800)
			plat_ralsei.state = 0;

		if (plat_ralsei.state == 0 && plat_ralsei.y >= 1060) {
			plat_ralsei.state = 1;
			plat_ralsei.followtarget = "__nothing";
		}

		if (obj_plat_player.jumping) {
			platcon = 5;
			plattimer = 0;
		}
	} else if (platcon == 5) {
		if ((d_plat_exists(0) || plat_susie.grounded == false) && plattimer < 5) {
			plattimer = -30;

			if (scr_onscreen(plat_susie))
				plat_susie.followtarget = "__nothing";

			if (scr_onscreen(plat_susie))
				plat_ralsei.followtarget = "__nothing";
		}

		if (plattimer == 5) {
			plat_susie.force_animation(3009);
			plat_ralsei.force_animation(643);
			scr_speaker("susie");
			msgsetsubloc(0, "\\E7* Damn^1, Kris's got ups!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_532_0");
			d_make_plat(0, 3);
		}

		if (plattimer == 60) {
			plat_susie.restore_animation();
			plat_ralsei.restore_animation();
			sujumping = true;
		}

		if (plattimer == 150) {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E9* Ralsei^1, c'mon!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_544_0");
			d_make_plat(0, 3);
			plat_ralsei.force_animation(643, 25);
		}

		if (plattimer == 175) {
			rajumping = true;
			plat_ralsei.followtarget = "sumove2";
		}

		if (plattimer == 300) {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E7* Dude^1, this is sick^1! It's like moon shoes!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_557_0");
			scr_anyface_next("ralsei", "J");
			msgnextsubloc("\\EJ* What are moon shoes?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_559_0");
			scr_anyface_next("susie", "7");
			msgnextsubloc("\\E7* They're crazy shoes that make you sprain your ankle!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_561_0");
			scr_anyface_next("ralsei", "U");
			msgnextsubloc("\\EU* It's..^1. it's like that!?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_563_0");
			d_make_plat(0, 3);
		}

		if (plattimer == 1040) {
			with (obj_plat_movemarker) {
				if (extflag == "sumove3")
					next_extflag = "sumove4";

				if (extflag == "ramove3")
					next_extflag = "ramove4";

				if (extflag == "sumove6")
					next_extflag = "sumove4";

				if (extflag == "ramove6")
					next_extflag = "ramove4";
			}
		}

		if (plattimer >= 1140 && plat_susie.hspeed == 0 && plat_ralsei.hspeed == 0) {
			scr_speaker("susie");
			msgsetsubloc(0, "\\E0* Okay^1, let's go already^1. Next room.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquashrine_slash_Step_0_gml_579_0");
			d_make_plat(0, 3);
			sujumping = false;
			rajumping = false;
			plat_susie.followtarget = "__nothing";
			plat_ralsei.followtarget = "__nothing";
			ra_face_player = 1;
			su_face_player = 1;
			platcon = 6;
			plattimer = 0;
		}
	} else if (platcon == 6) {
		if (plattimer == 120) {
			platcon = 7;
			plat_susie.followtarget = "_offscreen";
			su_face_player = 0;
		}
	}

	if (sujumping) {
		plat_susie.state = 1;

		if (plat_susie.y < 800)
			plat_susie.followtarget = "sumove1";
		else if (plat_susie.followtarget == "sumove1" || plat_susie.followtarget == "__nothing")
			plat_susie.followtarget = "sumove2";
	}

	if (rajumping) {
		plat_ralsei.state = 1;

		if (plat_ralsei.y < 800)
			plat_ralsei.followtarget = "ramove1";
		else if (plat_ralsei.followtarget == "ramove1" || plat_ralsei.followtarget == "__nothing")
			plat_ralsei.followtarget = "ramove2";
	}

	if (su_face_player && plat_susie.followtarget == "__nothing") {
		if (obj_plat_player.x > plat_susie.x)
			plat_susie.image_xscale = 2;
		else
			plat_susie.image_xscale = -2;
	}

	if (ra_face_player && plat_ralsei.followtarget == "__nothing") {
		if (obj_plat_player.x > plat_ralsei.x)
			plat_ralsei.image_xscale = 2;
		else
			plat_ralsei.image_xscale = -2;
	}
}
