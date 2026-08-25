var cull_x = 1120;
var cull_y = 1200;

if (!init) {
	init = 1;
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_aqua);
	camanchorx = cam.x;
	camanchory = cam.y;

	with (npc_aqua) {
		entity_gravity = 0;
		timer = 0;
		vspeed = 0;
		hspeed = 0;
		gravity = 0;
		collision = 0;
		physics = 0;
		visible = true;
		image_speed = 0.25;
		animstate = 0;
		animstatetimer = 0;
		other.aqua_anchor_x = 160;
		other.aqua_anchor_y = 160;
		parallax_depth = 0;
	}

	var gm = scr_genmarker("jail_chute");

	if (instance_exists(gm)) {
		chute_marker = instance_create(gm.x, gm.y, obj_marker);
		chute_bg_marker = instance_create(gm.x, gm.y, obj_marker);

		with (chute_marker) {
			with (obj_castlereflect_manager)
				add_reflection(other.id);

			sprite_index = scr_84_get_sprite("spr_fcastle_jail_chute");
			image_speed = 0;
			image_index = 0;
			scr_platswap_init(self, true);
			scr_darksize();
		}

		with (chute_bg_marker) {
			sprite_index = scr_84_get_sprite("spr_fcastle_jail_chute");
			image_speed = 0;
			image_index = 1;
			scr_darksize();
		}
	}

	with (obj_slashpusher) {
		if (draw_yellow) {
			other.bounceflower = self;

			if (scr_flag_get_ext(1310, 0) == 0) {
				image_index = 0;
				angle = 90;
				directional = false;
				sprite_index = spr_plat_slashpusher;
				petal_sprite = 2675;
			}
		}
	}
}

if (con == 0 && scr_trigcheck_ext("initiate_combatscene", 910)) {
	global.interact = 1;
	con = 1;
}

