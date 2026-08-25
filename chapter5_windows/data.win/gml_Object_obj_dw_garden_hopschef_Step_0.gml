var daddy = id;
scr_populatechars();
platformmode = instance_exists(obj_plat_player);
platforming_bread.visible = platformmode == 1;
bread.marker.visible = platformmode == 0;
bread.depth = bread.marker.depth;
platforming_table.visible = platformmode == 1;
table.visible = platformmode == 0;
table.shadow.visible = platformmode == 0;

with (obj_platswap_statue)
	can_hit = instance_number(obj_plat_bread_manager) == 0;

var bounceflower_should_disable = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2) != _PROGRESS_BREAD_IS_CAKE;

if (!funcInit) {
	with (obj_shortcut_door)
		scr_platswap_init(self, true);

	event_user(9);
	var flag = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2);

	if (flag == _PROGRESS_INTRO_SEEN)
		cutscenecon = 3;

	if (flag == _PROGRESS_BREAD_IS_CAKE) {
		bread.cake = true;
		cutscenecon = 3;
		platforming_bread.image_index = 2;
	}

	with (obj_waterable_trigger) {
		if (extflag == "water_bread")
			on_water = other.water_bread;
	}

	with (obj_plat_block) {
		if (extflag == "blocker")
			other.exit_barrier = id;
	}
} else if (funcInit == 1) {
	funcInit = 2;

	if (scr_trigcheck("move_hopschef") && !instance_exists(obj_plat_player)) {
		hopschefinteract.x += 580;
		hopschef.x += 580;
	}
}

with (hopschef) {
	var oldmode = mode;

	if (i_ex(obj_platswap))
		mode = obj_platswap.mode;

	if (mode == 1) {
		if (oldmode != 1)
			scr_plat_depthcast();
	} else {
		scr_depth();
	}
}

if (act_hopping != -4)
	act_hopping.blocked = platforming_bread.image_index > 0 || bread.enhanced;

if (instance_exists(obj_plat_player) && cutscenecon == 3 && bounceflower == -4)
	make_bounceflower(true);

var manager = id;

