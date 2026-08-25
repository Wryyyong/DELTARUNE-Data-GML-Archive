if (!init) {
	init = 1;

	if (cutscenecon == -1) {
		with (obj_plat_cam_clampzone) {
			if (extflag == "prescene")
				instance_destroy();
		}
	} else if (global.plot < 310 || combat_con > 0) {
		with (obj_plat_combatstarter)
			visible = 0;
	}
}

if (global.plot >= 310 && combat_con > 0) {
	if (vinestate == 0) {
		if (scr_trigcheck_ext("vinebottom", 910)) {
			with (obj_plat_vinehook) {
				if (vine_loops == 5) {
					y_offset_target = 1;
					y_offset = 680;
					other.vinestate = 1;
				}
			}
		}
	} else if (vinestate == 1) {
		with (obj_plat_vinehook) {
			if (vine_loops == 5) {
				if (hook.ralsei_ready) {
					var is_standing = false;

					with (obj_plat_follower) {
						if (scr_plat_standing_on("kr", platform)) {
							is_standing = true;
							break;
						}
					}

					if (is_standing) {
						y_offset_target = 0;
						other.vinestate = 0;
					}
				}
			}
		}

		if (scr_trigcheck_ext("vinetop", 910) || !instance_exists(obj_plat_player)) {
			with (obj_plat_vinehook) {
				if (vine_loops == 5) {
					y_offset_target = 0;
					other.vinestate = 0;
				}
			}
		}
	}
}