if (con == 1 && instance_exists(obj_plat_player) && obj_plat_player.grounded) {
	con = 2;

	with (obj_darkcontroller)
		charcon = 0;

	with (obj_slashpusher) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_slashpusher_anchor) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_sinerbullet) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_npc) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_coin) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_bullet) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_castlereflect) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_custom_particle_system) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_spotlight_blocker) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_rosebush) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_floor) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_toyrope) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_solidblocksized) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_talkbubble) {
		if (x > cull_x && y > cull_y)
			instance_destroy();
	}

	with (obj_plat_floortex_FLOOR) {
		if (x > cull_x && y > cull_y) {
			if (instance_exists(front))
				instance_destroy(front);

			if (instance_exists(back))
				instance_destroy(back);

			instance_destroy();
		}
	}

	with (obj_plat_floor) {
		if (extflag == "becomesolid") {
			var block = instance_create(x, y, obj_plat_block);
			block.image_xscale = image_xscale;
			block.image_yscale = image_yscale;
			block.visible = false;
			instance_destroy();
			break;
		}
	}

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();

	with (obj_dialoguer_plat)
		instance_destroy();

	global.interact = 1;
	scr_get_plat_followers();
	c_plat_prepare_followers();

	with (obj_plat_npc)
		y = min(y, 960);

	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_aqua);
	var startcamx = camerax();
	var startcamy = cameray();
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, 14);
	c_pannable(true);
	c_plat_moveto(kr_actor, "cutykr1");
	c_plat_moveto(su_actor, "cutysu1");
	c_plat_moveto(ra_actor, "cutyra1");
	c_pan(cam.x, cam.y, camtime);
	c_wait(camtime);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_customfunc(function(arg0) {
		with (obj_plat_movemarker) {
			if (extflag == "cutysu1") {
				with (arg0[0]) {
					if (reach_timeout_timer >= reach_timeout) {
						x = other.x;
						y = other.y;
					}
				}
			} else if (extflag == "cutyra1") {
				with (arg0[1]) {
					if (reach_timeout_timer >= reach_timeout) {
						x = other.x;
						y = other.y;
					}
				}
			}
		}
	}, [su_actor, ra_actor]);
	c_plat_turn(kr_actor, "l");
	c_plat_turn(su_actor, "l");
	c_plat_turn(ra_actor, "l");
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Oh^1, howdy^1, y'all^1! Look what Aqua~2helped me do!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_96_0");
	c_facenext("aqua", 0);
	c_msgnextsubloc("~1* I helped^1, I helped!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_98_0");
	c_msgcmd("plat_animate", npc_aqua, 6007);
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* I'm tied down to this big ol'~2trambampoline.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_101_0");
	c_msgcmd("plat_animate", npc_aqua, 6119);
	c_msgnextsubloc("~1* And I'm gonna use my hidden~2technique.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_103_0");
	c_talk_wait();
	c_customfunc(function(arg0) {
		with (arg0) {
			scr_lerpvar("aqua_anchor_x", aqua_anchor_x, -160, 50, 2, "inout");
			scr_lerpvar("aqua_anchor_y", aqua_anchor_y, -160, 50, 2, "inout");
		}

		with (arg0.npc_aqua)
			scr_lerpvar("parallax_depth", 0, 0.3, 60);
	}, self);
	c_mus2("volume", 0, 40);
	c_wait(20);
	c_mus("free");
	c_customfunc(function() {
		scr_plat_barrier_enable();
		var gm = scr_genmarker("punishmentgun");
		var gun = instance_create(gm.x, gm.y - 100, obj_plat_enm_yellow_punishmentgun);
		punishgun = gun;

		with (gun) {
			on_phase_change = other.gun_phase_changed;
			scr_lerpvar("y", y, y + 80, 30, 1, "out");
			image_xscale = -2;
			scr_lerpvar("image_angle", 25, 90, 30, -1, "out");
		}

		with (obj_slashpusher) {
			if (draw_yellow)
				yellow_index = 6;
		}
	});
	c_pan(cam.x, cam.y - 100, camtime);
	c_wait(camtime);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Hyper Punishment Gun^1, to blow~2myself up!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_141_0");
	c_msgnextsubloc("~1* 'Course^1, it takes 120 seconds~2to charge.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_142_0");
	c_msgnextsubloc("~1* So I'm hopin' no one breaks it~2durin' that time.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_143_0");
	c_talk_wait();
	c_customfunc(function(arg0) {
		with (punishgun)
			scr_lerpvar("y", y, y + 20, arg0);

		with (obj_slashpusher) {
			if (draw_yellow)
				yellow_index = 0;
		}
	}, camtime);
	c_pan(cam.x, cam.y, camtime);
	c_wait(camtime);
	c_mus2("initloop", "castle_loop.ogg");
	c_mus2("volume", 1, 1);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 2 && !i_ex(obj_cutscene_master)) {
	con = 3;
	global.interact = 0;

	with (punishgun)
		con = 0;
}

if (con == 9) {
	con = 9.5;
	timer = 0;

	with (obj_slashpusher) {
		if (draw_yellow)
			yellow_index = 8;
	}

	scr_speaker("yellow");
	msgsetsubloc(0, "~1* Dang^1, it missed me!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_185_0");
	d_make_plat(1);
}

if (con == 9.5 && !d_plat_exists(0)) {
	timer++;

	if (timer >= 30) {
		global.heartx = obj_plat_camera.x - camerax();
		global.hearty = obj_plat_camera.y - cameray();
		scr_gameover();
	}
}

if (con <= 10 && instance_exists(punishgun) && punishgun.killed) {
	con = 10.1;
	scr_delay_var("con", 11, 8);
	global.interact = 1;

	with (obj_darkcontroller)
		charcon = 0;

	with (obj_plat_bulletred_rebounding) {
		stopped = true;
		con = -1;
	}
}

