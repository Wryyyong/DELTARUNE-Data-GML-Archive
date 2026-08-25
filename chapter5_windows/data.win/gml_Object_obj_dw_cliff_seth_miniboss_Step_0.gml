if (!init) {
	init = 1;

	with (obj_shortcut_door)
		scr_platswap_init(self, false);

	scr_miniface_init_flowers();

	if (global.tempflag[56] == 1) {
		with (npc_seth) {
			depth = 1600000;
			image_xscale = 2;
			image_blend = c_gray;
			entity_gravity = 0;
			gravity = 0;
			physics = 0;
			vspeed = 0;

			with (obj_plat_movemarker) {
				if (extflag == "cut2seth") {
					other.x = x - 2;
					other.y = y + 80;
				}
			}
		}

		with (npc_aqua) {
			depth = 1600000;
			image_xscale = 2;
			image_blend = c_gray;
			entity_gravity = 0;
			gravity = 0;
			physics = 0;
			vspeed = 0;

			with (obj_plat_movemarker) {
				if (extflag == "cut2aqua") {
					other.x = x;
					other.y = y + 84;
				}
			}
		}
	}
}

with (obj_shortcut_door) {
	if (variable_instance_exists(id, "y_ow") && !force_yplat) {
		y_plat = y_ow + 76;
		force_yplat = true;

		if (instance_exists(walltex))
			depth = walltex.depth - 1;

		if (instance_exists(floortex))
			depth = floortex.depth - 1;
	}

	with (weirdlight) {
		if (array_get(scr_platswap_yscale(), 0) == 0)
			image_alpha = scr_approach(image_alpha, 1, 0.1);
		else
			image_alpha = 0;
	}
}