if (i_ex(obj_plat_player)) {
	if (!global.pause_plat && global.interact == 0 && cutscenecon == 0 && con == 0 && scr_trigcheck_ext("cut1", 910)) {
		con = 1;

		with (obj_plat_block) {
			if (extflag == "cutscene")
				x = -400;
		}

		prevtrackpos = audio_sound_get_track_position(global.currentsong[1]);

		with (obj_plat_follower)
			drop_off_platform_mode(true);
	}

	if (con == 1) {
		snd_volume(global.currentsong[1], 0, 30);
		show_debug_message_concat("cutscene started");
		con = 1.5;
		scr_delay_var("con", 2, 1);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		scr_get_plat_followers();
		cutscene_master = scr_cutscene_make();
		c_plat_prepare_followers();
		scr_miniface_init_flowers();
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		st = scr_setup_plat_actor(npc_seth, "seth");
		npc_seth.image_xscale = 2;
		npc_seth.physics = false;
		npc_aqua.jumpheight = 14;
		c_plat_action(npc_aqua, npc_aqua.force_jump);
		c_sel(aq);
		c_sprite(spr_enemy_aqua_spin);
		c_sel(st);
		c_image_speed(0);
		c_wait(30);
		var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
		var startcamx = camerax();
		var startcamy = cameray();
		var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, 14);
		c_pannable(true);
		c_pan(cam.x, cam.y, camtime);
		c_wait(camtime);
		c_wait(30);
		c_mus("free");
		c_customfunc(scr_musicer, "meeting_flower.ogg");
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* What are we doing^1? Keeping an eye~2out for..^1. who?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_91_0");
		c_talk_wait();
		c_plat_stop_action(npc_aqua);
		c_sel(aq);
		c_sprite(spr_enemy_aqua_unamused);
		c_flip("x");
		c_image_speed(0);
		c_wait(30);
		c_sprite(spr_aqua_eye_reveal);
		c_imageindex(0);
		c_wait(22);
		c_imageindex(1);
		c_wait(8);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* ..^1. how many eyes do humans have~2again?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_107_0");
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* Ugh..^1. this is the last time I'm~2going to repeat this^1, OK^1, AQUA?/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_109_0");
		c_msgfunc(function(arg0) {
			with (obj_plat_cam_clampzone) {
				if (extflag == "prescene")
					instance_destroy();
			}

			with (arg0) {
				turn(true);
				force_animation(90);
				image_speed = 0;
				scr_shakeobj();
			}
		}, npc_seth);
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Aqua^1? Who's Aqua?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_122_0");
		c_sel(aq);
		c_spritenext(7709);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* That's YOU^1! You're \"aqua\"-colored^1,~2so.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_128_0");
		c_sel(st);
		c_spritenext(7304, 0, 0);
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Wrong^1! I'm \"Blue!\"/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_134_0");
		c_sel(aq);
		c_spritenext(2815);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* No^1, no^1, there's already a \"Blue,^1\"~2remember?/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_140_0");
		c_sel(st);
		c_spritenext(6736);
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Huh?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_146_0");
		c_sel(aq);
		c_spritenext(5805);
		npc_aqua.bouncestarty = npc_aqua.y;
		npc_aqua.bouncedir = -1;
		npc_aqua.finishcon = 0;
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* No fair^1, I want to be \"Blue!!\"~2Purple^1, I want to be \"Blue!\"/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_157_0");
		c_sel(aq);
		c_msgvar("image_xscale", -2);
		c_spritenext(1842);
		c_msgfunc(function(arg0) {
			with (arg0) {
				custom_behaviour(function() {
					hspeed = 3 * bouncedir;
					var _truejumpheight = 60;
					var _jumppercent = abs(y - bouncestarty) / _truejumpheight;

					if (grounded) {
						if (finishcon < 2) {
							vspeed = -sqrt(2 * _truejumpheight * entity_gravity);
							y -= 1;
							air_decel = 1;
							ground_decel = 1;
							bouncedir *= -1;

							if (bouncedir == 1)
								sprite_image_index = 2;

							if (bouncedir == -1)
								sprite_image_index = 6;

							image_speed = 0.2;

							if (finishcon == 1 && bouncedir == 1) {
								finishcon = 2;
								image_speed = 0;
							}
						} else {
							finishcon = 3;
						}
					}
				});
			}
		}, npc_aqua);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* I told you^1, I'm not \"Purple!\"~2My NAME..^1. is \"Seth\"!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_195_0");
		c_sel(st);
		c_spritenext(90);
		c_talk_wait();
		c_var_instance(npc_aqua, "finishcon", 1);
		c_wait_if(npc_aqua, "finishcon", "=", 3);
		c_plat_action(npc_aqua, undefined);
		c_sel(aq);
		c_imageindex(1);
		c_image_speed(0);
		c_sel(ra);
		var ra_actor_anchor = scr_genmarker("ra_actor_y");
		c_setxy(ra_actor_anchor.x - 50, ra_actor_anchor.y);

		if (su_actor.x < ra_actor_anchor.x) {
			c_sel(su);
			c_setxy(ra_actor_anchor.x, ra_actor_anchor.y);
		}

		c_plat_stop_animation(ra_actor);
		c_wait(15);
		c_var_instance(npc_aqua, "image_xscale", 2);
		c_sel_sprite(aq, 5805);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* \"Seth\"? ..^1. what color is that?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_227_0");
		c_talk_wait();
		c_sel_sprite(st, 7304);
		c_wait(3);
		c_imageindex(1);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* REAL humans aren't called colors!^1!~2They have..^1. names!!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_235_0");
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Uuuuuuu!^1! I get it!^1! I get it!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_239_0");
		c_sel(aq);
		c_spritenext(2815, 0, 0.25);
		c_talk_wait();
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* \"Seth!\" I wanna be \"Seth\" too!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_246_0");
		npc_aqua.bouncecount = 0;
		npc_aqua.finishcon2 = 0;
		c_var_instance(npc_aqua, "bouncedir", -1);

		aqua_bounce2 = function() {
			hspeed = 4 * bouncedir;
			var _truejumpheight = 110;
			var _jumppercent = abs(y - bouncestarty) / _truejumpheight;

			if (grounded) {
				vspeed = -sqrt(2 * _truejumpheight * entity_gravity);
				y -= 1;
				bouncecount++;

				if (bouncecount > 3)
					bouncedir *= -1;

				if (finishcon2 == 1)
					bouncedir = -1;
			}
		};

		c_plat_turn(npc_aqua);
		c_plat_action(npc_aqua, method(npc_aqua, aqua_bounce2));
		c_sel_sprite(aq, 3476);
		c_sel_sprite(st, 90);
		c_shakeobj();
		c_talk();
		c_wait_talk();

		seth_flip = function() {
			if (npc_aqua.x > npc_seth.x)
				npc_seth.image_xscale = -2;
			else
				npc_seth.image_xscale = 2;
		};

		c_plat_action(npc_seth, seth_flip);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* No!^1! You can't be Seth!!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_282_0");
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Seth!^1! Seth!^1! Call me Seth!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_284_0");
		c_talk();
		c_wait_box(2);
		c_var_instance(npc_aqua, "finishcon2", 1);
		c_var_instance(npc_seth, "can_jump", 0);
		c_wait_talk();
		c_wait_if(npc_aqua, "x", "<", npc_seth.x - 100);
		c_plat_stop_action(npc_seth);
		c_var_instance(npc_seth, "image_xscale", 2);
		c_sel_sprite(st, 4543);
		c_plat_moveto(npc_seth, "cut1st");
		c_plat_goal_reached(npc_seth);
		c_var_instance(npc_seth, "physics", false);
		c_sprite(spr_seth_walk_left_fall);
		c_snd_play(snd_wing);
		c_imageindex(0);
		c_imagespeed(0.25);
		c_addxy(-46, 9);
		c_wait(14);
		c_snd_play(snd_bump);
		c_wait(4);
		c_sprite(spr_seth_exhausted);
		c_addxy(-18, 0);
		c_wait(10);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* W..^1. WAIT A SECOND!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_315_0");
		c_talk_wait();
		c_sel_sprite(st, 4792);
		c_imageindex(0);
		c_imagespeed(0.25);
		c_wait(20);
		c_sel_sprite(st, 4543);
		c_var_instance(npc_seth, "image_xscale", 2);
		c_addxy(-5, -10);
		c_var_instance(npc_seth, "physics", true);
		c_plat_moveto(npc_seth, "cut1st", -300);
		c_mus2("volume", 0, 40);
		c_wait(40);
		c_panobj(kr_actor, camtime);
		c_mus("free");
		c_mus2("initloop", "cliff.ogg");
		c_mus2("volume", 0, 1);
		c_customfunc(function(arg0) {
			snd_volume(global.currentsong[1], 1, 30);
			audio_sound_set_track_position(global.currentsong[1], arg0);
		}, prevtrackpos);
		c_wait(camtime);
		c_pannable(false);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	}

	if (con == 2 && !i_ex(obj_cutscene_master)) {
		with (obj_plat_block) {
			if (extflag == "cutscene")
				x = xstart;
		}

		global.plot = 310;
		global.interact = 0;
		global.facing = 0;
		show_debug_message_concat("cutscene over");
		con = 3;

		with (obj_plat_combatstarter)
			visible = 1;

		post_cutscene_talking_con = 1;
	}
}