if (con == 11) {
	con = 12;
	global.flag[1454] = max(35, global.flag[1454]);

	with (obj_darkcontroller)
		charcon = 0;

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();

	with (obj_dialoguer_plat)
		instance_destroy();

	scr_get_plat_followers();
	c_plat_prepare_followers();
	ye = scr_setup_plat_actor(npc_yellow, "yellow");
	actor_count++;

	if (hurt_version) {
		with (obj_slashpusher) {
			if (draw_yellow)
				yellow_index = 3;
		}

		c_mus("free");
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* Stop!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_229_0");
		c_talk_wait();
		c_customfunc(function() {
			scr_plat_barrier_disable();

			with (obj_plat_enm_yellow_punishmentgun) {
				hit = 1;
				instance_destroy();
			}

			with (obj_plat_bulletred_rebounding)
				con = -1;
		});
		c_wait(30);
		c_plat_moveto(kr_actor, "cutykr1");
		c_plat_moveto(su_actor, "cutysu1");
		c_plat_moveto(ra_actor, "cutyra1");
		c_wait(10);
		c_customfunc(function() {
			with (obj_dw_fcastle_yellow_combat) {
				scr_lerpvar("aqua_anchor_x", -60, 160, 30, 2, "out");
				scr_lerpvar("aqua_anchor_y", -60, 140, 30, 6, "out");

				with (npc_aqua) {
					parallax_depth = 0.3;
					scr_lerpvar("parallax_depth", 0.3, 0, 30, 2, "out");
				}
			}

			with (obj_slashpusher) {
				if (draw_yellow) {
					draw_yellow = false;

					with (obj_dw_fcastle_yellow_combat) {
						npc_yellow.x = other.x;
						npc_yellow.y = other.y;

						with (npc_yellow) {
							force_animation(392);
							vspeed = -8;
							hspeed = -13;
							snd_play(snd_jump);
							visible = true;
							scr_plat_depthcast();
						}
					}
				}
			}
		});
		c_wait(20);
		c_plat_animate(npc_yellow, 2778);
		c_var_instance(npc_yellow, "image_speed", 0);
		c_var_instance(npc_yellow, "sprite_image_index", 0);
		c_plat_goal_reached(kr_actor);
		c_plat_goal_reached(su_actor);
		c_plat_goal_reached(ra_actor);
		c_plat_turn(kr_actor, "l");
		c_plat_turn(su_actor, "l");
		c_plat_turn(ra_actor, "l");
		c_wait(20);
		c_sel(ye);
		c_mus2("initloop", "meeting_flower_cowboy.ogg", 1);
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* Innocent people was hurt..^1. while~2I stood idly by./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_290_0");
		c_msgnextsubloc("~1* You three..^1. I'm sorry I let you~2get hit by knives./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_291_0");
		c_msgnextsubloc("~1* That's not what Justice is about!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_292_0");
		c_facenext("ralsei", "J");
		c_msgnextsubloc("\\EJ* That's right^1, Yellow./", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_294_0");
		c_facenext("yellow", 0);
		c_msgnextsubloc("~1* It ain't about blowin' yourself~2up!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_296_0");
		c_facenext("susie", "7");
		c_msgnextsubloc("\\E7* Yeah^1! It isn't!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_298_0");
		c_facenext("yellow", 0);
		c_msgnextsubloc("~1* It's about goin' to cartoon jail~2forever.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_300_0");
		c_spritenext(4169, 0, 0);
		c_msgfunc(function() {
			mus_volume(global.currentsong[1], 0, 1);
		});
	} else {
		c_wait(30);
		c_mus2("volume", 0, 40);
		c_plat_moveto(kr_actor, "cutykr1");
		c_plat_moveto(su_actor, "cutysu1");
		c_plat_moveto(ra_actor, "cutyra1");
		c_wait(10);
		c_plat_goal_reached(kr_actor);
		c_plat_goal_reached(su_actor);
		c_plat_goal_reached(ra_actor);
		c_plat_turn(kr_actor, "l");
		c_plat_turn(su_actor, "l");
		c_plat_turn(ra_actor, "l");
		c_wait(20);
		c_mus("free");
		c_customfunc(function() {
			with (obj_slashpusher) {
				if (draw_yellow)
					yellow_index = 6;
			}
		});
		c_customfunc(function() {
			with (obj_dw_fcastle_yellow_combat) {
				scr_lerpvar("aqua_anchor_x", -60, 160, 30, 2, "out");
				scr_lerpvar("aqua_anchor_y", -60, 100, 30, 6, "out");

				with (npc_aqua) {
					parallax_depth = 0.3;
					scr_lerpvar("parallax_depth", 0.3, 0, 30, 2, "out");
				}
			}

			with (obj_plat_camera) {
			}

			with (obj_plat_enm_yellow_punishmentgun) {
				scr_lerpvar("y", y, ystart + 20, 20, 1, "in");
				scr_lerpvar("shake", 0, 16, 20, 1, "in");
			}

			with (obj_plat_bulletred_rebounding)
				con = -1;
		});
		c_wait(24);
		c_customfunc(function() {
			snd_play(snd_bell_bounce_short);

			with (obj_plat_enm_yellow_punishmentgun) {
				scr_afterimage_grow();

				with (instance_create(x, y + 80, obj_animation)) {
					sprite_index = spr_hit_vfx;
					image_speed = 0.5;
					scr_darksize();
				}
			}
		});
		c_wait(20);
		c_customfunc(function() {
			with (obj_slashpusher) {
				if (draw_yellow)
					yellow_index = 7;
			}

			with (obj_plat_camera)
				shakey = 12;

			with (obj_plat_enm_yellow_punishmentgun)
				shake = 0;

			with (obj_plat_punishmentgun_ui)
				instance_destroy();

			with (obj_dw_fcastle_yellow_combat) {
				bouquet = instance_create(punishgun.x, punishgun.y + 80, obj_marker);

				with (bouquet) {
					snd_play(snd_ultraswing);
					sprite_index = spr_punishgun_bouquet;
					depth = other.punishgun.depth - 1;
					image_speed = 0;
					image_angle = 270;
					scr_darksize();
					var num = sprite_get_number(sprite_index) - 1;
					scr_lerpvar("image_index", 0, num, num * 2);
					var _leaf_spawner = instance_create(x, y, obj_leaf_confetti);
					var _bush = self;

					with (_leaf_spawner)
						scr_spritematch(_bush);

					_leaf_spawner.y += 20;
					_leaf_spawner.direction = 270;
					_leaf_spawner.spread = 170;
					_leaf_spawner.petals = true;
					_leaf_spawner.bottomless = true;
					_leaf_spawner.count = 12;
					_leaf_spawner.visible = false;
					_leaf_spawner.strength = 1;
					_leaf_spawner.depth = _bush.depth + 10;
				}
			}

			scr_plat_barrier_disable();
		});
		c_wait(10);
		c_snd_play(snd_applause_single);
		c_customfunc(function(arg0) {
			with (arg0) {
				image_xscale *= -1;
				force_animation(7316);
			}
		}, npc_aqua);
		c_wait(30);
		c_snd_play(snd_won);
		c_wait(60);
		c_plat_animate(npc_aqua, 4340);
		c_mus2("initloop", "meeting_flower_cowboy.ogg", 1);
		c_customfunc(function() {
			with (obj_slashpusher) {
				if (draw_yellow)
					yellow_index = 8;
			}
		});
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* I'm a failure^1. I couldn't even get~2punished right.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_426_0");
		c_facenext("ralsei", "Q");
		c_msgnextsubloc("\\EQ* Mr. Yellow..^1. hurting yourself isn't right./", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_428_0");
		c_facenext("aqua", 0);
		c_msgnextsubloc("~1* Uuuu^1, it isn't?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_430_0");
		c_msgcmd("plat_animate", npc_aqua, 6746);
		c_facenext("susie", "D");
		c_msgnextsubloc("\\ED* Nah^1. Getting hurt..^1. won't make anything better./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_433_0");
		c_talk_wait();
		c_customfunc(function() {
			with (obj_slashpusher) {
				if (draw_yellow) {
					draw_yellow = false;

					with (obj_dw_fcastle_yellow_combat) {
						npc_yellow.x = other.x;
						npc_yellow.y = other.y;

						with (npc_yellow) {
							force_animation(392);
							vspeed = -8;
							hspeed = -13;
							snd_play(snd_jump);
							visible = true;
							scr_plat_depthcast();
						}
					}
				}
			}
		});
		c_wait(20);
		c_plat_animate(npc_yellow, 5787);
		c_var_instance(npc_yellow, "image_speed", 0);
		c_var_instance(npc_yellow, "sprite_image_index", 0);
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* ..^1. oh^1, y'all are too kind^1, once~2again./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_461_0");
		c_msgnextsubloc("~1* I see the errors of my ways./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_462_0");
		c_sel(ye);
		c_spritenext(2778);
		c_msgnextsubloc("~1* No hurtin' myself no longer.~2Ain't no good./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_465_0");
		c_msgnextsubloc("~1* What's most important^1, is that I~2don't hurt no others./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_466_0");
		c_sel(ye);
		c_spritenext(5503);
		c_facenext("ralsei", "J");
		c_msgnextsubloc("\\EJ* Exactly!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_470_0");
		c_facenext("yellow", 0);
		c_msgfunc(function() {
			mus_volume(global.currentsong[1], 0, 1);
		});
		c_msgnextsubloc("~1* A menace like me..^1. belongs behind~2bars.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_475_0");
	}

	c_sel(ye);
	c_spritenext(2082, 0, 0);
	c_facenext("susie", "6");
	c_msgnextsubloc("\\E6* Huh?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_480_0");
	c_talk_wait();
	c_var_instance(npc_yellow, "image_speed", 0.4);
	c_plat_moveto(npc_yellow, "cutykr2", -40);
	c_plat_animate(npc_aqua, 8298);
	c_pannable(true);
	c_pan(camerax() - 400, cameray(), 90);
	c_var_instance(npc_aqua, "image_xscale", 2);
	c_wait(15);
	c_plat_moveto(kr_actor, "cutykr2");
	c_plat_moveto(su_actor, "cutysu2");
	c_plat_moveto(ra_actor, "cutyra2");
	c_plat_goal_reached(npc_yellow);
	c_var_instance(npc_yellow, "image_index", 0);
	c_var_instance(npc_yellow, "image_speed", 0);
	c_wait(1);
	c_customfunc(function(arg0) {
		with (arg0[0]) {
			force_animation(7924);
			hspeed = -3.1;
			vspeed = -15;
			scr_lerpvar("vspeed", vspeed, 14, 30);
			air_decel = 1;
			physics = 0;
			wallcollision = 0;
			scr_delay_var("depth", obj_dw_fcastle_yellow_combat.chute_bg_marker.depth - 1, 10);
		}
	}, [npc_yellow]);
	c_wait(35);
	c_var_instance(npc_yellow, "visible", 0);
	c_customfunc(function() {
		snd_play(snd_bottlepop);

		with (instance_create(npc_yellow.x + 10, npc_yellow.bbox_top - 40, obj_animation)) {
			sprite_index = spr_climb_dust;
			scr_darksize();
			vspeed = -6;
			image_yscale = -2;
			friction = 0.3;
			image_speed = 0.25;
		}
	});
	c_wait(22);
	c_plat_animate(npc_aqua, 6119);
	c_customfunc(function(arg0) {
		with (arg0[0]) {
			scr_lerpvar("aqua_anchor_x", aqua_anchor_x, -130, 30, 2, "inout");
			scr_lerpvar("aqua_anchor_y", aqua_anchor_y, 220, 40, -1, "inout");
		}
	}, [self]);
	c_var_instance(npc_yellow, "visible", 0);
	c_customfunc(function() {
		snd_play_delayed(631, 15, 0.9, 1);
		snd_play_delayed(631, 45, 0.7, 0.7);
		snd_play_delayed(631, 100, 0.4, 0.5);

		with (obj_plat_camera)
			scr_var_delay("shakex", 8, 15);

		with (obj_plat_camera)
			scr_var_delay("shakex", 4, 45);

		with (obj_plat_camera)
			scr_var_delay("shakex", 2, 100);
	});
	c_wait(20);
	c_sel(su);
	c_sprite(spr_susie_up_head_down);
	c_sel(ra);
	c_plat_turn(ra_actor, "r");
	c_var_instance(ra_actor, "physics", 0);
	c_addxy(0, -6);
	c_sprite(spr_ralsei_upleft_hanging);
	c_imageindex(0);
	c_imagespeed(0);
	c_plat_animate(npc_aqua, 7949);
	c_wait(20);
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* Uuuu^1, he's having fun on the~2slide!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_562_0");
	c_facenext("susie", "G");
	c_msgnextsubloc("\\EG* ..^1. well^1, uhh.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_564_0");
	c_facenext("ralsei", "U");
	c_msgnextsubloc("\\EU* At least^1, he's..^1. safe?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_566_0");
	c_spritenext(6920, 1, 0);
	c_facenext("aqua", 0);
	c_msgfunc(function() {
		npc_aqua.force_animation(6386);
	});
	c_msgnextsubloc("~1* Yes!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellow_combat_slash_Step_0_gml_572_0");
	c_talk_wait();
	c_plat_animate(npc_aqua, 6119);
	c_customfunc(function(arg0) {
		with (punishgun)
			instance_destroy();

		with (bouquet)
			instance_destroy();

		with (arg0[0]) {
			scr_lerpvar("aqua_anchor_x", aqua_anchor_x, -330, 50, 2, "inout");
			scr_lerpvar("aqua_anchor_y", aqua_anchor_y, aqua_anchor_y - 360, 60, -1, "inout");
		}
	}, [self]);
	c_var_instance(ra_actor, "physics", 1);
	c_plat_stop_animation(ra_actor);
	c_plat_stop_animation(su_actor);
	c_plat_turn(su_actor, "r");
	c_mus("free");
	c_wait(30);
	c_panobj(kr_actor, 17);
	c_customfunc(function() {
		with (obj_panner) {
			panx -= 14;
			finalx -= 14;
			pany = 4;
			finaly = obj_plat_camera.y - 236;
		}
	});
	c_wait(19);
	c_mus2("initloop", "flower_castle.ogg");
	c_mus2("volume", 1, 1);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 12 && !i_ex(obj_cutscene_master)) {
	con = 13;
	global.interact = 0;

	with (obj_plat_camera)
		cutscene = 0;

	with (npc_aqua)
		visible = 0;
}

if (global.pause_plat)
	exit;

if (con == 4)
	timer++;

if (con == 6)
	timer++;

if (i_ex(punishgun)) {
	if (flower_moves)
		flower_amp = scr_approach(flower_amp, 140, 3);
	else
		flower_amp = scr_approach(flower_amp, 0, 3);

	if (flower_amp > 0 || flower_timer > 0) {
		flower_timer++;

		if (bounceflower.lerptimer > 0)
			bounceflower.anchorx = bounceflower.xstart + (sin(flower_timer / 30) * flower_amp);
		else
			bounceflower.x = bounceflower.xstart + (sin(flower_timer / 30) * flower_amp);

		bounceflower.leaves.x = bounceflower.leaves.xstart + (sin((flower_timer + 5) / 30) * flower_amp);
	}

	if (gun_moves) {
		gun_amp = scr_approach(gun_amp, 200, 3);
	} else if (punishgun.movetype > 0) {
		if (gun_amp > 0)
			gun_amp = 9999;
	} else {
		gun_amp = scr_approach(gun_amp, 0, 3);
	}

	if (gun_amp > 0 || gun_timer > 0) {
		if (punishgun.movetype == 0) {
			gun_timer++;
			punishgun.x = punishgun.xstart + (sin(gun_timer / 20) * gun_amp);
			punishgun.target_angle = 180 + point_direction(punishgun.x, punishgun.y, bounceflower.anchorx, bounceflower.anchory);
		} else if (!punishgun.is_stunned) {
			if (gun_amp >= 9999) {
				var inc = 1 - ((punishgun.hp + 1) / punishgun.__max_hp);
				punishgun.x = scr_approach(punishgun.x, punishgun.xstart, inc * 15);
			} else {
				var gtlast = gun_timer % 120;
				var inc = 1 - ((punishgun.hp + 1) / punishgun.__max_hp);
				gun_timer += inc;
				var gt = gun_timer % 120;

				if (gt < 60) {
					if (gtlast >= 60)
						snd_play(snd_chain_extend, 1, 1.5);

					var xx = punishgun.x;
					punishgun.x = scr_approach(punishgun.x, punishgun.xstart - 200, inc * 15);

					if (xx != punishgun.x && punishgun.x == (punishgun.xstart - 200)) {
						punishgun.shake = 4;
						snd_play(snd_chain_extend, 1, 1.5);
					}
				} else {
					if (gtlast < 60)
						snd_play(snd_chain_extend, 1, 1.5);

					var xx = punishgun.x;
					punishgun.x = scr_approach(punishgun.x, punishgun.xstart + 200, inc * 15);

					if (xx != punishgun.x && punishgun.x == (punishgun.xstart + 200)) {
						punishgun.shake = 4;
						snd_play(snd_chain_extend, 1, 1.5);
					}
				}
			}

			punishgun.target_angle -= angle_difference(punishgun.target_angle, lerp(270, point_direction(punishgun.x, punishgun.y, bounceflower.anchorx, bounceflower.anchory) + 180, 0.5) + 90) * 0.2;
		} else {
			punishgun.target_angle -= angle_difference(punishgun.target_angle, 90) * 0.2;
		}
	}
}

var aqua_shoot = false;

if (aqua_shoot_state > 0 && aqua_shoot_timer > 0) {
	aqua_shoot_timer--;

	if (aqua_shoot_timer == 0) {
		aqua_shoot = true;
		aqua_shoot_timer = 10;
	}
}

with (npc_aqua) {
	if (instance_exists(other.npc_yellow))
		depth = other.npc_yellow.depth + 4;

	timer++;

	if (animstate < 2) {
		x = other.camanchorx + other.aqua_anchor_x;
		y = other.camanchory + other.aqua_anchor_y + (sin(degtorad(timer * 45 * image_speed)) * 8);
	}

	if ((timer % 4) == 0 && scr_onscreen_tolerance(self, 50))
		obj_dw_fcastle_yellow_combat.spawn_aqua_petals(parallax_x, parallax_y, depth + (1000 * parallax_depth), 0.3, parallax_depth);

	if (animstate == 1)
		animstatetimer++;

	if (aqua_shoot && sprite_draw != 2005) {
		var knife = instance_create(parallax_x, parallax_y, obj_plat_bulletred_rebounding);
		knife.direction = ((other.con - 5) * 30) + 280;
		knife.speed = 4;
		force_animation(2005);
		image_speed = 0;
		sprite_image_index = 0;
		scr_lerpvar("sprite_image_index", 3, 5, 3);
	} else if (aqua_shoot) {
		if (other.con == 4) {
			with (obj_plat_enm_yellow_punishmentgun) {
				talkcon = 13;
				event_user(10);
			}
		}

		force_animation(6119);
		image_speed = 0.25;
		other.aqua_shoot_state = 0;
		scr_lerpvar_instance(other.id, "aqua_anchor_x", other.aqua_anchor_x, other.aqua_anchor_x + 160, 30, 2, "in");
		scr_lerpvar_instance(other.id, "aqua_anchor_y", other.aqua_anchor_y, -160, 30, 4, "in");
	}
}
