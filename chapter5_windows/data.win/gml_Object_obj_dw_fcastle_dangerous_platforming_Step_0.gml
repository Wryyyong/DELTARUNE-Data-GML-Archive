if (!init) {
	init = 1;
	scr_miniface_init_flowers();

	with (npc_blue_punish) {
		force_animation(6415);
		image_speed = 0;
		image_xscale = -2;
	}

	with (npc_blue_rails) {
		force_animation(1366);
		image_speed = 0;
		turn(false);
		scr_plat_wallcast();
		depth += 400;
	}

	with (npc_blue_socks) {
		scr_plat_wallcast();
		depth += 400;
	}

	with (npc_shi) {
		scr_plat_wallcast();
		depth += 400;
	}

	with (npc_punishmentgun_wreck)
		scr_plat_wallcast();

	if (global.flag[1454] < 40) {
		var gm = scr_genmarker("no_early_jump");

		with (gm) {
			var block = instance_create(x, y, obj_plat_block);

			with (block) {
				image_yscale = 6;
				visible = 0;
			}
		}

		remove_evidence();

		with (obj_plat_sinerbullet) {
			if (amp == 88)
				instance_destroy();
		}
	} else if (global.flag[1454] < 100) {
		if (global.flag[1454] >= 70) {
			with (npc_papers) {
				with (shine)
					instance_destroy();

				x += 10000;
			}
		}

		with (obj_plat_sinerbullet)
			instance_destroy();
	} else {
	}

	if (global.flag[1454] < 35) {
		remove_blue_markers();

		with (obj_slashpusher) {
			if (index == 8) {
				performs_culling_checks = false;
				is_culled = false;
				player_slashable = false;
			}
		}
	} else if (global.flag[1454] < 40) {
		remove_blue_markers();
		remove_yellow_markers();
	} else if (global.flag[1454] < 45) {
		remove_blue_markers_stepped();

		if (global.flag[1454] >= 42)
			make_blue_platform();

		remove_yellow_markers();
	} else {
		if (global.flag[1454] == 45) {
			with (obj_slashpusher) {
				if (x > 3940 && x < 4140) {
					closed = true;
					closed_state = 1;
					su_act.blocked = true;
					sprite_index = spr_plat_slashpusher_semiclosed;
				}
			}
		}

		make_blue_platform();
		remove_yellow_markers();
		remove_blue_markers();
	}

	with (npc_yellow)
		bouncer = collision_rectangle(x - 40, y - 40, x + 40, y + 400, obj_slashpusher, false, true);

	sceneitems = [npc_seth, npc_aqua, npc_papers, npc_book, npc_tracks, marker_paper, npc_notevidencepapers, npc_sign];

	with (obj_castlereflect_manager) {
		if (instance_exists(other.npc_sign))
			add_reflection(other.npc_sign.marker);

		if (instance_exists(other.npc_seth))
			add_reflection(other.npc_seth.marker);

		if (instance_exists(other.npc_aqua))
			add_reflection(other.npc_aqua.marker);

		if (instance_exists(other.npc_blue_ribbons))
			add_reflection(other.npc_blue_ribbons);

		if (instance_exists(other.npc_seth_atgun))
			add_reflection(other.npc_seth_atgun);

		add_sprite_offset(3179, -20, 0);
		add_sprite_offset(4169, -34, 0);
		add_sprite_offset(7502, -4, 0);
	}
}