combat_con = scr_get_bitmask_value(global.flag[room_state_flag], combat_flagbit, 2);
scr_get_plat_followers();

if (i_ex(ambient_writer)) {
	if (i_ex(obj_plat_barrier) || instance_exists(obj_cutscene_master))
		ambient_writer.paused = true;
	else
		ambient_writer.paused = false;
}

if (plat_ralsei == -4)
	exit;

if (post_cutscene_talking_con > 0) {
	post_cutscene_talking_timer++;

	if (post_cutscene_talking_con == 1 && post_cutscene_talking_timer == 60) {
		post_cutscene_talking_con = 2;
		scr_speaker("susie");
		msgsetsubloc(0, "\\ED* Didn't think those guys were human^1, but...", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_377_0");
		msgnextsubloc("\\E0* Ralsei^1, what are they?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_378_0");
		scr_anyface_next("ralsei", "A");
		msgnextsubloc("\\EA* Flowers.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_380_0");
		msgnextsubloc("\\E9* Asgore's 7 colored flowers...", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_381_0");
		msgnextsubloc("\\E5* With new shapes^1, chosen for this world.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_382_0");
		ambient_writer = d_make_plat(0, 7);
	}
}

if (plat_ralsei.is_platform_mode > 0) {
	if (first_act_con == 1 && scr_trigcheck_ext("ral1", plat_ralsei) && !d_plat_exists(1)) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EH* Look^1! Plat Forme!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Step_0_gml_399_0");
		d_make_plat(0, 2);
	}

	if (instance_exists(acttutdialoguer)) {
		with (acttutdialoguer) {
			if (delay == -2 && mywriter.reachedend)
				instance_destroy();
			else
				totalmsg = mywriter.msgno;
		}
	}

	first_act_con = 2;
}

if (flowerydollarscon == 0 && !instance_exists(ambient_writer) && instance_number(obj_plat_coin) > 0)
	flowerydollarscon++;

if (flowerydollarscon > 0)
	flowerydollarscon++;

if (flowerydollarscon >= 30 && !d_plat_exists(1))
	flowerydollarscon = -1;
