if (!init) {
	with (obj_plat_fusumawall) {
		if (extflag == "lastfusuma")
			parallax = 0;
	}

	with (obj_plat_coin)
		scr_plat_depthcast();

	with (obj_castlereflect_manager) {
		add_reflection(other.npc_sign.marker);

		if (instance_exists(other.npc_seth_atstart))
			add_reflection(other.npc_seth_atstart.marker);

		if (instance_exists(other.npc_netskie_left)) {
			add_reflection(other.npc_netskie_left.marker);
			add_reflection(other.npc_netskie_right.marker);
			add_reflection(other.npc_orange_backtrack.marker);
		}
	}

	if (global.flag[1455] == 100) {
		with (obj_plat_fusumawall) {
			if (extflag == "lastfusuma")
				instance_destroy();

			if (extflag == "breakafter") {
				con = 1;
				destroyed = true;
				var li = ds_list_create();
				instance_place_list(x, y, 708, li, false);

				if (ds_list_size(li) > 0) {
					var i = ds_list_size(li) - 1;

					while (i >= 0) {
						if (ds_list_find_value(li, i).extflag == "shadowplatform")
							instance_destroy(ds_list_find_value(li, i));

						i--;
					}
				}

				ds_list_destroy(li);
			}
		}
	}

	init = 1;
	scr_miniface_init_flowers();

	with (obj_orange_puppet) {
		if (follow_mode == 0)
			image_alpha = 0;

		if (other.talkstartcon == 0) {
			image_alpha = 0;

			with (puppet) {
				x = 20;
				y = 15;
				image_xscale = 0.4;
				image_yscale = 0.4;
				angle = 0;
			}

			animinit = 0;
			puppetmovement = 0;
			preset = 0;
		}
	}

	if (talkstartcon == 2) {
		with (obj_orange_puppet)
			x = room_width * 8;

		with (npc_seth_atstart) {
			with (marker)
				instance_destroy();

			instance_destroy();
		}

		with (obj_trigger) {
			if (extflag2 == "early_disappear")
				instance_destroy();
		}
	}

	if (global.flag[1455] < 100) {
		with (obj_plat_floortex_FLOOR) {
			if (floor_layers[0] == "TILES_Grass_After")
				visible = 0;
		}

		with (obj_platswap_statue) {
			if (x > (0.5 * room_width) && !debug_only)
				visible = 0;
		}

		with (obj_plat_floor) {
			if (extflag == "after")
				instance_destroy();
		}
	} else {
		with (obj_solidblocksized_alt)
			instance_destroy();
	}

	if (scr_flag_get_ext(room_flag, fusuma_break_bit)) {
		with (obj_plat_fusumawall) {
			if (extflag == "permabreak")
				destroyed = true;
		}
	}
}