if (!got_payoff && wall_jumps > 1 && global.flag[1454] >= 40 && scr_trigcheck_ext("went_over_wall", 910)) {
	got_payoff = true;
	scr_flag_set_ext(_ROOM_STATE_FLAG, _PAYOFF_BIT, 1);
	scr_speaker("susie");
	msgsetsubloc(0, "\\E9* See^1? Knew we could get over this wall.", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_112_0");
	scr_anyface_next("ralsei", "2");
	msgnextsubloc("\\E2* (..^1. well^1, I can't mind seeing her so happy.)", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_114_0");
	d_make_plat(0, 1);
}

if (i_ex(npc_yellow) && !i_ex(npc_yellow.bouncer)) {
	with (npc_yellow) {
		image_speed = 0;

		if (!fall && vspeed > 0)
			vspeed = 0;

		if (timer > 0)
			timer--;

		if (place_meeting(x, y, obj_slashpusher) && timer == 0) {
			timer = 10;
			fall = false;

			with (obj_slashpusher) {
				if (yellow_bouncer) {
					event_user(0);
					other.bouncer = id;
				}
			}
		}
	}
}

var _yellow_yoff = 0;
var _yellow_xoff = 0;

if (i_ex(npc_yellow_hat)) {
	with (npc_yellow) {
		if (!global.pause_plat) {
			if (bouncecon == 0)
				timer++;
			else if (bouncecon == 2)
				timer--;

			timer = clamp(timer, 0, 12);
			vspeed = 0;
			var _leap = scr_ease_out(timer / 12, 3) * 190;
			y = bouncer.ystart - _leap;

			if (bouncecon == 0) {
				if (timer == 9) {
					other.npc_yellow_hat.image_index = 1;
					sprite_image_index = 1;

					with (other.npc_gun)
						cooldown = 0;

					other.hat_timer = 0;
				}

				if (timer >= 12) {
					bouncecon = 1;
					scr_shakeobj();
				}
			}

			if (timer == 0 && bouncecon == 2) {
				bouncecon = 0;

				with (bouncer) {
					if (yellow_bouncer)
						event_user(0);
				}
			}

			if (bouncecon == 2 && timer == 1)
				sprite_image_index = 0;
		}

		_yellow_yoff = sprite_offset_y * image_yscale;
		_yellow_xoff = sprite_offset_x * image_xscale;
	}
}

if (i_ex(npc_yellow) && !global.pause_plat) {
	with (npc_yellow_hat) {
		var _npc_yellow = other.npc_yellow;
		var _yellow_timer = other.npc_yellow.timer;

		if (_yellow_timer == 12)
			timer = 18;

		var _fall = other.npc_yellow.bouncer.ystart - (scr_ease_out(timer / 18, 3) * 190);

		if (other.npc_yellow.sprite_image_index == 1)
			image_index = 1;
		else if (other.npc_yellow.y < _fall)
			image_index = 0;

		y = min(other.npc_yellow.y, _fall) - _yellow_yoff;

		if (timer > 0)
			timer--;

		x = other.npc_yellow.x - _yellow_xoff;
	}
}

if (hat_timer >= 0 && !global.pause_plat && instance_exists(npc_yellow_hat) && instance_exists(npc_yellow_hat_b) && instance_exists(npc_yellow)) {
	npc_yellow_hat_b.visible = true;
	var _hit = 2;
	npc_yellow_hat_b.x = lerp(npc_gun.x - 10, npc_yellow_hat.x, hat_timer / _hit);
	npc_yellow_hat_b.y = npc_gun.y + 10;
	npc_yellow_hat_b.depth = npc_gun.depth;

	if (hat_timer >= _hit)
		npc_yellow_hat.y = npc_yellow_hat_b.y;

	if (hat_timer >= _hit) {
		if (hat_timer == _hit && scr_onscreen(npc_yellow))
			snd_play(snd_item, 0.2);

		npc_yellow_hat_b.visible = false;
		npc_yellow_hat.sprite_index = spr_yellow_hat_scrunch;
		npc_yellow_hat.image_index = clamp(hat_timer - _hit, 0, 5);
	}

	if (npc_yellow_hat.image_index == 4) {
		image_xscale = 0.5;
		image_yscale = 4;
	} else {
		image_xscale = 2;
		image_yscale = 2;
	}

	if (npc_yellow_hat.image_index == 4 && instance_exists(npc_yellow)) {
		npc_yellow.bouncecon = 2;
		var bul = instance_create(npc_yellow_hat.x, npc_yellow_hat.y, obj_plat_bulletblue_yellowhat);
		bul.despawn_in_ow_mode = false;
	}

	hat_timer++;

	if (npc_yellow_hat.image_index == 5) {
		npc_yellow_hat.sprite_index = spr_yellow_sit_left_shakehead_hat;
		npc_yellow_hat.image_index = 1;
		npc_yellow_hat_b.sprite_index = spr_yellow_hat;
		hat_timer = -1;
	} else if (npc_yellow_hat.sprite_index == spr_yellow_hat_scrunch) {
		npc_yellow_hat.y += 10;
	}
}

if (i_ex(npc_gun)) {
	with (npc_gun) {
		if (!global.pause_plat) {
			cooldown--;

			if (cooldown <= 0) {
				if (collision_rectangle(marker.x - 80, marker.y + 40, marker.x - 20, marker.y + 41, obj_plat_npc, false, true)) {
					cooldown = 30;
					marker.image_index = 1;

					with (marker) {
						scr_delay_var("image_index", 0, 8);
						scr_shakeobj();
					}
				}
			}
		}
	}
}

if (instance_exists(yellow_bubble)) {
	yellow_bubble.tx = yellow_bubble.tail_target.x + yellow_bubble.xoffset;
	yellow_bubble.ty = yellow_bubble.tail_target.y + yellow_bubble.yoffset;
}

if (having_fun == 0) {
	if (scr_trigcheck_ext("toomuchfun", 910)) {
		having_fun = 1;
		funtexttimer = 0;
		var gm = scr_genmarker("toomuchfun");
		make_bubble(npc_yellow, gm.x, gm.y, 0, -90, stringsetloc("Ohh, bouncin'...#It's too fun#to punish me.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_310_0"), 65535);
	}
} else if (having_fun == 1) {
	if (!global.pause_plat)
		funtexttimer++;

	if (funtexttimer == 300) {
		with (yellow_bubble)
			instance_destroy();

		var gm = scr_genmarker("toomuchfun");
		make_bubble(npc_yellow, gm.x, gm.y, 0, -90, stringsetloc("... it's also#too laggy#to punish anything.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_321_0"), 65535);
	}

	if (scr_trigcheck_ext("toomuchfun_stop", 910)) {
		having_fun = 2;

		with (yellow_bubble)
			instance_destroy();
	}
}

if (having_fun == 2) {
	if (scr_trigcheck_ext("yellow_rail_scene", 910)) {
		having_fun = 3;
		funtexttimer = 0;
		var gm = scr_genmarker("railscene");

		with (npc_yellow)
			instance_destroy();

		with (npc_yellow_hat)
			instance_destroy();

		with (npc_yellow_hat_b)
			instance_destroy();

		make_bubble(npc_yellow_rails, gm.x, gm.y, 25, -6, stringsetloc("Hmm, lyin' down on the tracks...#it's too comfortable.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_339_0"), 65535);
	}
} else if (having_fun >= 3) {
	if (!global.pause_plat)
		funtexttimer++;

	if (funtexttimer == 300) {
		with (yellow_bubble)
			instance_destroy();

		var gm = scr_genmarker("railscene");
		make_bubble(npc_yellow_rails, gm.x, gm.y, 25, -6, stringsetloc("... 'sides, I ain't know#what happens next.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_350_0"), 65535);
	}

	if (scr_trigcheck_ext("yellow_rail_scene_stop", 910)) {
		having_fun = 4;

		with (yellow_bubble)
			instance_destroy();
	}
}

if (yellow_pan_scene_con == 0 && scr_trigcheck("yellow_pan_scene")) {
	global.interact = 1;
	yellow_pan_scene_con = 1;
}

if (yellow_pan_scene_con == 1) {
	yellow_pan_scene_con = 2;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var yepos = findspriteinfo(spr_yellow_walk_right, undefined, c_red);
	ye = actor_count + 1;
	yellow_actor = scr_actor_quick_setup(yepos, ye, "yellow");
	var campos = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	c_sel(ye);
	c_imagespeed(0);
	c_imageindex(0);
	c_pannable(1);
	c_sel(kr);
	c_facing("l");
	c_sel(ra);
	c_facing("l");
	c_sel(su);
	c_facing("l");
	c_pan(campos.x, cameray(), 30);
	c_wait(30);
	c_msgside("bottom");
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Hey^1, y'all^1. Kind of a DIY~2situation in here./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_396_0");
	c_msgnextsubloc("~1* Just gotta find a way to blow~2myself up./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_397_0");
	c_talk_wait();
	c_sel(ye);
	c_sprite(spr_yellow_sad_walk_right);
	c_imageindex(0);
	c_imagespeed(0);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* I deserve it.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_407_0");
	c_talk_wait();
	c_panobj(kr_actor, 30);
	c_wait(30);
	c_msgside("top");
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* Kris^1, after him!/%", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_416_0");
	c_talk_wait();
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_terminatekillactors();
}

if (yellow_pan_scene_con == 2 && !i_ex(obj_cutscene_master)) {
	global.flag[leftplot] = 31;
	yellow_pan_scene_con = 3;
	global.interact = 0;
}

event_user(9);
debug_print_persistent("bsc", string(blue_sequence_con));
var this_sequence = __BLUE_SEQ_GUN;
var next_sequence = __BLUE_SEQ_RAILS;

if (blue_sequence_con == 0 && scr_trigcheck_ext("blue_punish", 910)) {
	global.interact = 1;
	blue_sequence_con = this_sequence + 1;
}

if (blue_sequence_con == (this_sequence + 1)) {
	blue_sequence_con = this_sequence + 2;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();

	with (obj_dialoguer_plat)
		instance_destroy();

	scr_get_plat_followers();
	c_plat_prepare_followers();
	actor_count++;
	bl = scr_setup_plat_actor(npc_blue_punish, "blue");
	c_plat_moveto(kr_actor, "cutbkr1");
	c_plat_moveto(su_actor, "cutbsu1");
	c_plat_moveto(ra_actor, "cutbra1");
	c_wait(10);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_wait(15);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_imageindex(0);
	c_imagespeed(0);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_unhappy);
	c_imageindex(0);
	c_imagespeed(0);
	c_sel(kr);
	c_sprite(spr_kris_plat_idle_windl);
	c_imageindex(0);
	c_imagespeed(0);
	c_speaker("blue");
	c_msgsetsubloc(0, "~1* That's strange..^1. I can't find~2Yellow anywhere.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_484_0");
	c_msgnextsubloc("~1* Only..^1. pieces of a giant gun.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_485_0");
	c_msgnextsubloc("~1* ..^1. and signs..^1. of a struggle./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_486_0");
	c_facenext("susie", "G");
	c_msgnextsubloc("\\EG* Weird^1. Maybe someone was trying to^1, uh^1, help him?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_488_0");
	c_sel(su);
	c_spritenext(2573);
	c_msgfunc(function() {
		su_actor.image_xscale *= -1;
	});
	c_facenext("bluef", "2");
	c_msgnextsubloc("\\E2* .../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_495_0");
	c_sel(bl);
	c_spritenext(2023);
	c_msgfunc(npc_blue_punish.turn, false);
	c_facenext("susie", "K");
	c_msgnextsubloc("\\EK* What do we feel on that^1. Vibe^1? Kris?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_500_0");
	c_sel(su);
	c_spritenext(1876, 0, 0);
	c_msgfunc(function() {
		su_actor.image_xscale *= -1;
	});
	c_facenext("bluef", "3");
	c_msgnextsubloc("\\E3* I think..^1. I'd like to look a bit more./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_507_0");
	c_talk_wait();
	c_pannable(1);
	c_panspeed(8, 0, 15);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_sel(bl);
	c_sprite(spr_blue_walk_r);
	c_plat_moveto(npc_blue_punish, "cutblu2");
	c_plat_turn(npc_blue_punish, "r");
	c_var_instance(npc_blue_punish, "movespeed", 6);
	c_imagespeed(0.25);
	c_wait(4);
	c_sel(bl);
	c_sprite(spr_blue_poses_2);
	c_imageindex(2);
	c_imagespeed(0);
	c_customfunc(function() {
		with (npc_blue_punish) {
			vspeed = -20;
			snd_play(snd_petaldrain, 1, 1.25);
		}
	});
	c_wait(4);
	c_customfunc(make_blue_platform);
	c_wait_if(npc_blue_punish, "vspeed", ">", 0);
	c_sprite(spr_blue_walk_r);
	c_imageindex(0);
	c_wait_if(npc_blue_punish, "grounded", ">", 0);
	c_sprite(spr_blue_poses_2);
	c_customfunc(function() {
		with (obj_blue_platform)
			custom_landed = true;
	});
	c_imageindex(3);
	c_plat_moveto(npc_blue_punish, "");
	c_wait(24);
	c_sprite(spr_blue_walk_r);
	c_plat_moveto(npc_blue_punish, "cutblu2");
	c_imagespeed(0.25);
	c_wait(10);
	c_sprite(spr_blue_poses_2);
	c_imageindex(2);
	c_imagespeed(0);
	c_customfunc(function() {
		with (obj_blue_platform)
			custom_landed = false;

		with (npc_blue_punish) {
			vspeed = -16;
			snd_play(snd_petaldrain, 1, 1.25);
		}
	});
	c_wait(30);
	c_panobj(kr_actor, 14);
	c_customfunc(function() {
		with (obj_panner) {
			panx += 14;
			finalx += 14;
			pany = 4;
			finaly = obj_plat_camera.y - 236;
		}
	});
	c_wait(15);
	c_plat_stop_animation(su_actor);
	c_plat_stop_animation(ra_actor);
	c_wait(5);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (blue_sequence_con == (this_sequence + 2) && !i_ex(obj_cutscene_master)) {
	blue_sequence_con = next_sequence;
	global.interact = 0;
	global.flag[1454] = 42;
}

this_sequence = next_sequence;
next_sequence = __BLUE_SEQ_SOCKS;

if (blue_sequence_con == this_sequence && scr_trigcheck_ext("blue_rails", 910)) {
	make_bubble(npc_blue_rails, npc_blue_rails.x - 20, npc_blue_rails.y - 120, -10, -50, stringsetloc("Yellow's corn-scented rope...#left on the tracks?", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_592_0"), 16711680);
	blue_sequence_con = next_sequence;
	global.flag[1454] = 43;
}

this_sequence = next_sequence;
next_sequence = __BLUE_SEQ_RIBBON;

if (blue_sequence_con == this_sequence && scr_trigcheck_ext("blue_socks", 910)) {
	make_bubble(npc_blue_socks, npc_blue_socks.x - 20, npc_blue_socks.y - 160, -10, -80, stringsetloc("... hat expansion.#That can't be good.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_607_0"), 16711680);
	blue_sequence_con = next_sequence;
	global.flag[1454] = 44;
}

this_sequence = next_sequence;
next_sequence = 100;

if (blue_sequence_con == this_sequence && scr_trigcheck("blue_ribbon")) {
	with (npc_blue_ribbons) {
		vspeed = 4;
		image_speed = 0.25;
	}

	blue_sequence_con = next_sequence;
	global.flag[1454] = 45;
}

with (npc_blue_ribbons)
	visible = array_get(scr_platswap_yscale(), 0) < 0.5;

var yscale = array_get(scr_platswap_yscale(), 0) >= 0.5;

if (yscale != last_yscale) {
	for (var i = 0; i < array_length(sceneitems); i++) {
		if (instance_exists(sceneitems[i])) {
			var me = sceneitems[i].id;

			if (variable_instance_exists(me.id, "marker"))
				me = me.marker;

			with (me) {
				if (yscale) {
					image_blend = c_gray;
					scr_plat_depthcast();
					image_index = 1;
				} else {
					image_blend = c_white;
					scr_depth();
					image_index = 0;
				}
			}
		}
	}

	if (yscale < 0.5) {
		with (marker_paper)
			depth += 100;

		with (npc_papers)
			marker.depth += 1000;

		with (npc_notevidencepapers)
			marker.depth += 1000;

		with (npc_tracks)
			marker.depth += 1000;

		with (npc_aqua) {
			marker.y -= 58;
			marker.depth += 300;
		}
	} else {
		with (npc_aqua)
			marker.y += 58;
	}
}

last_yscale = yscale >= 0.5;

if (phase == 6) {
	if (phase6_bubble_con != _P6_BUBL_SETH && scr_trigcheck_ext("p6_seth", 910)) {
		phase6_bubble_con = _P6_BUBL_SETH;
		var gm = scr_genmarker("p6_seth");
		make_bubble(npc_seth_atgun, gm.x, gm.y, 10, -10, stringsetloc("Aqua dropped all of#Asgore's golf balls#down the chute...", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_711_0"), 16711935);
	}

	if (phase6_bubble_con != _P6_BUBL_SHI && scr_trigcheck_ext("p6_shi", 910)) {
		phase6_bubble_con = _P6_BUBL_SHI;
		var gm = scr_genmarker("p6_shi");
		make_bubble(npc_shi, gm.x, gm.y, 30, 40, stringsetloc("Ahh! I can't move!", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_718_0"), 16777215);
	}

	if (phase6_bubble_con != _P6_BUBL_SETH && scr_trigcheck_ext("p6_flora", 910)) {
		phase6_bubble_con = _P6_BUBL_SETH;
		var gm = scr_genmarker("p6_flora");
		make_bubble(npc_flora, gm.x, gm.y, 90, -40, stringsetloc("Finally. One#that fits me.", "obj_dw_fcastle_dangerous_platforming_slash_Step_0_gml_725_0"), 65280);
	}

	with (npc_flora) {
		other.npc_flora_hat.x = other.npc_flora_hat.xstart + (x - xstart);
		other.npc_flora_hat.y = other.npc_flora_hat.ystart + (y - ystart);
		other.npc_flora_hat.depth = depth - 1;
	}

	if (phase6_bubble_con != _P6_BUBL_NONE && instance_number(obj_plat_player) == 0) {
		phase6_bubble_con = _P6_BUBL_NONE;

		with (yellow_bubble)
			instance_destroy();
	}
}

with (obj_plat_player) {
	with (obj_slashpusher) {
		if (index == 8 && !is_culled)
			player_slashable = other.x > (x - 60);
	}
}
