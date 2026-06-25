if (!init) {
	init = true;
	scr_miniface_init_flowers();

	with (npc_orange) {
		image_blend = other.bg_blend;
		custom_behaviour(function() {
			var lim = obj_dw_fcastle_orange_gauntlet.fake_floor_y + 20;

			if ((y + vspeed) >= lim) {
				vspeed = 0;
				y = lim;
			}
		});
	}

	with (npc_yellow) {
		image_blend = other.bg_blend;
		custom_behaviour(function() {
			var lim = obj_dw_fcastle_orange_gauntlet.fake_floor_y + 20;

			if ((y + vspeed) >= lim) {
				vspeed = 0;
				y = lim;

				if (jumpheight > 0) {
					jumpheight = 0;
					force_animation(3854);
					image_xscale = -2;
				}
			}
		});
	}

	with (npc_green)
		image_blend = other.bg_blend;

	with (npc_aqua) {
		image_blend = other.bg_blend;
		gravity = 0;
		entity_gravity = 0;
		aqua_anchor_x = x;
		aqua_anchor_y = y;
		animstate = 0;
		physics = 0;
		wallcollision = 0;
		image_speed = 0.25;
		timer = 0;
		custom_behaviour(function() {
			depth = 1394300;
			timer++;

			if (animstate < 2) {
				x = aqua_anchor_x;
				y = aqua_anchor_y + (sin(degtorad(timer * 45 * image_speed)) * 8);
			}

			if ((timer % 4) == 0 && scr_onscreen_tolerance(self, 50))
				obj_dw_fcastle_orange_gauntlet.spawn_aqua_petals(parallax_x, parallax_y, depth + (1000 * parallax_depth), 0.3, parallax_depth);
		});
	}

	with (npc_blue) {
		image_blend = other.bg_blend;
		custom_behaviour(function() {
			var lim = obj_dw_fcastle_orange_gauntlet.fake_floor_y + 20;

			if ((y + vspeed) >= lim) {
				vspeed = 0;
				y = lim;
				gravity = 0;
				air_decel = 1;

				if (jumpheight > 0) {
					jumpheight = 0;
					hspeed = 0;
					force_animation(1288);
					sprite_image_index = 3;
				}
			}

			y = min(y, lim);
		});
	}

	with (npc_seth) {
		image_blend = other.bg_blend;
		custom_behaviour(function() {
			y = obj_dw_fcastle_orange_gauntlet.fake_floor_y + 18;
		});
	}

	if (gauntlet_defeated) {
		with (npc_orange)
			instance_destroy();

		with (npc_yellow)
			instance_destroy();

		with (npc_green)
			instance_destroy();

		with (npc_aqua)
			instance_destroy();

		with (npc_blue)
			instance_destroy();

		with (npc_seth)
			instance_destroy();
	}
}

if (global.pause_plat)
	exit;

if (global.interact == 0)
	timer++;

