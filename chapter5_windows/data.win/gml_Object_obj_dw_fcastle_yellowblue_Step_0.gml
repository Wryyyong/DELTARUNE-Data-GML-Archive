if (!init) {
	init = true;
	scr_miniface_init_flowers();

	if (obj_mainchara.x > 1000) {
		with (obj_yellow_background_controller) {
			movecon = 0;
			parallax_depth = 0.6;
		}
	} else {
		with (obj_blue_platform)
			destroy_platform();
	}

	with (obj_shootable_terrain)
		on_terrain_destroyed = other.terrain_destroyed;

	with (npc_blue_atstart) {
		entity_gravity = 0;
		timer = 0;
		vspeed = 0;
		hspeed = 0;
		fog_blend = 255;
		physics = false;
		wallcollision = 0;
		gravity = 0;
		x += 40;
		force_animation(6658);
		image_speed = 0;
		animstate = 0;
		animstatetimer = 0;
		air_decel = 1;
		custom_behaviour(function() {
			if (visible) {
				timer++;

				if (animstate == 0 || animstate == 2 || animstate == 4 || animstate == 7)
					y = ystart + (sin(degtorad(timer * 5)) * 8);

				if ((timer % 9) == 0 && scr_onscreen_tolerance(self, 50))
					obj_dw_fcastle_yellowblue.spawn_blue_petals(x, y, depth, 0.3, parallax_depth);

				if (animstate == 0 || animstate == 7) {
					sprite_image_index = 1.9 - (sin(degtorad(timer * 25)) * 1.3);
				} else if (animstate == 1) {
					vspeed = lerp(1, -1, timer / 45) * timer * 0.1;
					hspeed += 0.25;

					with (obj_blue_platform) {
						if (x < other.x && visible == 0)
							restore_cloud();
					}

					if (timer >= 60) {
						with (obj_blue_platform)
							restore_cloud();

						animstate = 2;
						var spr = findspriteinfo(spr_enemy_blue_ballet_r);
						x = spr.x;
						y = spr.y;
						ystart = y;
						hspeed = 0;
						vspeed = 0;
					}
				} else if (animstate == 2) {
					if (scr_trigcheck_ext("blue_continue", 910)) {
						animstate = 3;
						timer = 0;
					}
				} else if (animstate == 3) {
					vspeed = lerp(1, -1, timer / 45) * timer * 0.1;
					hspeed += 0.25;

					if (timer >= 90) {
						animstate = 4;
						var spr = findspriteinfo(spr_enemy_blue_ballet);
						x = spr.x;
						y = spr.y;
						ystart = y;
						hspeed = 0;
						vspeed = 0;
					}
				} else if (animstate == 4) {
					if (scr_trigcheck_ext("blue_continue_2", 910)) {
						animstate = 5;
						timer = 0;
					}
				} else if (animstate == 5) {
					vspeed -= 0.2;

					if (timer >= 90) {
						x = 0;
						y = 0;
						animstate = 6;
					}
				}
			}
		});
	}

	if (cutscenecon == 1) {
		with (npc_blue_atstart) {
			animstate = 1;
			timer = 59;
			force_animation(2335);
		}
	}

	if (cleared_room) {
		with (obj_yellow_background_controller)
			instance_destroy();

		with (npc_blue_atstart)
			instance_destroy();

		with (obj_blue_platform) {
			restore_cloud();
			remove_flower();
		}

		with (obj_shootable_terrain)
			instance_destroy();

		make_bounceflower();
	}
}

if (global.pause_plat)
	exit;

if (con == 0) {
}

if (cleared_room)
	exit;

if (scr_trigcheck_ext("resetmover", 910)) {
	with (obj_trigger) {
		if (extflag == "start_reset" && x > 1500)
			y = ystart + 400;
	}
}

if (!cleared_room && obj_yellow_background_controller.parallax_depth < 0.6 && scr_trigcheck_ext("start_reset", 910)) {
	with (obj_yellow_background_controller) {
		movecon = 0;
		parallax_depth = 0.6;
	}
}

if (con == 1) {
	flower_comment_con = -1;

	with (yellow_bubble)
		instance_destroy();

	if (!cleared_room && scr_trigcheck_ext("finale", 910)) {
		con = 2;
		timer = 0;
		global.plot = max(global.plot, TARGET_PLOT);

		with (obj_yellow_background_controller)
			movecon = -1;
	}
}