with (hopschefinteract) {
	with (marker) {
		if (sprite_index != spr_dw_hopschef_mustache) {
			image_speed = 0;

			if (daddy.hopschef_animates && !global.pause_plat)
				image_index += (daddy.hopschef_animates / 2);
		} else {
			image_speed = 0.25;
		}

		if (sad)
			sprite_index = spr_dw_hopschef_crying;

		if (daddy.shocked_timer > 0) {
			daddy.shocked_timer--;
			sprite_index = spr_dw_hopschef_surprise;

			if (daddy.shocked_timer == 0) {
				sprite_index = spr_dw_hopschef_idle;

				if (sad)
					sprite_index = spr_dw_hopschef_crying;
			}
		}
	}

	if (myinteract == 3) {
		global.interact = 1;

		if (other.bread_watered) {
			if (other.bread_watered == 1) {
				scr_speaker("no_name");
				msgsetloc(0, "* Oh no^1! FLAUER grows from the moist FLOUER^1! The DOUGH is GROWING!/", "obj_dw_garden_hopschef_slash_Step_0_gml_173_0");
				msgnextloc("* Oh!^1! (My giant BROT begins to BRECHEN the METROPOLIS!)\nYou guys!!/%", "obj_dw_garden_hopschef_slash_Step_0_gml_174_0");
			}
		} else {
			var flag = scr_flag_get_ext(manager.HOPSCHEF_PROGRESS_FLAG, manager.BREAD_BIT, 2);

			if (flag == 0) {
				scr_speaker("no_name");
				msgsetloc(0, "* Ja^1! I am HOPSCHEF!/", "obj_dw_garden_hopschef_slash_Step_0_gml_181_0");
				msgnextloc("* I am doing FROIDERJUMPEN from my HAPPINESS!/", "obj_dw_garden_hopschef_slash_Step_0_gml_182_0");
				msgnextloc("* Look^1! I have made DELECKERTIBLE SAUERDOUGH./", "obj_dw_garden_hopschef_slash_Step_0_gml_183_0");
				msgnextloc("* And no one has ever destroyed it^1. YIPPEE!/%", "obj_dw_garden_hopschef_slash_Step_0_gml_184_0");

				if (talked) {
					scr_speaker("no_name");
					msgsetloc(0, "* Oh^1, FROIDERJUMPEN!/%", "obj_dw_garden_hopschef_slash_Step_0_gml_189_0");
				}
			} else if (flag == 2) {
				scr_speaker("no_name");
				msgsetloc(0, "* Does my \"TREE CAKE\" bring FROIDER to your young buds?/", "obj_dw_garden_hopschef_slash_Step_0_gml_197_0");
				msgnextloc("* Ha ha^1! If not^1, why not challenge my CIRCULAR DOUGH?/", "obj_dw_garden_hopschef_slash_Step_0_gml_198_0");
				msgnextloc("* Try it using the JUMPENTHINGER./%", "obj_dw_garden_hopschef_slash_Step_0_gml_199_0");

				if (talked) {
					scr_speaker("no_name");
					msgsetloc(0, "* This KUCHEN from my KITCHEN^1, I am BAUMED to it by fate./", "obj_dw_garden_hopschef_slash_Step_0_gml_205_0");
					msgnextloc("* May this TREE be your TREAT^1! Feel free^1, FREUND^1, LICHKE IT!/%", "obj_dw_garden_hopschef_slash_Step_0_gml_206_0");
				}
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* Next time you BRECHEN my BROT.../", "obj_dw_garden_hopschef_slash_Step_0_gml_212_0");
				msgnextloc("* If you don't BREAKENSMASHEN all CIRCULAR DOUGH in 20 seconds.../", "obj_dw_garden_hopschef_slash_Step_0_gml_213_0");
				msgnextloc("* My BROT will be BROT back to life!/%", "obj_dw_garden_hopschef_slash_Step_0_gml_214_0");
			}
		}

		d_make();
		talked++;
		myinteract = 4;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (bread) {
	if (cake)
		marker.image_index = 2;
	else if (smashed)
		marker.image_index = 1;
	else
		marker.image_index = 0;

	siner++;

	if (enhanced)
		marker.image_blend = merge_color(c_white, c_yellow, 0.5 - (abs(sin(siner / 15)) * 0.5));
	else
		marker.image_blend = c_white;

	if (myinteract == 3) {
		global.interact = 1;
		myinteract = 4;
		var maked = true;

		if (!smashed && !enhanced && !cake) {
			scr_speaker("no_name");
			msgsetloc(0, "* (It's a loaf of undestroyed bread.)/", "obj_dw_garden_hopschef_slash_Step_0_gml_265_0");

			if (global.flag[1311] == 1) {
				scr_anyface_next("ralsei", "1");
				msgnextloc("\\E1* You know^1, if this was our first adventure.../", "obj_dw_garden_hopschef_slash_Step_0_gml_268_0");
				msgnextloc("\\E5* Susie probably would've destroyed this bread by now./", "obj_dw_garden_hopschef_slash_Step_0_gml_269_0");
			} else {
				scr_anyface_next("ralsei", "1");
				msgnextloc("\\E1* You know^1, if this was our first adventure.../", "obj_dw_garden_hopschef_slash_Step_0_gml_272_0");
				msgnextloc("\\E2* Susie probably would've destroyed this bread by now./", "obj_dw_garden_hopschef_slash_Step_0_gml_273_0");
			}

			scr_anyface_next("susie", "D");
			msgnextloc("\\ED* Yeah..^1. now^1, I wouldn't just do something like that./", "obj_dw_garden_hopschef_slash_Step_0_gml_276_0");
			msgnextloc("\\E2* Kris'd have to ask me first.\\f0/%", "obj_dw_garden_hopschef_slash_Step_0_gml_277_0");
			var ra_smalltext = stringsetloc("That's right!", "obj_dw_garden_hopschef_slash_Step_0_gml_282_0");
			var sf = {
				x: 327,
				y: 45
			};

			if (global.lang == "ja") {
				sf = {
					x: 327,
					y: 68
				};
			}

			if (global.flag[1311] == 1)
				scr_smallface(0, "ralsei", 8, sf.x, sf.y, ra_smalltext);
			else
				scr_smallface(0, "ralsei", 17, sf.x, sf.y, ra_smalltext);

			var flag = scr_flag_get_ext(manager.HOPSCHEF_PROGRESS_FLAG, manager.BREAD_BIT, 2);

			if (talked || flag == manager._PROGRESS_INTRO_SEEN) {
				scr_speaker("no_name");
				msgsetloc(0, "* (It's a loaf of undestroyed bread.)/%", "obj_dw_garden_hopschef_slash_Step_0_gml_293_0");
			}
		} else if (cake) {
			var variation = 0;

			if (scr_itemcheck_inventory_and_pocket(65))
				variation = 1;

			if (variation == 0) {
				global.msc = -99;
				global.choice = -1;
				global.choicemsg = [stringsetloc("#Take some", "obj_dw_garden_hopschef_slash_Step_0_gml_308_0"), stringsetloc("#Do not", "obj_dw_garden_hopschef_slash_Step_0_gml_309_0"), stringset(""), stringset("")];
				scr_speaker("no_name");
				msgsetloc(0, "* (Tree cake.)/", "obj_dw_garden_hopschef_slash_Step_0_gml_315_0");
				msgnext("\\C2");
				myinteract = 12;
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* (You are carrying the maximum amount of circular dough.)/%", "obj_dw_garden_hopschef_slash_Step_0_gml_322_0");
			}
		}

		if (maked)
			d_make();

		talked++;
	}

	if (myinteract == 4 && !d_ex()) {
		global.interact = 0;
		myinteract = 0;
	}

	if (myinteract == 12 && global.choice != -1) {
		if (global.choice == 0) {
			k_d(1);
			scr_speaker("no_name");
			msgset(0, scr_itemget_anytype_text(65, "item"));

			if (!noroom)
				global.flag[1400] = 1;

			d_make();
			myinteract = 4;
		}

		if (global.choice == 1) {
			k_d();
			myinteract = 4;
		}
	}
}

if (!bread.smashed && !bread.cake && hopschef.sad) {
	if (i_ex(obj_mainchara)) {
		hopschef.sad = false;
		hopschef.sprite_index = spr_dw_hopschef_idle;
	}
}

if (cutscenecon == 1) {
	global.interact = 1;
	cutscenecon = 1.1;
	scr_delay_var("cutscenecon", 1.2, 30);
}

if (cutscenecon == 1.2) {
	cutscenecon = 2;

	with (obj_dialoguer_plat)
		instance_destroy();

	cutscene_master = scr_cutscene_make();
	c_plat_prepare_followers();
	scr_get_plat_followers();
	scr_maincharacters_actors();
	c_mus2("volume", 0, 30);
	c_pannable(true);
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_white);
	c_pan(cam.x, cam.y, 30);
	c_wait(15);
	c_plat_moveto(kr_actor, "cut1kr");
	c_plat_moveto(su_actor, "cut1su");
	c_plat_moveto(ra_actor, "cut1ra");
	c_wait(10);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_plat_turn(kr_actor, "l");
	c_plat_turn(su_actor, "l");
	c_plat_turn(ra_actor, "l");
	c_wait(5);
	c_speaker("no_name");
	c_msgsetsubloc(0, "* WHAT!^1? You BRECHENed my BROT!?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_440_0");
	c_msgnextsubloc("* ..^1. ja^1, I was PREPARENED for that!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_441_0");
	c_msgfunc(function(arg0) {
		arg0.sprite_index = spr_dw_hopschef_mustache;
	}, hopschef);
	c_talk_wait();
	c_customfunc(make_bounceflower, true);
	c_snd_play(684, 1, 0.5);
	c_wait(30);
	c_pan(cam.x, cam.y - 1100, 240);
	c_wait(45);
	c_speaker("no_name");
	c_msgsetsubloc(0, "* Next time you BRECHEN my BROT.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_452_0");
	c_msgnextsubloc("* If you don't BREAKENSMASHEN all CIRCULAR DOUGH in 20 seconds.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_453_0");
	c_msgnextsubloc("* My BROT will be BROT back to life!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_454_0");
	c_talk_wait();
	c_fadeout(30);
	c_wait(30);
	c_customfunc(function(arg0) {
		arg0.sprite_index = spr_dw_hopschef_idle;
	}, hopschef);
	c_customfunc(platforming_bread.recover);
	c_panobj(kr_actor, 1);
	c_wait(10);
	c_pannable(0);
	c_fadein(30);
	c_mus2("volume", 1, 30);
	c_wait(30);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 2 && !i_ex(obj_cutscene_master)) {
	var flag = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2);

	if (flag == 0)
		scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, _PROGRESS_INTRO_SEEN, 2);

	global.interact = 0;

	with (obj_panner)
		instance_destroy();

	cutscenecon = 3;
}