if (i_ex(obj_plat_player)) {
	if (cutscenecon >= 0 && con == 0 && scr_trigcheck_ext("cut1", 912)) {
		if (cutscenecon == 0) {
			con = 1;
			global.plot = 320;
		} else {
			con = 1.1;
		}

		global.tempflag[56] = 1;
	}

	if (con == 1) {
		con = 1.5;
		scr_delay_var("con", 2, 2);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		se = scr_setup_plat_actor(npc_seth, "seth");
		scr_get_plat_followers();
		var krgrav = kr_actor.entity_gravity;
		var ragrav = ra_actor.entity_gravity;
		var sugrav = su_actor.entity_gravity;
		su_actor.entity_gravity = 0;
		ra_actor.entity_gravity = 0;
		kr_actor.entity_gravity = 0;
		su_actor.vspeed = 0;
		ra_actor.vspeed = 0;
		kr_actor.vspeed = 0;
		c_mus2("volume", 0, 14);
		c_wait(15);
		c_plat_turn(kr_actor, "r");
		c_plat_turn(su_actor, "r");
		c_plat_turn(ra_actor, "r");
		c_plat_animate(npc_aqua, 6589);
		c_customfunc(scr_musicer, "meeting_flower.ogg");
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* So^1, Flowery wants to give Asgore~2an \"ideal world\".../", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_141_0");
		c_msgnextsubloc("~1* What's that mean?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_142_0");
		c_sel(aq);
		c_spritenext(6800);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* Haha^1, obviously^1, it means..^1. um.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_146_0");
		c_sel(se);
		c_msgvar_add("x", 2);
		c_spritenext(6556);
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Uuuu^1, does Seth not know?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_151_0");
		c_sel(aq);
		c_spritenext(4067);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* Of course I know^1! You just~2wouldn't get it!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_155_0");
		c_sel(se);
		c_msgvar_add("x", -2);
		c_spritenext(4419);
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* I think.../", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_160_0");
		c_msgnextsubloc("~1* Asgore..^1. doesn't have anyone to~2play with anymore!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_161_0");
		c_msgnextsubloc("~1* We could play with him^1. So he'll~2open his mouth./", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_162_0");
		c_msgnextsubloc("~1* And show lots and lots of teeth!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_163_0");
		c_sel(aq);
		c_spritenext(5704);
		c_talk_wait();
		c_sel(se);
		c_sprite(spr_seth_shakehead);
		c_wait(30);
		c_sprite(spr_seth_idle);
		c_imagespeed(0);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* You mean^1, smile...^1? Heh./", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_173_0");
		c_msgnextsubloc("~1* Asgore always..^1. read us~2\"bedtime stories\"./", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_174_0");
		c_spritenext(3161, 0);
		c_msgvar_add("x", 6);
		c_msgnextsubloc("~1* I want..^1. to read a \"story\" to~2him^1, too!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_177_0");
		c_talk_wait();
		c_wait(20);
		c_sel(aq);
		c_imagespeed(0.25);
		c_speaker("aqua");
		c_sprite(spr_enemy_aqua_cool_pose);
		c_msgsetsubloc(0, "~1* Uuu^1, I never listened to the~2stories.../", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_184_0");
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* Ugh^1, That's why you're so.../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_186_0");
		c_sel(se);
		c_msgvar_add("x", -6);
		c_spritenext(2177);
		c_talk_wait();
		c_wait(10);
		c_plat_animate(npc_seth, 6231);
		c_addxy(1, 0);
		c_imagespeed(0);
		c_imageindex(0);
		c_wait(20);
		c_imageindex(1);
		c_wait(20);
		c_imagespeed(0.25);
		c_plat_animate(npc_seth, 3381);
		c_plat_turn(npc_seth, "r");
		c_customfunc(function(arg0) {
			snd_play(snd_b);
			var targalarm = 8;
			var excl = instance_create(arg0[0].x, arg0[0].y - (0.5 * arg0[0].sprite_height) - 40, obj_excblcon);
			excl.alarm[0] = targalarm;
		}, [npc_seth]);
		c_wait(26);
		c_plat_animate(npc_seth, 3854);
		c_plat_moveto(npc_seth, "cut1seth");
		c_plat_goal_reached(npc_seth);
		c_wait(1);
		c_plat_animate(npc_seth, 3034);
		c_addxy(8, 0);
		c_sel(se);
		c_imageindex(0);
		c_imagespeed(0.1);
		c_sel(aq);
		c_visible(false);
		c_wait(10);
		c_visible(true);
		c_customfunc(function(arg0) {
			arg0[1].vspeed = -15.25;
			arg0[1].force_animation(1002);
			arg0[1].image_speed = 0.5;
			snd_play(snd_jump);
		}, [npc_seth, npc_aqua]);
		var hspeedmax = npc_seth.hspeed_max;
		c_plat_moveto(npc_aqua, "cut2aqua");
		c_var("hspeed_max", hspeedmax * 0.35);
		c_sel(se);
		c_var("hspeed_max", hspeedmax * 0.3);
		c_imagespeed(0.5);
		c_wait(2);
		c_imagespeed(0);
		c_wait(12);
		c_plat_animate(npc_seth, 4422);
		c_customfunc(function(arg0) {
			arg0[0].vspeed = -12;
			snd_play(snd_jump);
		}, [npc_seth, npc_aqua]);
		c_plat_moveto(npc_seth, "cut2seth");
		c_wait(8);
		c_customfunc(function(arg0) {
			arg0[0].depth = 1600000;
			arg0[1].depth = 1600000;
			arg0[0].image_blend = c_gray;
			arg0[1].image_blend = c_gray;
		}, [npc_seth, npc_aqua]);
		c_plat_goal_reached(npc_aqua);
		c_plat_goal_reached(npc_seth);
		c_plat_animate(npc_aqua, 5704);
		c_sel(se);
		c_var("hspeed_max", hspeedmax);
		c_sel(aq);
		c_var("hspeed_max", hspeedmax);
		c_imagespeed(0);
		c_wait(14);
		c_customfunc(function(arg0) {
			arg0[0].entity_gravity = 0;
			arg0[0].gravity = 0;
			arg0[0].physics = 0;
			arg0[0].vspeed = 0;
			arg0[1].entity_gravity = 0;
			arg0[1].gravity = 0;
			arg0[1].physics = 0;
			arg0[1].vspeed = 0;
		}, [npc_seth, npc_aqua]);
		c_sel(se);
		c_facing("l");
		c_customfunc(function(arg0) {
			arg0[0].entity_gravity = arg0[3];
			arg0[1].entity_gravity = arg0[4];
			arg0[2].entity_gravity = arg0[5];
			arg0[1].y = arg0[0].y;
			arg0[2].y = arg0[0].y;
		}, [kr_actor, su_actor, ra_actor, krgrav, sugrav, ragrav]);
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

		c_plat_turn(kr_actor, "r");
		c_plat_turn(ra_actor, "r");
		c_plat_turn(su_actor, "r");
		c_sel(kr);
		c_setxy(krmarker.x, 80);
		c_sel(su);
		c_setxy(sumarker.x, 80);
		c_sel(ra);
		c_setxy(ramarker.x, 80);
		c_wait(30);
		c_wait_if(kr_actor, "grounded", "==", "1");
		c_plat_animate(kr_actor, 266);
		c_plat_animate(ra_actor, 6359);
		c_plat_animate(su_actor, 1186);
		c_sel(kr);
		c_imageindex(0);
		c_sel(ra);
		c_imageindex(0);
		c_sel(su);
		c_imageindex(0);
		c_snd_play_x(snd_noise, 1, 1.2);
		c_wait(2);
		c_plat_stop_animation(kr_actor, 266);
		c_plat_stop_animation(su_actor, 1186);
		c_plat_turn(kr_actor, "r");
		c_plat_turn(su_actor, "r");
		c_plat_turn(ra_actor, "r");
		c_plat_animate(ra_actor, 643);
		c_speaker("ralsei");
		c_msgsetsubloc(0, "\\ED* Umm^1, don't be embarrassed!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_375_0");
		c_msgnextsubloc("\\E2* You can keep talking!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_376_0");
		c_talk_wait();
		c_sel(se);
		c_shakeobj();
		c_plat_animate(npc_seth, 4419);
		c_plat_turn(npc_seth, "l");
		c_sel(aq);
		c_facing("r");
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Not good^1! They noticed us because~2you kept talking!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_388_0");
		c_msgnextsubloc("~1* They..^1. might try to follow us to~2the Castle!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_389_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			with (obj_dw_cliff_seth_miniboss)
				peek_out(arg0[0], 9999999);
		}, [npc_aqua]);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Oh^1, really!?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_395_0");
		c_talk_wait();
		c_var("is_peeking", 5);
		c_wait(5);
		c_plat_animate(npc_seth, 6520);
		c_sel(se);
		c_shakeobj();
		c_customfunc(function(arg0) {
			arg0[0].vspeed = -12;
			arg0[0].entity_gravity = 1.25;
			arg0[0].gravity = 1.25;
			arg0[0].image_speed = 0.25;
			arg0[0].physics = true;
			snd_play(snd_jump);
			arg0[0].force_animation(3483);
		}, [npc_aqua]);
		c_wait(12);
		c_customfunc(function(arg0) {
			arg0[0].depth = 250000;
			arg0[0].image_blend = c_white;
		}, [npc_aqua]);
		c_wait(10);
		c_customfunc(function(arg0) {
			arg0[0].force_animation(6109);
		}, [npc_aqua]);
		c_plat_turn(kr_actor, "r");
		c_plat_turn(su_actor, "r");
		c_plat_stop_animation(ra_actor);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Hey^1, do you three want to come to~2the Castle and play!?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_435_0");
		c_msgnextsubloc("~1* You should follow us if you do!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_436_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			with (obj_dw_cliff_seth_miniboss)
				peek_out(arg0, 9999999);
		}, npc_seth);
		c_wait(5);
		c_plat_animate(npc_seth, 4422);
		c_sel(se);
		c_imagespeed(0);
		c_imageindex(1);
		c_plat_turn(npc_seth, "r");
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* TH-THAT'S NOT WHAT I MEANT!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_453_0");
		c_talk_wait();
		c_msgsetsubloc(0, "~1* Aqua^1, get back here^1! It's time for~2our TEAM PATTERN!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_455_0");
		c_plat_animate(npc_seth, 6632);
		c_addxy(-14, 0);
		c_talk_wait();
		c_mus2("volume", 0, 30);
		c_customfunc(function(arg0) {
			arg0[0].vspeed = -13.25;
			snd_play(snd_jump);
			arg0[0].force_animation(3483);
		}, [npc_aqua]);
		c_wait(12);
		c_customfunc(function(arg0) {
			arg0.is_peeking = 10;
		}, npc_seth);
		c_customfunc(function(arg0) {
			arg0[0].depth = 1600000;
			arg0[0].image_blend = c_gray;
		}, [npc_aqua]);
		c_wait(9);
		c_customfunc(function(arg0) {
			arg0[0].entity_gravity = 0;
			arg0[0].gravity = 0;
			arg0[0].physics = 0;
			arg0[0].vspeed = 0;
			arg0[0].force_animation(6109);
		}, [npc_aqua]);
		c_wait(12);
		c_addxy(12, 0);
		c_plat_animate(npc_aqua, 3950);
		c_plat_animate(npc_seth, 7319);
		c_sel(se);
		c_customfunc(function() {
			scr_plat_barrier_enable();
			scr_plat_barrier_toggle_vertical(true);
			var genmarker = scr_genmarker("glasses");

			with (instance_create(genmarker.x, genmarker.y, obj_flower_spawner)) {
				obj_index = 204;
				image_blend = c_fuchsia;
				colored = true;
			}
		});
		c_imagespeed(0.25);
		c_wait(10);
		c_imagespeed(0);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* When the KNIVES hit my GLASSES^1,~2they'll see DOUBLE!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_510_0");
		c_talk_wait();
		c_wait(6);
		c_plat_stop_animation(npc_aqua);
		c_plat_stop_animation(npc_seth);
		c_imagespeed(0.25);
		c_mus2("free");
		c_customfunc(scr_musicer, "rudebuster_boss.ogg");
		c_actortokris();
		c_actortocaterpillar();
		c_customfunc(function() {
			instance_destroy(kr_actor);
			instance_destroy(su_actor);
			instance_destroy(ra_actor);
		});
		c_cmd("terminate", 0, 0, 0, 0);
	}

	if (con == 1.1) {
		con = 1.5;
		scr_delay_var("con", 2, 2);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		se = scr_setup_plat_actor(npc_seth, "seth");
		scr_get_plat_followers();
		c_mus2("volume", 0, 15);
		c_wait(20);
		c_plat_animate(npc_aqua, 3950);
		c_plat_animate(npc_seth, 7319);
		c_sel(se);
		c_customfunc(function() {
			scr_plat_barrier_enable();
			scr_plat_barrier_toggle_vertical(true);
			var genmarker = scr_genmarker("glasses");

			with (instance_create(genmarker.x, genmarker.y, obj_flower_spawner)) {
				obj_index = 204;
				image_blend = c_fuchsia;
				colored = true;
			}
		});
		c_imagespeed(0.25);
		c_wait(10);
		c_imagespeed(0);
		c_wait(8);
		c_plat_stop_animation(npc_aqua);
		c_plat_stop_animation(npc_seth);
		c_imagespeed(0.25);
		c_customfunc(scr_musicer, "rudebuster_boss.ogg");
		c_actortokris();
		c_actortocaterpillar();
		c_customfunc(function() {
			instance_destroy(kr_actor);
			instance_destroy(su_actor);
			instance_destroy(ra_actor);
		});
		c_cmd("terminate", 0, 0, 0, 0);
	}

	if (con == 2 && !i_ex(obj_cutscene_master)) {
		global.interact = 0;
		global.facing = 0;
		con = 3;
		timer = 0;

		with (obj_plat_enm_sethglasses_miniboss) {
			con = 0;
			bullet_pattern_can_expire = true;
		}
	}

	if (con == 5) {
		con = 20;
		scr_delay_var("con", 18, 1);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		c_mus2("volume", 0, 30);
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		se = scr_setup_plat_actor(npc_seth, "seth");
		scr_get_plat_followers();

		with (obj_darkcontroller)
			charcon = 0;

		var right = npc_seth.x < (camerax() + (0.5 * camerawidth()));
		c_wait(30);

		if (right) {
			c_plat_moveto(kr_actor, "cut2kr");
			c_plat_moveto(su_actor, "cut2su");
			c_plat_moveto(ra_actor, "cut2ra");
		} else {
			c_plat_moveto(kr_actor, "cut1kr");
			c_plat_moveto(su_actor, "cut1su");
			c_plat_moveto(ra_actor, "cut1ra");
		}

		c_wait(10);
		c_plat_goal_reached(kr_actor);
		c_plat_goal_reached(su_actor);
		c_plat_goal_reached(ra_actor);
		c_sndplay(snd_swing);
		c_plat_animate(su_actor, 8100);
		c_plat_animate(ra_actor, 2417);
		c_plat_animate(kr_actor, 5488);
		c_wait(15);
		c_sndplay(snd_feather_get);
		c_plat_animate(su_actor, 6048);
		c_plat_animate(ra_actor, 7823);
		c_plat_animate(kr_actor, 6189);
		c_wait(45);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* Seth's BULLET PATTERN ran out of energy!/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_630_0");
		c_talk_wait();
		c_sndplay(snd_wing);
		c_customfunc(function(arg0) {
			scr_plat_barrier_disable();
		}, npc_aqua);
		c_wait(15);
		c_speaker("susie");
		c_msgsetsubloc(0, "\\EL* Heh^1. Nice strat^1, Kris./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_641_0");
		c_talk_wait();
		c_plat_animate(npc_seth, 7701);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* W-wait..^1. what happened!?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_648_0");
		c_talk_wait();
		c_plat_stop_animation(su_actor);
		c_plat_stop_animation(ra_actor);
		c_plat_stop_animation(kr_actor);

		if (right) {
			c_plat_turn(kr_actor, "l");
			c_plat_turn(ra_actor, "l");
			c_plat_turn(su_actor, "l");
		} else {
			c_plat_turn(kr_actor, "r");
			c_plat_turn(ra_actor, "r");
			c_plat_turn(su_actor, "r");
		}

		c_plat_animate(npc_aqua, 7646);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Uuuu^1, your bullet pattern ran~2out.../%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_668_0");
		c_talk_wait();
		c_plat_animate(npc_seth, 6749);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Th..^1. they can run out?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_675_0");
		c_talk_wait();
		c_plat_animate(npc_seth, 7319);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* I mean^1, haha^1, all according to~2plan^1, like you said!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_682_0");
		c_talk_wait();
		c_speaker("susie");
		c_msgsetsubloc(0, "\\E7* Your plan was to lose^1? Like a loser?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_689_0");
		c_plat_animate(su_actor, 1034);
		c_snd_play(snd_suslaugh);
		c_plat_animate(npc_seth, 6231);
		c_sel(se);
		c_addxy(-2, 0);
		c_imagespeed(0);
		c_talk_wait();
		c_plat_animate(npc_aqua, 6254);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Yayy^1, we lost^1, we lost!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_702_0");
		c_talk_wait();
		c_plat_animate(npc_seth, 5859);
		c_addxy(2, 0);
		c_imagespeed(0.25);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* S-see^1? It made Aqua happy^1, so.../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_711_0");
		c_talk_wait();
		c_plat_stop_animation(su_actor);
		c_plat_animate(ra_actor, 6768);
		c_sel(ra);
		c_imagespeed(0);
		c_imageindex(0);
		c_plat_animate(npc_seth, 6749);
		c_speaker("ralsei");
		c_msgsetsubloc(0, "\\E2* Aww^1, your plan was just to make Aqua happy?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_723_0");
		c_talk_wait();
		c_plat_animate(npc_seth, 8366);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Huh^1? W..^1. well.../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_730_0");
		c_talk_wait();
		c_plat_turn(npc_aqua, "r");
		c_plat_animate(npc_aqua, 3344);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Uuuu^1, Seth^1! Nice plan^1, good plan^1,~2good Seth!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_738_0");
		c_msgnextsubloc("~1* Next^1, next^1! Can you make a plan.../", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_739_0");
		c_msgnextsubloc("~1* ..^1. to make me mad^1, angry^1,~2confused^1, or sad?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_740_0");
		c_sel(aq);
		c_spritenext(6800);
		c_talk_wait();
		c_plat_stop_animation(npc_seth);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Let's.../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_748_0");
		c_talk_wait();
		c_plat_turn(npc_seth, "l");
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Discuss those tactics..^1.~2elsewhere./%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_755_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			arg0[0].image_xscale = 2;
			arg0[0].entity_gravity = 1.25;
			arg0[0].gravity = 1.25;
			arg0[0].physics = true;
			arg0[1].image_xscale = 2;
			arg0[1].entity_gravity = 1.25;
			arg0[1].gravity = 1.25;
			arg0[1].physics = true;
		}, [npc_seth, npc_aqua]);
	}

	if (con == 15) {
		timer++;

		if (timer == 1) {
			scr_speaker("aqua");
			msgsetsubloc(0, "~1* Uu^1! Standing on a friend's back...", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_775_0");
			msgnextsubloc("~1* So strong^1! Seth^1, I want to try!", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_776_0");
			d_make_plat(0, 6, undefined, undefined, 1);

			with (npc_aqua)
				force_animation(7724);
		}

		if (timer > 10 && !i_ex(obj_dialoguer_plat) && !global.pause_plat) {
			con = 16;
			timer = 0;

			with (npc_aqua) {
				snd_play(snd_jump);
				visible = 0;
				var seth = other.npc_seth;

				with (instance_create(x, y, obj_marker)) {
					sprite_index = spr_enemy_aqua_blur;
					scr_darksize();
					depth = other.depth;
					image_blend = other.image_blend;
					scr_jump_to_point(seth.x - 20, seth.y - 70, 18, 12);
					scr_doom(self, 12);
				}

				image_speed = 0.5;
			}

			with (npc_seth)
				image_xscale = -2;

			with (npc_seth)
				force_animation(4419);

			scr_speaker("seth");
			msgsetsubloc(0, "~1* W-wait a sec--!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_800_0");
			d_make_plat(0, 6, undefined, undefined, 1);

			with (obj_darkcontroller)
				charcon = 0;

			bullet_pattern_object.con = 20;
		}
	}

	if (con == 16) {
		if (!global.pause_plat) {
			timer++;

			if (timer < 1000) {
				if (timer >= 13 && (timer % 45) == 14) {
					var dir = -1;

					if ((timer % 90) >= 46)
						dir = 1;

					with (npc_seth)
						scr_lerpvar("x", x, x + (24 * dir), 8, 1, "out");

					npc_seth.image_xscale = dir * 2;

					with (bullet_pattern_object)
						jerky_motion(dir);

					with (npc_aqua) {
						image_xscale = -dir * 2;
						sprite_image_index = 0;
						image_speed = 0;
						scr_lerpvar("sprite_image_index", 0, 3, 8);
					}
				}

				npc_aqua.x = (npc_seth.x + (sin(timer / 3) * 4)) - 6;
				npc_aqua.y = npc_seth.y - 70;

				if (timer == 13) {
					npc_aqua.visible = 1;

					with (npc_aqua)
						force_animation(6254);

					with (npc_seth)
						force_animation(8075);
				}

				if (timer == 72) {
					scr_speaker("seth");
					msgsetsubloc(0, "~1* G..^1. get off of me--!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_841_0");
					d_make_plat(0, 6, undefined, undefined, 1);
				}

				if (timer > 82 && !i_ex(obj_dialoguer_plat) && !global.pause_plat)
					timer = 1000;
			} else {
				if (timer == 1001) {
					snd_play(snd_boost);
					npc_aqua.image_xscale = 2;

					with (npc_aqua) {
						with (scr_afterimage_monochrome(16776960, true)) {
							sprite_index = other.sprite_draw;
							image_index = other.sprite_image_index;
							depth = other.depth - 1;
							x -= ((0.5 * sprite_width) - 21);
							y -= (0.5 * sprite_height);
						}
					}
				}

				if (timer == 1031) {
					var dir = -2;

					with (npc_seth) {
						force_animation(4995);
						image_xscale = 2;
						image_speed = 0;
						sprite_image_index = 2;
						scr_lerpvar("x", x, x + (28 * dir), 8, 1, "out");
						scr_lerpvar("y", y, y + 60, 8, 1, "out");
					}

					with (bullet_pattern_object)
						jerky_motion(-2);

					with (npc_aqua) {
						snd_play(snd_jump);
						force_animation(3483);
						vspeed = -12;
						entity_gravity = 1.25;
						physics = true;
						gravity = 1.25;
						hspeed = 8;
						scr_delay_var("depth", 50000, 12);

						if (x > (camerax() + (0.5 * camerawidth())))
							scr_delay_var("image_xscale", 2, 12);
						else
							scr_delay_var("image_xscale", -2, 12);

						scr_delay_var("image_blend", 16777215, 12);
						image_speed = 0.25;
					}
				}

				if (timer < 1031) {
					npc_aqua.x = npc_seth.x;
					npc_aqua.y = npc_seth.y - 70;
				}

				if (timer == 1061) {
					con = 17;
					scr_plat_barrier_disable();

					with (npc_seth) {
						x += 56;
						force_animation(6749);
						scr_lerpvar("y", y, y - 60, 20, 1, "out");
						image_speed = 0;

						if (x > (camerax() + (0.5 * camerawidth())))
							scr_delay_var("image_xscale", -2, 12);

						scr_delay_var("image_speed", 0.25, 12);
					}
				}
			}
		}
	}

	var killed_ending = false;

	if (con == 3 || con == 15) {
		if (!global.pause_plat) {
			timer++;

			if (timer >= 80 && !i_ex(obj_plat_enm_sethglasses_miniboss)) {
				con = 19;
				timer = 0;

				with (obj_darkcontroller)
					charcon = 0;
			}
		}
	}

	if (con == 17) {
		con = 20;

		with (obj_darkcontroller)
			charcon = 0;

		scr_delay_var("con", 18, 1);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		c_mus2("volume", 0, 30);
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		se = scr_setup_plat_actor(npc_seth, "seth");
		scr_get_plat_followers();
		var right = npc_seth.x < (camerax() + (0.5 * camerawidth()));
		c_wait(12);
		c_plat_animate(npc_aqua, 3344);
		c_plat_animate(npc_seth, 6749);
		c_wait(30);

		if (right) {
			c_plat_moveto(kr_actor, "cut2kr");
			c_plat_moveto(su_actor, "cut2su");
			c_plat_moveto(ra_actor, "cut2ra");
		} else {
			c_plat_moveto(kr_actor, "cut1kr");
			c_plat_moveto(su_actor, "cut1su");
			c_plat_moveto(ra_actor, "cut1ra");
		}

		c_wait(10);
		c_plat_goal_reached(kr_actor);
		c_plat_goal_reached(su_actor);
		c_plat_goal_reached(ra_actor);

		if (right) {
			c_plat_turn(kr_actor, "l");
			c_plat_turn(ra_actor, "l");
			c_plat_turn(su_actor, "l");
		} else {
			c_plat_turn(kr_actor, "r");
			c_plat_turn(ra_actor, "r");
			c_plat_turn(su_actor, "r");
		}

		c_sndplay(snd_swing);
		c_plat_animate(su_actor, 8100);
		c_plat_animate(ra_actor, 2417);
		c_plat_animate(kr_actor, 5488);
		c_wait(15);
		c_sndplay(snd_feather_get);
		c_plat_animate(su_actor, 6048);
		c_plat_animate(ra_actor, 7823);
		c_plat_animate(kr_actor, 6189);
		c_wait(45);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* Aqua defeated Seth's BULLET PATTERN!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_984_0");
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Uuu^1, I won^1, I won!!!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_986_0");
		c_msgcmd("plat_animate", npc_aqua, 6589);
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* H..^1. huh!^1? W..^1. wait.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_989_0");
		c_msgcmd("shakeobj");
		c_msgnextsubloc("~1* R..^1. retreat!!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_991_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			arg0.image_xscale = 2;
			arg0.entity_gravity = 1.25;
			arg0.gravity = 1.25;
			arg0.physics = true;
		}, npc_seth);
	}

	if (con == 18 && !i_ex(obj_cutscene_master)) {
		global.interact = 0;
		global.facing = 0;
		global.plot = 321;
		scr_plat_barrier_disable();
		con = 25;
		scr_tempsave();
	}

	if (con == 19) {
		scr_plat_barrier_disable();
		con = 20;
		scr_delay_var("con", 18, 1);

		with (obj_dialoguer_plat)
			instance_destroy();

		global.interact = 1;
		cutscene_master = scr_cutscene_make();
		c_pannable(1);
		c_mus2("volume", 0, 30);
		scr_maincharacters_actors();
		aq = scr_setup_plat_actor(npc_aqua, "aqua");
		se = scr_setup_plat_actor(npc_seth, "seth");
		scr_get_plat_followers();
		var right = npc_seth.x < (camerax() + (0.5 * camerawidth()));
		c_wait(12);
		c_plat_animate(npc_aqua, 3344);
		c_plat_animate(npc_seth, 6749);
		c_wait(30);

		if (right) {
			c_plat_moveto(kr_actor, "cut2kr");
			c_plat_moveto(su_actor, "cut2su");
			c_plat_moveto(ra_actor, "cut2ra");
		} else {
			c_plat_moveto(kr_actor, "cut1kr");
			c_plat_moveto(su_actor, "cut1su");
			c_plat_moveto(ra_actor, "cut1ra");
		}

		c_wait(10);
		c_plat_goal_reached(kr_actor);
		c_plat_goal_reached(su_actor);
		c_plat_goal_reached(ra_actor);

		if (right) {
			c_plat_turn(kr_actor, "l");
			c_plat_turn(ra_actor, "l");
			c_plat_turn(su_actor, "l");
		} else {
			c_plat_turn(kr_actor, "r");
			c_plat_turn(ra_actor, "r");
			c_plat_turn(su_actor, "r");
		}

		c_sndplay(snd_swing);
		c_plat_animate(su_actor, 8100);
		c_plat_animate(ra_actor, 2417);
		c_plat_animate(kr_actor, 5488);
		c_wait(15);
		c_sndplay(snd_feather_get);
		c_plat_animate(su_actor, 6048);
		c_plat_animate(ra_actor, 7823);
		c_plat_animate(kr_actor, 6189);
		c_wait(45);
		c_speaker("no_name");
		c_msgsetsubloc(0, "* Seth's BULLET PATTERN was defeated!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1068_0");
		c_facenext("seth", 0);
		c_msgnextsubloc("~1* H..^1. huh!^1? W..^1. wait.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1070_0");
		c_msgcmd("shakeobj");
		c_msgnextsubloc("~1* R..^1. retreat!!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1072_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			arg0[0].image_xscale = 2;
			arg0[0].entity_gravity = 1.25;
			arg0[0].gravity = 1.25;
			arg0[0].physics = true;
			arg0[1].image_xscale = 2;
			arg0[1].entity_gravity = 1.25;
			arg0[1].gravity = 1.25;
			arg0[1].physics = true;
		}, [npc_seth, npc_aqua]);
	}

	if (con == 20) {
		sideswitchcon = -99;
		var side = (npc_seth.x < (camerax() + 400)) ? -1 : 1;
		c_sel(aq);
		npc_aqua.is_peeking = false;
		npc_seth.is_peeking = false;
		c_var("hspeed_max", 16);
		c_plat_turn(npc_aqua, "r");
		c_plat_animate(npc_aqua, 3456);
		c_plat_animate(npc_seth, 4422);
		c_sel(se);
		c_imagespeed(0);
		c_imageindex(1);
		c_customfunc(function(arg0) {
			arg0[0].vspeed = -12;
			snd_play(snd_jump);
		}, [npc_seth, npc_aqua]);

		if (side == -1)
			c_plat_turn(npc_seth, "l");

		c_plat_moveto(npc_aqua, "cut0seth");
		c_wait(8);
		c_customfunc(function(arg0) {
			with (arg0[0])
				scr_plat_depthcast();

			arg0[0].image_blend = c_white;
		}, [npc_seth]);

		if (side == 1)
			c_wait(10);
		else
			c_wait(14);

		c_sel(se);
		c_var_instance(npc_seth, "physics", false);
		c_snd_play(snd_wing);
		c_sprite(spr_seth_walk_left_fall);
		c_imageindex(1);
		c_imagespeed(0.25);
		c_addxy(-46 * side, 5.5);
		c_wait(12);
		c_snd_play(snd_bump);
		c_wait(2);
		c_sprite(spr_seth_exhausted);
		c_addxy(-18 * side, 0);
		c_wait(10);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* N-NOT THAT FAST!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1139_0");
		c_talk_wait();
		c_customfunc(function(arg0) {
			with (obj_plat_movemarker) {
				if (extflag == "cutsera") {
					x = arg0[0].x - (10.5 * arg0[0].image_xscale);
					y = arg0[0].y;
				}
			}
		}, [npc_seth]);
		c_sel(ra);
		c_plat_stop_animation(ra_actor);
		c_plat_moveto(ra_actor, "cutsera");
		c_wait(5);
		c_plat_goal_reached(ra_actor);
		c_plat_animate(ra_actor, 3223);
		c_addxy(16 * side, 7);
		c_var_instance(ra_actor, "physics", false);
		c_snd_play(snd_grab);
		c_imageindex(0);
		c_imagespeed(0.25);
		c_sel(se);
		c_visible(0);
		c_wait(35);
		c_visible(1);
		c_sprite(spr_seth_walk_left);
		c_addxy(19 * side, -4);
		c_imagespeed(0);
		c_imageindex(0);
		c_sel(ra);
		c_sprite(spr_plat_ralsei_idle);
		c_addxy(-31 * side, -8);
		c_sel(se);
		c_wait(5);
		c_sprite(spr_seth_blush);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Th..^1. thanks!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1178_0");
		c_talk_wait();
		c_sprite(spr_seth_thonk);
		c_shakeobj();
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* I mean..^1. uh.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1186_0");
		c_msgnextsubloc("~1* .../%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1187_0");
		c_talk_wait();
		c_imagespeed(0.2);
		c_var_instance(npc_seth, "physics", true);

		if (side == 1)
			c_plat_animate(npc_seth, 4200);
		else
			c_plat_animate(npc_seth, 4554);

		c_plat_moveto(npc_seth, "cut0seth");
		c_wait(55 - (10 * side));
		c_panobj(kr_actor, 12);
		c_customfunc(function() {
			with (obj_panner) {
				panx -= 12;
				finalx -= 12;
			}
		});
		c_wait(13);
		c_pannable(0);
		c_plat_stop_animation(kr_actor);
		c_plat_stop_animation(su_actor);
		c_plat_stop_animation(ra_actor);
		c_mus2("initloop", "cliff_jump_ambience.ogg", 1);
		c_var_instance(ra_actor, "physics", true);
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	}
}