if (cutscenecon == 0 && scr_trigcheck_ext("gauntlet_start", 910)) {
	scr_tempsave();
	cutscenecon = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();

	with (obj_dialoguer_plat)
		instance_destroy();

	scr_get_plat_followers();
	c_plat_prepare_followers();
	c_plat_moveto(kr_actor, "cutbkr1");
	c_plat_moveto(su_actor, "cutbsu1");
	c_plat_moveto(ra_actor, "cutbra1");
	c_msgside("bottom");
	c_pannable(1);
	var cam = scr_genmarker(camera_marker_name);
	c_pan(cam.x - 320, cam.y - 200, 30);
	c_wait(10);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);

	with (obj_orange_puppet) {
		scr_lerpvar("image_alpha", 0, 1, 20);
		reset_all_values();
		animinit = 0;
		preset = 3;
		puppetmovement = 2;
		eye.x = head.x;
		eye.y = head.y;

		with (puppet) {
			targx = 60;
			targy = 54;
			targxscale = 0.45;
			targyscale = 0.45;
			xscalelerp = 1/3;
			yscalelerp = 0.16666666666666666;
			ylerp = 0.9;
			targangle = -30;
			anglelerp = 0.2;
		}
	}

	c_wait(20);
	c_speaker("orange");
	c_msgsetsubloc(0, "~1* Beating one of us is nothing!/", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_133_0");
	c_msgnextsubloc("~1* How about..^1. all of us!?/%", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_134_0");
	c_msgfunc(function() {
		instance_create(camerax(), cameray(), obj_battleback).depth = 2000000;
		scr_plat_barrier_enable();

		with (npc_orange)
			force_animation(5124);
	});
	c_talk_wait();
	c_wait(15);
	c_customfunc(function() {
		with (npc_orange) {
			depth = other.npc_aqua.depth;
			force_animation(6055);
			scr_lerpvar("important_blend", important_blend, 0, 15);
		}

		with (npc_seth) {
			depth = other.npc_aqua.depth;
			x = camerax() + 660;
			hspeed = -8;
			force_animation(4543);
			wallcollision = 0;
			physics = 0;
			entity_gravity = 0;
			gravity = 0;
			vspeed = 0;
			image_speed = 0.25;
			sprite_image_index = 0;
			y = other.fake_floor_y + 20;
		}
	});
	c_wait(6);
	c_customfunc(function() {
		with (npc_aqua) {
			scr_lerpvar("important_blend", important_blend, 0, 15);
			scr_lerpvar("aqua_anchor_x", aqua_anchor_x, other.npc_orange.x + 20, 30, 1, "out");
			scr_lerpvar("aqua_anchor_y", aqua_anchor_y, other.npc_orange.y - 80, 30, -1, "out");
		}
	});
	c_wait(6);
	c_customfunc(function() {
		with (npc_seth) {
			hspeed = 0;
			scr_lerpvar("important_blend", important_blend, 0, 15);
			wallcollision = 1;
			physics = 1;
			x -= 12;
			force_animation(6620);
		}
	});
	c_wait(25);
	c_customfunc(function() {
		scr_speaker("seth");
		msgsetsubloc(0, "~1* Aqua^1! Final combo attack!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_192_0");
		scr_anyface_next("aqua", 0);
		msgnextsubloc("~1* Uuu^1, okay!", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_194_0");
		d_make_plat(0, 1, undefined, undefined, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 1 && !instance_exists(obj_cutscene_master)) {
	start_next_wave();
	cutscenecon = 2;
}

if (cutscenecon == 3) {
	if (current_wave_index >= array_length(waves)) {
		cutscenecon = 10;
		timer = 0;
	} else {
		cutscenecon = current_wave_index + 5;
		timer = 0;
	}
}

if (cutscenecon == 6) {
	if (timer == 1) {
		blast_seth_aqua_offscreen();
		snd_play(snd_whack_absurdlyloud, 0.2, 1);

		with (npc_orange) {
			force_animation(7620);
			hspeed = 4;
			vspeed = 2;
		}
	}

	if (timer == 35)
		spawn_wardrobe();

	if (timer == 95) {
		with (wardrobe) {
			scr_lerpvar("hspeed", 0, -4, 20);
			scr_doom(self, 180);
		}
	}

	var _delay = 125;

	if (timer == _delay) {
		with (npc_hat)
			con = 1;

		with (npc_yellow) {
			depth = other.npc_orange.depth;
			x = other.npc_orange.x + 60;
			y = cameray() - 40;
			vspeed = 12;
			physics = 0;
			wallcollision = 0;
			force_animation(1787);
			image_xscale = -2;
			scr_lerpvar("important_blend", important_blend, 0, 15);
		}

		with (npc_blue) {
			depth = other.npc_orange.depth;
			x = other.npc_orange.x + 160;
			y = other.npc_orange.y;
			hspeed = -8.5;
			vspeed = -12;
			scr_lerpvar("vspeed", vspeed, 12, 24);
			physics = 0;
			wallcollision = 0;
			air_decel = 1;
			force_animation(1288);
			image_speed = 0;
			sprite_image_index = 2;
			image_xscale = -2;
			scr_lerpvar("important_blend", important_blend, 0, 15);
		}
	}

	if (timer == (_delay + 95)) {
		scr_speaker("yellow");
		msgsetsubloc(0, "~1* Blue^1! Ultimate Cowboy Hat!", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_300_0");
		scr_anyface_next("blue", 0);
		msgnextsubloc("~1* Just like we rehearsed.", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_302_0");
		d_make_plat(0, 1, undefined, undefined, 1);

		with (obj_plat_camera)
			scr_lerpvar("y", y, y - 40, 30, 2, "inout");
	}

	if (timer == (_delay + 79)) {
		with (npc_yellow) {
			x += 10;
			force_animation(1608);
			image_speed = 0.25;
			sprite_image_index = 0;
		}
	}

	if (timer == (_delay + 99)) {
		with (npc_yellow) {
			force_animation(6497);
			image_xscale *= -1;
		}
	}

	if (timer == (_delay + 105)) {
		with (npc_orange)
			force_animation(6055);

		cutscenecon = 1;
	}
}

if (cutscenecon == 7) {
	if (timer == 1) {
		blast_blue_yellow_offscreen();
		snd_play(snd_whack_absurdlyloud, 0.2, 1);

		with (npc_orange) {
			force_animation(7620);
			hspeed = 4;
			vspeed = 2;
		}
	}

	if (timer == 35)
		spawn_wardrobe();

	if (timer == 95) {
		with (wardrobe) {
			scr_lerpvar("hspeed", 0, -4, 20);
			scr_doom(self, 180);
		}
	}

	var _delay = 125;

	if (timer == _delay) {
		with (npc_orange)
			force_animation(6055);

		with (obj_plat_camera)
			scr_lerpvar("y", y, y + 40, 30, 2, "inout");

		scr_speaker("orange");
		msgsetsubloc(0, "~1* Enough^1! Those chibbies were just~2to warm you up!", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_363_0");
		msgnextsubloc("~1* I'll show you how human I've~2become!!!", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_orange_gauntlet_slash_Step_0_gml_364_0");
		d_make_plat(0, 1);
	}

	if (timer == (_delay + 30))
		cutscenecon = 1;
}

if (cutscenecon == 8) {
	if (timer == 1) {
		with (npc_orange) {
			animstate = 2;
			con = 10;
			hspeed = 9;
			vspeed = -12;
			scr_doom(self, 60);
			entity_gravity = 1;
			wallcollision = 0;
			physics = 0;
			force_animation(1617);
		}
	}

	if (timer == 31) {
		with (npc_green) {
			depth = other.npc_orange.depth;
			x = camerax() + 660;
			y = other.fake_floor_y + 20;
			entity_gravity = 0;
			gravity = 0;
			important_blend = 0;
			physics = false;
			wallcollision = false;
			force_animation(7454);
			scr_lerpvar("x", x, x - 160, 30);
			image_speed = 0.25;
		}
	}

	if (timer == 61) {
		cutscenecon = 1;

		with (npc_green) {
			image_speed = 0;
			sprite_image_index = 0;
		}
	}
}

if (cutscenecon == 10) {
	if (timer == 11) {
		with (npc_green) {
			force_animation(7237);
			x += 2;
			snd_play(snd_xylophone_blink, undefined, 1.375);
			snd_play_delayed(383, 8);
			image_speed = 0.125;
			scr_delay_var("image_speed", 0, 8);
		}
	}

	if (timer == 51) {
		with (npc_green) {
			scr_lerpvar("x", x, x + 200, 30);
			scr_doom(self, 30);
		}
	}

	if (timer == 81) {
		scr_plat_barrier_disable();

		with (obj_plat_camera) {
			target = 910;
			lerptime_h = 0;
			lerptime_v = 0;
			scr_delay_var("cutscene", 0, 30);
		}

		with (obj_battleback)
			destroy = 1;

		with (obj_doorAnyHorz)
			doorFadeMusic = 1;

		global.plot = max(global.plot, 475);
		scr_tempsave();
	}
}