if (cutscenecon == 4) {
	with (bounceflower)
		disabled = false;

	shocked_timer = 0;
	cutscenecon = 5;
	hopschef.sprite_index = spr_dw_hopschef_mustache;
	snd_free(global.currentsong[0]);
	global.currentsong[0] = snd_init("mus_race.ogg");
	global.currentsong[1] = mus_loop(global.currentsong[0]);
	instance_create(0, 0, obj_plat_bread_manager);
}

if (cutscenecon < 5 && !bounceflower_should_disable && scr_trigcheck_ext("start_minigame", 910)) {
	cutscenecon = 5;
	snd_free(global.currentsong[0]);
	global.currentsong[0] = snd_init("mus_race.ogg");
	global.currentsong[1] = mus_loop(global.currentsong[0]);
	instance_create(0, 0, obj_plat_bread_manager);
}

if (cutscenecon == 5) {
	if (array_get(scr_platswap_yscale(), 0) < 1) {
		cutscenecon = 3;
		platforming_bread.recover();
		hopschef.sprite_index = spr_dw_hopschef_idle;

		with (bounceflower)
			disabled = bounceflower_should_disable;

		snd_free(global.currentsong[0]);

		with (obj_plat_bread_manager) {
			scr_lerpvar("timer_y", timer_y, 700, 30, 1, "in");
			scr_doom(self, 30);
		}

		mus_initloop("field_of_hopes_insaneintherain_loop.ogg");
		snd_volume(global.currentsong[1], 0.7, 0);
	}
}