if (con == 25 && scr_trigcheck("cutscene_continue")) {
	con = 26;
	scr_delay_var("con", 27, 1);
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_msgruncheck(true);
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* ..^1. They just want your dad to be happy^1, huh./", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1251_0");
	c_msgnextloc("\\ES* Hard to think of them as..^1. bad guys./%", "obj_dw_cliff_seth_miniboss_slash_Step_0_gml_1252_0");
	c_talk_wait();
	c_wait(5);
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(scr_caterpillar_interpolate, "all");
	c_terminatekillactors();
}

if (con == 27 && !instance_exists(obj_cutscene_master)) {
	con = 28;
	global.interact = 0;
}

if (sideswitchcon == 1) {
	sideswitchtimer++;

	if (sideswitchtimer == 1) {
		with (npc_aqua)
			scr_lerpvar("y", y, y + 80, 10, 1, "in");

		with (npc_seth)
			scr_lerpvar("y", y, y + 80, 10, 1, "in");
	}

	if (sideswitchtimer == 11) {
		sideswitchcon = -1;
		sideswitchtimer = 0;
	}
}

if (sideswitchcon == -1) {
	sideswitchtimer++;

	if (sideswitchtimer == 1) {
		var seth_target = -4;
		var aqua_target = -4;

		if (current_side == -1) {
			with (obj_plat_movemarker) {
				if (extflag == "cut3aqua")
					aqua_target = self;

				if (extflag == "cut3seth")
					seth_target = self;
			}
		} else {
			with (obj_plat_movemarker) {
				if (extflag == "cut2aqua")
					aqua_target = self;

				if (extflag == "cut2seth")
					seth_target = self;
			}
		}

		with (npc_seth) {
			image_xscale = 2 * other.current_side;
			x = seth_target.x;
			y = seth_target.y + 164;
			target_y = y - 80;
			scr_lerpvar("y", y, y - 80, 10, 1, "in");
		}

		with (npc_aqua) {
			image_xscale = 2 * other.current_side;
			x = aqua_target.x;
			y = aqua_target.y + 172;
			target_y = y - 80;
			scr_lerpvar("y", y, y - 80, 10, 1, "in");
		}
	}

	if (sideswitchtimer == 11) {
		sideswitchcon = 0;
		sideswitchtimer = 0;
	}
}

if (!global.pause_plat) {
	with (npc_seth) {
		is_peeking--;

		if (is_peeking > 0) {
			if (is_peeking <= 5)
				y = scr_approach(y, target_y, 5);
			else
				y = scr_approach(y, target_y - 10, 5);
		}
	}

	with (npc_aqua) {
		is_peeking--;

		if (is_peeking > 0) {
			if (is_peeking <= 5)
				y = scr_approach(y, target_y, 5);
			else
				y = scr_approach(y, target_y - 10, 5);
		}
	}
}