with (npc_sign) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_one");
		msgsetloc(0, "* The silhouette of truth drawn on the paper.../", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_194_0");
		msgnextloc("* Be careful not to let it bring you harm^1, oldbuddy./%", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_195_0");
		myinteract = 4;
		d_make();
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

if (ambient_talk_con == 0 && scr_trigcheck_ext("talk1", 912)) {
	ambient_talk_con = 1;
	ambient_talk_timer = 60;
}

if (talkstartcon == 0 && scr_trigcheck("talkstart")) {
	talkstartcon = 1;
	talkstarttimer = 0;
}

if (talkstartcon == 1) {
	talkstarttimer++;

	if (talkstarttimer == 1) {
		with (npc_seth_atstart)
			markerstick = false;
	}

	if (talkstarttimer == 15) {
		with (npc_seth_atstart.marker)
			scr_shakeobj(undefined, 6);

		make_seth_bubble(stringsetloc("Got it?", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_242_0"), npc_seth_atstart.x, npc_seth_atstart.y - 20, npc_seth_atstart);
	}

	if (talkstarttimer == 60) {
		with (obj_orange_puppet) {
			with (puppet) {
				image_xscale = 0.4;
				image_yscale = 0.4;
				targx = x;
				targy = 24;
				targxscale = 0.42;
				targyscale = 0.38;
				targangle = 4;
				xscalelerp = 0.2;
				yscalelerp = 0.2;
			}

			eye.x = 102;
			eye.y = 116;
			animinit = 0;
			puppetmovement = 2;
			preset = 8;
		}

		var loc = findspriteinfo(spr_pt1, "bubbleLocs", #C4FF3A);
		make_orange_bubble(stringsetloc("Pfft, I was#ALREADY#gonna OMEGA!", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_268_0"), false, loc);
	}
}

if (talkstartcon < 2 && scr_trigcheck("talkend")) {
	if (talkstartcon == 1) {
		with (orange_bubble)
			instance_destroy();

		with (seth_bubble)
			instance_destroy();
	}

	with (npc_seth_atstart) {
		with (marker)
			instance_destroy();

		instance_destroy();
	}

	global.flag[1455] = max(global.flag[1455], 40);

	with (obj_orange_puppet)
		x = room_width * 8;

	talkstartcon = 2;
}

if (ambient_talk_con > 0 && ambient_talk_con < 9 && i_ex(obj_plat_player)) {
	if (!d_plat_exists(3)) {
		ambient_talk_timer++;

		if (ambient_talk_con == 4) {
			ambient_talk_timer -= 0.5;
			scr_flag_set_ext(room_flag, green_conversation_bit, 1);
		}

		if (ambient_talk_timer >= 60) {
			ambient_talk_con++;
			ambient_talk_timer = 0;
		}
	}
}

if (scr_trigcheck_ext("orangecon_" + string(orange_ambient_con + 1), 912)) {
	orange_ambient_con++;
	global.flag[1455] = orange_ambient_con + 40;

	if (orange_ambient_con == 1) {
		with (obj_orange_puppet) {
			x = room_width * 8;

			if (extflag == "orange_3") {
				x = xstart;
				y = ystart;
				follow_mode = 2;
				extflag = "orange_3";
				background_only = true;
				image_alpha = 0;

				with (puppet) {
					x = -20;
					y = -40;
					image_xscale = 1;
					image_yscale = 1;
					angle = 15;
				}

				preset = 1;
				puppetmovement = 0;
				animinit = 0;
			}
		}

		var loc0 = findspriteinfo(spr_pt1, "bubbleLocs", #4732FF, undefined, 1);
		orangebub(orange_message_back, loc0);
	}

	if (orange_ambient_con == 2) {
		orangebub(orange_message_ignore, {
			x: 2320,
			y: 2270
		}, 1);

		with (obj_orange_puppet) {
			x = room_width * 8;

			if (extflag == "orange_1") {
				image_alpha = 0;
				setxy(xstart, ystart);

				with (puppet) {
					x = -10;
					y = 0;
					image_xscale = 0.75;
					image_yscale = 0.75;
					angle = 30;
				}

				preset = 6;
				puppetmovement = 0;
				animinit = 0;
			}
		}
	}

	if (orange_ambient_con == 3) {
		orangebub(orange_message_serious, {
			x: 2320,
			y: 1750
		}, 1);

		with (obj_orange_puppet) {
			x = room_width * 8;

			if (extflag == "orange_2") {
				image_alpha = 0;
				setxy(xstart, ystart);

				with (puppet) {
					x = -60;
					y = 10;
					image_xscale = 0.83;
					image_yscale = 0.83;
					angle = 30;
				}

				preset = 1;
				puppetmovement = 0;
				animinit = 0;
			}
		}
	}

	if (orange_ambient_con == 4) {
		orangebub(orange_message_omega, {
			x: 1320,
			y: 1850
		}, 1);

		with (obj_orange_puppet) {
			going_omega = true;
			omega_alpha = 1;
			x = room_width * 8;

			if (extflag == "orange_4") {
				image_alpha = 0;
				setxy(xstart, ystart);

				with (puppet) {
					x = 80;
					y = -50;
					image_xscale = 0.83;
					image_yscale = 0.83;
					angle = -30;
				}

				preset = 1;
				puppetmovement = 0;
				animinit = 0;
			}
		}
	}

	if (orange_ambient_con == 5) {
		with (obj_orange_puppet) {
			going_omega = true;
			omega_alpha = 1;
			omega_speed = 2;
			x = room_width * 8;

			if (extflag == "orange_5") {
				image_alpha = 0;
				setxy(xstart, ystart);

				with (puppet) {
					x = 80;
					y = -50;
					image_xscale = 0.83;
					image_yscale = 0.83;
					angle = -30;
				}

				preset = 1;
				puppetmovement = 0;
				animinit = 0;
			}
		}
	}
}

if (scr_trigcheck_ext("drop ralsei", 912)) {
	with (obj_plat_follower)
		drop_off_platform_mode(true);

	with (npc_aqua)
		visible = true;

	with (npc_seth)
		visible = true;
}

var cull_y = 920;

if (cutscenecon == 0 && scr_trigcheck_ext("cutscene", 912) && obj_plat_player.grounded && global.flag[1455] < 50) {
	cutscenecon = 1;

	with (npc_aqua)
		visible = true;

	with (npc_seth)
		visible = true;

	with (obj_plat_bulletred_shuriken) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_plat_fusumawall) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_orange_puppet) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_castlereflect) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_plat_coin) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_custom_particle_system) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_spotlight_blocker) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_plat_floor) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_plat_toyrope) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_solidblocksized) {
		if (y > cull_y)
			instance_destroy();
	}

	with (obj_plat_floortex_FLOOR) {
		if (y > cull_y) {
			if (instance_exists(front))
				instance_destroy(front);

			if (instance_exists(back))
				instance_destroy(back);

			instance_destroy();
		}
	}

	scr_delay_var("cutscenecon", 2, 1);
	global.interact = 1;

	with (obj_darkcontroller)
		charcon = 0;

	snd_volume(global.currentsong[1], 0, 30);

	with (obj_dialoguer_plat)
		instance_destroy();

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	actor_count++;
	aq = scr_setup_plat_actor(npc_aqua, "aqua");
	actor_count++;
	se = scr_setup_plat_actor(npc_seth, "seth");
	scr_get_plat_followers();
	c_mus2("volume", 0, 14);
	c_pannable(true);
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_lime);
	var startcamx = camerax();
	var startcamy = cameray();
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, 8);
	c_plat_moveto(kr_actor, "cutbkr1");
	c_plat_moveto(su_actor, "cutbsu1");
	c_plat_moveto(ra_actor, "cutbra1");
	c_msgside("bottom");
	c_pan(cam.x, cam.y, camtime);
	c_wait(max(camtime, 15));
	c_var_instance(npc_aqua, "con", 1);
	c_var_instance(npc_aqua, "timer", 0);
	c_var_lerp_instance(npc_aqua, "x_anchor", npc_aqua.x_anchor, npc_aqua.x_anchor - 120, 45, 1, "out");
	c_var_lerp_instance(npc_aqua, "y_anchor", npc_aqua.y_anchor, npc_aqua.y_anchor + 320, 55, -1, "out");
	c_wait(15);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_plat_turn(kr_actor, "r");
	c_plat_turn(su_actor, "r");
	c_plat_turn(ra_actor, "r");
	c_wait(5);
	c_lerpvar_instance(npc_seth, "sprite_image_index", 0, 8, 16);
	c_wait(16);
	c_mus("free");
	c_customfunc(scr_musicer, "meeting_flower.ogg");
	c_speaker("seth");
	c_msgsetsubloc(0, "~1* I really have to do everything~2myself^1, don't I...?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_545_0");
	c_talk_wait();
	c_customfunc(function() {
		with (obj_orange_puppet) {
			going_omega = false;
			omega_alpha = 0;
		}

		with (npc_aqua) {
			if (con == 1) {
				con = 2;
				force_animation(7736);

				if (timer >= 225 && timer < 305) {
					with (manager) {
						with (su_actor) {
							x -= 6;
							force_animation(7235, 8);
							scr_script_delayed(turn, 8, true);
						}

						with (ra_actor) {
							turn(true);
							x -= 6;
							force_animation(1569, 8);
						}
					}
				}

				timer = 0;
			}
		}
	});
	c_plat_turn(npc_seth, "r");
	c_sel(se);
	c_sprite(spr_seth_point);
	c_addxy(-12, 0);
	c_imagespeed(0.25);
	c_imageindex(0);
	c_wait(10);
	c_imagespeed(0);
	c_speaker("seth");
	c_msgsetsubloc(0, "~1* I realize last time we lost~2because you could ACT!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_584_0");
	c_msgnextsubloc("~1* So this time..^1. it's time for my~2counter-tactic!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_587_0");
	c_spritenext(90, 0, 0);
	c_talk_wait();
	c_wait(10);
	c_sel(aq);
	c_sprite(spr_enemy_aqua_hurt);
	c_sel(se);
	c_sprite(spr_seth_point);
	c_imagespeed(0.25);
	c_imageindex(0);
	c_wait(10);
	c_imagespeed(0);
	c_msgsetsubloc(0, "~1* Infinite Invincible ACT-less~2Eternal SEEING DOUBLE!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_604_0");
	c_msgfunc(function() {
		snd_free(global.currentsong[0]);
		scr_plat_barrier_enable();
		scr_plat_barrier_toggle_vertical(true);
		snd_play(snd_spearrise);
		var genmarker = scr_genmarker("glasses");
		var miniboss = instance_create(genmarker.x, genmarker.y, obj_plat_enm_sethglasses_miniboss);

		with (miniboss) {
			con = -1;
			scr_depth();

			with (ral_hook_left)
				scr_depth(self, 260);

			with (ral_hook_right)
				scr_depth(self, 260);

			scr_lerpvar("y", y, y + 120, 30, -1, "out");
		}
	});
	c_talk_wait();
	c_sel(aq);
	c_sprite(spr_enemy_aqua_spin);
	c_customfunc(function() {
		with (npc_aqua) {
			scr_lerpvar("x_anchor", x_anchor, other.npc_seth.x - 30, 30, 2, "inout");
			scr_lerpvar("y_anchor", y_anchor, other.npc_seth.y - 4, 30, 2, "inout");
		}
	});
	c_wait(30);
	c_snd_play(snd_item);
	c_sel(se);
	c_sprite(spr_seth_climb_up);
	c_imagespeed(0);
	c_imageindex(0);
	c_var_instance(npc_seth, "con", 1);
	c_customfunc(function() {
		with (npc_seth) {
			physics = 0;
			wallcollision = 0;
			entity_gravity = 0;
			gravity = 0;
			hspeed = 0;
			vspeed = 0;
			depth = obj_plat_player.depth + 10000;
			scr_lerpcol("true_image_blend", 16777215, 8421504, 30);
		}

		with (npc_aqua) {
			scr_lerpvar("x_anchor", x_anchor, x_anchor + 150, 30, 2, "inout");
			scr_lerpvar("y_anchor", y_anchor, y_anchor - 110, 30, 2, "inout");
			scr_lerpcol("true_image_blend", 16777215, 8421504, 30);
			con = 3;
			physics = 0;
			force_animation(7736);
			depth = obj_plat_player.depth + 10001;
		}
	});
	c_wait(30);
	c_speaker("opuppet");
	c_msgsetsubloc(0, "~1* And I'll help!/%", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_669_0");
	c_msgfunc(function() {
		with (obj_orange_puppet) {
			if (extflag == "orange_6")
				obj_dw_fcastle_obscured_bullets.bossorange = id;
			else
				instance_destroy();
		}

		bossorangeactingpatterns[0]();
	});
	c_talk_wait();
	c_wait(20);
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

if (cutscenecon == 2 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	cutscenecon = 3;

	with (obj_plat_enm_sethglasses_miniboss)
		con = 0;

	scr_speaker("seth");
	msgsetsubloc(0, "~1* Aqua^1, GO!!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_obscured_bullets_slash_Step_0_gml_725_0");
	d_make_plat(0, 1, undefined, undefined, 1);
}

if (cutscenecon == 3) {
	if (!i_ex(obj_plat_enm_sethglasses_miniboss))
		cutscenecon = 4;
}

if (cutscenecon == 4) {
	cutscenecon = 4.1;

	with (obj_ch5_DWCR02)
		start_cutscene();

	scr_plat_barrier_disable();
}

var ys = array_get(scr_platswap_yscale(), 0) > 0.5;

if (ys != last_yscale) {
	if (ys == 1) {
		with (npc_netskie_left) {
			with (marker)
				scr_plat_depthcast();
		}

		with (npc_orange_backtrack) {
			with (marker)
				scr_plat_depthcast();
		}

		with (npc_netskie_right) {
			with (marker)
				scr_plat_depthcast();
		}
	} else {
		with (npc_netskie_left)
			scr_depth(marker, -100);

		with (npc_orange_backtrack)
			scr_depth(marker, -100);

		with (npc_netskie_right)
			scr_depth(marker, -100);
	}
}

last_yscale = ys;

with (npc_orange_backtrack) {
	if (!global.pause_plat) {
		timer += 1;

		if ((timer % 2) == 0)
			x += (((floor(timer / 2) % 2) - 0.5) * 4);
	}
}