if (cutscenecon == 5.5) {
	with (bounceflower)
		disabled = bounceflower_should_disable;

	cutscenecon = 5.6;

	with (obj_dialoguer_plat)
		instance_destroy();

	cutscene_master = scr_cutscene_make();
	c_plat_prepare_followers();
	scr_get_plat_followers();
	scr_maincharacters_actors();
	c_mus2("volume", 0, 30);
	c_pannable(true);
	c_fadeout(30);
	c_wait(35);
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_white);
	c_pan(cam.x, cam.y, 1);
	c_customfunc(function() {
		if (instance_exists(obj_plat_bread_manager))
			won_challenge = obj_plat_bread_manager.won_challenge;

		with (obj_plat_bread_manager)
			instance_destroy();

		mus_initloop("field_of_hopes_insaneintherain_loop.ogg");
		snd_volume(global.currentsong[1], 0.7, 0);

		with (obj_plat_movemarker) {
			if (extflag == "cut1kr") {
				with (obj_plat_player) {
					x = other.x;
					y = other.y;
				}
			} else {
				with (obj_plat_follower) {
					if (other.extflag == "cut1su" && name == "susie") {
						x = other.x;
						y = other.y;
					} else if (other.extflag == "cut1ra" && name == "ralsei") {
						x = other.x;
						y = other.y - 4;
					}
				}
			}
		}
	});
	var krmarker = -4;
	var ramarker = -4;
	var sumarker = -4;

	with (obj_plat_movemarker) {
		if (extflag == "cut1kr")
			krmarker = self;

		if (extflag == "cut1su")
			sumarker = self;

		if (extflag == "cut1ra")
			ramarker = self;
	}

	c_sel(kr);
	c_setxy(krmarker.x, krmarker.y);
	c_sel(su);
	c_setxy(sumarker.x, sumarker.y);
	c_sel(ra);
	c_setxy(ramarker.x, ramarker.y);
	c_customfunc(function() {
		with (obj_plat_npc)
			scr_plat_depthcast();
	});
	c_wait(1);
	c_plat_turn(kr_actor, "l");
	c_plat_turn(su_actor, "l");
	c_plat_turn(ra_actor, "l");
	c_customfunc(function() {
		cutscenecon = won_challenge ? 6 : 7;
	});
	c_wait(1);
}