if (con == 2) {
	timer++;

	if (timer == 1) {
		with (obj_yellow_background_controller)
			movecon = 1;
	}

	if (timer == 30) {
		scr_speaker("yellow");
		msgsetsubloc(0, "~1* Did I do good^1, Blue?/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_198_0");
		scr_anyface_next("blue", 0);
		msgnextsubloc("~1* Excellently^1, Yellow./%", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_200_0");
		d_make_plat(0, 1);
	}

	if (timer >= 130 && !d_plat_exists(0))
		con = 3;
}

if (flower_comment_con == 0) {
	if (scr_trigcheck_ext("comment_flower", 910))
		flower_comment_con = 1;
}

if (flower_comment_con > 0) {
	flower_comment_con++;

	if (flower_comment_con == 180) {
		flower_comment_con = -1;
		var textmarker = scr_genmarker("textmarker");
		make_yellow_bubble(730, textmarker.x, textmarker.y, 0, -90, stringsetloc("That's right,#you just leave#Blue's flower alone!", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_226_0"));
	}
}

with (yellow_bubble) {
	tx = obj_yellow_background_controller.parallax_x + 6;
	ty = obj_yellow_background_controller.parallax_y + 30;
}

var gm = scr_genmarker("clouds_1");

if (gm != -4) {
	cloudtimer++;

	if ((cloudtimer % 36) == 0) {
		if ((cloudtimer % 72) == 0)
			gm = scr_genmarker("clouds_2");

		var cloud = instance_create(gm.x, gm.y, obj_blue_platform);

		with (cloud) {
			movepattern = 2;
			v_amp = 5;
			has_flower = true;
		}
	}
}

if (guncon == 0 && scr_trigcheck_ext("guntrigger", 910)) {
	guncon = 1;
	guntimer = 0;
	scr_speaker("yellow");
	msgsetsubloc(0, "~1* Time to take out the BIG GUNS...", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_260_0");
	d_make_plat(0, 1, undefined, undefined, 1);

	with (obj_yellow_background_controller)
		sprite_index = spr_yellow_cool_stance;
}

if (scr_trigcheck_ext("guntrigger", 910)) {
	with (obj_blue_platform) {
		if (!visible)
			wants_respawn = true;
	}

	with (obj_slashpusher) {
		if (closed) {
			su_act.blocked = true;
			closed_timer = 150;
			closed_state = 0;
			sprite_index = spr_plat_slashpusher;
		}
	}
}

if (guncon == 1) {
	var gunside = next_gun_side;

	with (obj_plat_player) {
		if (grounded) {
			if (instance_exists(ground)) {
				if (ground != other.last_ground && ground.sprite_width < 200) {
					var xx = camerax() + 320 + (480 * gunside);

					with (instance_create(xx, obj_plat_player.ground.y + 20, obj_dw_fcastle_yellowblue_gun)) {
						scr_darksize();
						image_xscale = -2 * gunside;
						depth = 50000;
					}

					other.next_gun_side *= -1;
				}
			}

			other.last_ground = ground;
		}
	}
}

if (guncon < 5 && scr_trigcheck_ext("last_gun_" + string(guncon), 910)) {
	guncon++;
	var gunside = next_gun_side;
	var xx = camerax() + 320 + (480 * gunside);

	with (instance_create(xx, obj_plat_player.y + 20, obj_dw_fcastle_yellowblue_gun)) {
		scr_darksize();
		image_xscale = -2 * gunside;
		depth = 50000;
	}

	next_gun_side *= -1;

	if (guncon == 3)
		next_gun_side = 1;
}

with (obj_plat_player) {
	if (instance_exists(other.yellow_bubble) && scr_trigcheck_ext("remove_yellow_bubble", id)) {
		with (other.yellow_bubble)
			instance_destroy();

		if (other.con < 1)
			other.flower_comment_con = 0;
	}

	if (other.fallstate == 0 && fallen_in_pit) {
		other.fallstate = 1;

		with (other.yellow_bubble)
			instance_destroy();

		if (other.con < 1)
			other.flower_comment_con = 0;

		global.tempflag[58]++;

		if (global.tempflag[58] >= 10) {
			with (obj_blue_platform)
				remove_flower();
		}
	}

	if (other.fallstate == 1 && !fallen_in_pit)
		other.fallstate = 0;
}

if (cutscenecon == 0 && scr_trigcheck_ext("blue_scene", 910)) {
	cutscenecon = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	global.plot = TARGET_PLOT - 1;

	with (obj_dialoguer_plat)
		instance_destroy();

	scr_get_plat_followers();
	c_plat_prepare_followers();
	actor_count++;
	bl = scr_setup_plat_actor(npc_blue_atstart, "blue");
	c_plat_moveto(kr_actor, "cutbkr1");
	c_plat_moveto(su_actor, "cutbsu1");
	c_plat_moveto(ra_actor, "cutbra1");
	c_msgside("bottom");
	c_pannable(1);
	var campos = scr_genmarker("camera");
	c_panobj(campos, 30);
	var _susie = -4;
	var _ralsei = -4;

	with (obj_plat_follower) {
		if (name == "susie")
			_susie = id;
		else
			_ralsei = id;
	}

	if (kr_actor.grounded)
		kr_actor.force_animation(obj_plat_player.sprite_index, 3);

	if (su_actor.grounded)
		su_actor.force_animation(_susie.sprite_index, 3);

	if (ra_actor.grounded)
		ra_actor.force_animation(_ralsei.sprite_index, 3);

	c_wait(10);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_wait(20);
	c_speaker("blue");
	c_speaker("blue");
	c_msgsetsubloc(0, "~1* As long as you believe^1, love will~2make your path.../%", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_358_0");
	c_talk_wait();
	c_sel(bl);
	c_sprite(spr_enemy_blue_ballet_r);
	c_var_instance(npc_blue_atstart, "animstate", 1);
	c_var_instance(npc_blue_atstart, "timer", 0);
	c_panspeed(2, 0, 30);
	c_wait(30);
	c_customfunc(function() {
		var gm = scr_genmarker("yellow_position");

		with (obj_yellow_background_controller) {
			sprite_index = spr_yellow_jump;
			scr_lerpvar("x", x, gm.x, 60, -1, "out");
			scr_lerpvar("y", y - 180, gm.y, 60, 1, "out");
			scr_lerpvar("parallax_depth", 0, 0.6, 30, 2, "out");
		}
	});
	c_wait(60);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* But^1, if you touch Blue's flowers^1,~2justice will have its way.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_yellowblue_slash_Step_0_gml_383_0");
	c_talk_wait();
	c_var_instance(730, "movecon", 0);
	c_panobj(kr_actor, 25);
	c_customfunc(function() {
		with (obj_panner) {
			panx += 14;
			finalx += 14;
		}
	});
	c_wait(27);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
}