if (cutscenecon == 6) {
	c_sel(kr);
	c_sprite(spr_kris_plat_pose);
	c_sel(su);
	c_sprite(spr_plat_susie_pose);
	c_sel(ra);
	c_sprite(spr_plat_ralsei_pose_arms);
	c_fadein(30);
	c_wait(30);
	cutscenecon = 2;
	var flag = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2);

	if (flag == _PROGRESS_BREAD_IS_CAKE) {
		var REWARD_MAX = 150;
		var REWARD_HIGH = 242;
		var REWARD_MEDIUM = 362;
		var REWARD_LOW = 452;
		var best_reward_group = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, TEXT_BIT, 3);

		if (last_bread_time <= REWARD_MAX) {
			c_customfunc(hopschef_throw_money, [0, 40]);

			if (best_reward_group < 4) {
				c_speaker("no_name");
				c_msgsetsubloc(0, "* What the!^1? Below 5s!!^1!\nYou are too FASTENHAVEN!!!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_635_0");
				c_talk_wait();
				scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, TEXT_BIT, 4, 3);
			}
		} else if (last_bread_time <= REWARD_HIGH) {
			c_customfunc(hopschef_throw_money, [25, 15]);

			if (best_reward_group < 3) {
				c_speaker("no_name");
				c_msgsetsubloc(0, "* WUNDERBROT!!^1! This is all I\ncan give!!^1! You are incredible!!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_644_0");
				c_talk_wait();
				scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, TEXT_BIT, 3, 3);
			}
		} else if (last_bread_time <= REWARD_MEDIUM) {
			c_customfunc(hopschef_throw_money, [15, 5]);

			if (best_reward_group < 2) {
				c_speaker("no_name");
				c_msgsetsubloc(0, "* WUNDERBROT!!^1! What a time!!!\nAim for 8 seconds next!!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_654_0");
				c_talk_wait();
				scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, TEXT_BIT, 2, 3);
			}
		} else if (last_bread_time <= REWARD_LOW) {
			c_customfunc(hopschef_throw_money, [10, 0]);

			if (best_reward_group < 1) {
				c_speaker("no_name");
				c_msgsetsubloc(0, "* WUNDERBROT!!^1! What a time!!!\nAim for 12 seconds next!!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_664_0");
				c_talk_wait();
				scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, TEXT_BIT, 1, 3);
			}
		}
	} else {
		hopschef.sad = true;
		bread.smashed = false;
		bread.cake = true;
		scr_flag_set_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, _PROGRESS_BREAD_IS_CAKE, 2);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* Oh..^1. my brot^1, UNTERGANG by the FUNTER GANG.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_676_0");
		c_facenext("ralsei", "H");
		c_msgnextsubloc("\\EH* We did it^1, team!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_678_0");
		c_facenext("susie", "6");
		c_msgnextsubloc("\\E6* ..^1. wait^1, didn't we do something bad just now?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_680_0");
		c_sel(su);
		c_spritenext(6510);
		c_facenext("ralsei", "K");
		c_msgnextsubloc("\\EK* Umm^1, it's fine^1. Look./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_684_0");
		c_sel(ra);
		c_spritenext(6755, 0, 0);
		c_talk_wait();
		c_sprite(spr_plat_ralsei_spell);
		c_addxy(-30, 0);
		c_imagespeed(0.25);
		c_wait(14);
		c_var_instance(platforming_bread, "image_index", 2);
		c_customfunc(platforming_bread.enhance);
		c_var_instance(hopschef, "sad", false);
		c_var_instance(self, "shocked_timer", 30);
		alarm[11] = -1;
		c_wait(10);
		c_addxy(30, 0);
		c_plat_stop_animation(kr_actor);
		c_plat_stop_animation(su_actor);
		c_plat_stop_animation(ra_actor);
		c_wait(20);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* Ja^1! You^1, holy prophet^1, healed my \"BREAD\" into \"TREE CAKE\"!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_707_0");
		c_msgnextsubloc("* As a FROIDERPRASENT^1, you may take as many of ONE PIECE as you LIKE!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_708_0");
		c_msgnextsubloc("* And^1, feel FREEDER to CHALLENGE again with this FLOUR!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_709_0");
		c_msgfunc(function() {
			with (obj_slashpusher)
				disabled = false;
		});
		c_msgnextsubloc("* I may give other FROIDERPRASENTS for a FAST TIME...!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_713_0");
		c_talk_wait();
	}

	c_wait(5);
	c_panobj(kr_actor, 10);
	c_wait(15);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 7) {
	var flag = scr_flag_get_ext(HOPSCHEF_PROGRESS_FLAG, BREAD_BIT, 2);

	if (flag != _PROGRESS_BREAD_IS_CAKE)
		c_customfunc(platforming_bread.recover);

	c_wait(2);
	c_fadein(30);
	cutscenecon = 2;

	if (flag == _PROGRESS_BREAD_IS_CAKE) {
		c_pannable(0);
	} else {
		c_wait(30);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* JA^1! You KEINDN'T BRECHEN my BROT!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_744_0");
		c_msgnextsubloc("* Try again^1! Your FAILURE is my FROIDER!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_hopschef_slash_Step_0_gml_745_0");
		c_talk_wait();
		c_panobj(kr_actor, 10);
		c_wait(15);
		c_pannable(0);
	}

	c_var_instance(hopschef, "sprite_index", spr_dw_hopschef_idle);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

var ys = array_get(scr_platswap_yscale(), 0);

with (bounceflower)
	visible = ys == 1;

with (bounceflower_leaves)
	visible = ys == 1;

if (ys > 0.9) {
	with (obj_shortcut_door)
		depth = 1380000;
} else {
	with (obj_shortcut_door)
		scr_depth(self);
}

with (obj_shortcut_door) {
	with (weirdlight)
		visible = ys == 0;
}

with (exit_barrier)
	image_yscale = 100 * instance_number(obj_plat_bread_manager);
