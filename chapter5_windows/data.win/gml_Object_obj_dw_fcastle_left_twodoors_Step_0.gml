scr_populatechars();

if (!init) {
	init = 1;

	if (global.flag[1454] < 70)
		scr_tempsave();

	with (obj_castlereflect_manager) {
		if (instance_exists(other.bluedoor.npc))
			add_reflection(other.bluedoor.npc.marker);

		if (instance_exists(other.bluedoor.asset))
			add_reflection(other.bluedoor.asset);

		if (instance_exists(other.yellowdoor.npc))
			add_reflection(other.yellowdoor.npc.marker);

		if (instance_exists(other.yellowdoor.asset))
			add_reflection(other.yellowdoor.asset);
	}
}

if (con == 10) {
	yellow = scr_marker_fromasset(findsprite(spr_yellow_walk_up, "CUT1_1", c_white), undefined, 1);

	with (obj_castlereflect_manager) {
		add_reflection(other.yellow);
		add_sprite_offset(2598, -2, 0);
		add_sprite_offset(55, -20, 0);
		add_sprite_offset(5854, -34, -20);
	}

	yellow.image_speed = 0;
	yellow.image_index = 0;
	trig = scr_marker_fromasset(findsprite(spr_pxwhite, "CUT1_1", #FFB765));
	trig.visible = false;
	con = 11;
}

if (con == 11) {
	var _trig = false;

	with (trig) {
		if (place_meeting(x, y, obj_mainchara))
			_trig = true;
	}

	if (_trig) {
		con = 12;
		global.interact = 1;

		with (trig)
			instance_destroy();

		snd_volume(global.currentsong[1], 0, 30);
		delay_function(function() {
			with (obj_dw_fcastle_left_twodoors) {
				snd_free_all();
				global.currentsong[0] = snd_init("meeting_flower_cowboy.ogg");
				global.currentsong[1] = mus_loop(global.currentsong[0]);
			}
		}, 30);
	}
}

if (con == 12) {
	con = 13;
	var lay = "CUT1_1";
	scr_cutscene_make();
	scr_maincharacters_actors();
	susie = su_actor;
	ralsei = ra_actor;
	kris = kr_actor;

	with (ralsei)
		scr_set_facing_sprites("ralseiunhappy");

	with (susie)
		scr_set_facing_sprites("susieunhappy");

	var krstart = 1200;
	var rastart = -4;
	var sustart = -4;
	var walkspd = 4;
	var camstart = scr_getcam();
	var cam1 = findspriteinfo(spr_debug_cameraregionpreview, lay, #FF3232);
	var cam2 = findspriteinfo(spr_debug_cameraregionpreview, lay, #F2FF00);

	with (obj_caterpillarchara) {
		if (name == "susie")
			sustart = id;

		if (name == "ralsei")
			rastart = id;
	}

	var ra1 = findspriteinfo(spr_ralsei_walk_up_sad, lay);
	var su1 = findspriteinfo(spr_susie_walk_up_dw, lay);
	var su2 = findspriteinfo(spr_susie_walk_right_dw, lay);
	var su3 = findspriteinfo(spr_susie_upright_shock, lay);
	var ra2 = findspriteinfo(spr_ralsei_walk_right, lay);
	var kr1 = findspriteinfo(spr_krisr_dark, lay);
	var locs = [{
		inst: ra1,
		pref: "h"
	}, {
		inst: ra2,
		pref: "v"
	}];
	c_sel(ra);
	var rawait1 = c_walktostraight_list(rastart, locs, "r", walkspd);
	locs = [{
		inst: su1,
		pref: "h"
	}, {
		inst: su2,
		pref: "v"
	}];
	c_sel(su);
	var suwait1 = c_walktostraight_list(sustart, locs, "r", walkspd);
	locs = [{
		inst: kr1,
		pref: "v"
	}];
	c_sel(kr);
	var krwait1 = c_walktostraight_list(krstart, locs, "r", walkspd);
	scr_miniface_init_flowers();
	c_pannable(1);
	var maxwait = max(krwait1, suwait1, rawait1);
	c_pan(cam1.x, cam1.y, maxwait);
	c_wait(maxwait);
	c_wait(8);
	c_msgside("bottom");
	c_speaker("yellow");
	c_sprite_set(yellow, 55);
	c_msgsetsubloc(0, "~1* Aww^1, muskets^1. I can't get in~2the ol' Yeller room.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_114_0");
	c_msgnextsubloc("~1* Maybe..^1. maybe I don't even~2deserve goin' in here./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_115_0");
	c_msgsprite(yellow, 5854, 2, 0);
	c_msgsprite(su, 1028, 0, 0);
	c_msgsprite(ra, 1449, 0, 0);
	c_msgfunc(function() {
		snd_play(snd_wing, 0.7, 0.7);
		snd_play(snd_noise, 0.7, 0.7);

		with (yellow)
			scr_shakeobj();
	});
	c_talk_wait();
	c_wait(8);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_unhappy);
	c_sel(su);
	var suwait = scr_returnwait_instance(su2, su3, 6);
	c_walkto(su3, suwait, "r");
	c_wait(suwait + 1);
	c_sprite_set(su, 7337);
	c_wait(8);
	c_speaker("susie");
	c_msgsetloc(0, "\\E2* Hey man^1. It's all good^1. You totally deserve it./", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_136_0");
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* I..^1. I do?/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_138_0");
	c_msgsprite(ra, 526);
	c_msgsprite(su, 587);
	c_msgsprite(yellow, 3089);
	c_msgfunc(function() {
		with (yellow) {
			hat = scr_marker_fancy(x, y + 4, 1950);

			with (hat) {
				dad = other;
				vspeed = -7;
				gravity = 1;
				scr_size(2, 2);
				depth = other.depth - 1;

				end_step_func = function() {
					if (dad.sprite_index != spr_yellow_shock_left_hatless)
						x = room_width * 4;

					if (y >= ystart) {
						y = ystart;
						gravity = 0;
						vspeed = 0;
					}
				};
			}
		}

		snd_play(snd_wing, 7, 1);
		snd_play(snd_noise, 0.7, 1.2);

		with (yellow)
			scr_shakeobj();
	});
	c_facenext("susie", "N");
	c_msgnextloc("\\EN* Here^1, I got you./%", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_168_0");
	c_msgfunc(function() {
		with (yellow) {
			with (hat)
				instance_destroy();

			sprite_index = spr_yellow_touched;
		}

		snd_play(snd_wing, 0.5, 1.1);

		with (susie)
			sprite_index = spr_susie_hand_up;
	});
	c_talk_wait();
	c_wait(8);
	var su4 = findspriteinfo(spr_susie_up_reach, lay);
	suwait = scr_returnwait_instance(su3, su4, 4);
	c_walkto(su4, suwait, "u");
	c_delay_customfunc(round(suwait / 2), function() {
		with (yellow)
			sprite_index = spr_yellow_walk_up;
	});
	c_wait(suwait);
	c_sel(su);
	c_sprite(spr_susie_up_reach);
	c_sndplay(snd_noise);
	c_wait(15);
	c_customfunc(function() {
		with (yellow) {
			sprite_index = spr_yellow_surprise_up;
			myhat = scr_marker_fancy(x, y, 6338);

			with (myhat) {
				dad = other;
				scr_size(2, 2);
				gravity = 1;
				vspeed = -8;

				end_step_func = function() {
					if (dad.sprite_index != spr_yellow_surprise_up)
						x = room_width * 4;

					if (y > ystart) {
						y = ystart;
						vspeed = 0;
						gravity = 0;
					}
				};
			}
		}

		with (yellowdoor)
			asset.image_index = 1;

		snd_play(snd_locker);
	});
	c_sel(su);
	c_facing("u");
	c_wait(4);
	c_customfunc(function() {
		with (susie)
			scr_set_facing_sprites("susiedarkeyes");
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* (The \\cYYellow Key\\cW got used up.)/%", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_229_0");
	c_talk_wait();
	c_sprite_set(yellow, 2598, 0, 0);
	c_sel(su);
	suwait = scr_returnwait_instance(su4, su3, 4);
	c_walkto(su3, suwait, "r");
	c_wait(suwait);
	c_customfunc(function() {
		with (yellow) {
			with (myhat)
				instance_destroy();

			sprite_index = spr_yellow_doffcap;
		}
	});
	c_wait(15);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Why^1, thanks a million^1! Y'all~2are too kind!!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_247_0");
	c_facenext("susie", "7");
	c_msgnextloc("\\E7* So this leads to^1, uh^1, The Dark Fountain?/", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_249_0");
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Haha^1, you're a real kidder^1,~2ain't ya^1! Label's up there!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_251_0");
	c_msgfunc(function() {
		with (yellow) {
			sprite_index = spr_yellow_scratchinghead;
			image_speed = 0.16666666666666666;
		}

		with (susie) {
			scr_set_facing_sprites("susieunhappy");
			sprite_index = rsprite;
		}

		with (ralsei) {
			scr_set_facing_sprites("ralseiunhappy");
			sprite_index = rsprite;
		}
	});
	c_talk_wait();
	c_sprite_set(yellow, 2598, 0, 0);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 30);
	});
	c_pan(cam2.x, cam2.y, 30);
	c_wait(25);
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_sprite(spr_ralsei_shocked_behind);
	c_sel(su);
	c_sprite(spr_susie_upright_shock);
	c_sndplay(snd_wing);
	c_shakeobj(ra_actor);
	c_shakeobj(su_actor);
	c_wait(5);
	c_wait(60);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 1, 30);
	});
	c_pan(cam1.x, cam1.y, 30);
	c_wait(15);
	c_sprite_set(yellow, 2563, 0, 0);
	c_wait(15);
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_worried);
	c_sel(su);
	c_sprite(spr_susie_surprised_step_back);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Anyway^1, really gotta get my~2punishment now!/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_291_0");
	c_msgnextsubloc("~1* Y'all have a great day^1! Toodle-y-kay-yay!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_292_0");
	c_msgsprite(yellow, 986, 0, 0.25);
	c_talk_wait();
	c_sprite_set(yellow, 2563, 0, 0.25);
	c_customfunc(function() {
		with (yellow) {
			loc = {
				x: x,
				y: y
			};
			endloc = findspriteinfo(spr_yellow_walk_up, "CUT1_1", c_black);
			walkspd = 3;
			wait1 = scr_returnwait(loc.x, loc.y, endloc.x, loc.y, walkspd);
			wait2 = scr_returnwait(endloc.x, loc.y, endloc.x, endloc.y, walkspd);
			scr_lerpvar("x", loc.x, endloc.x, wait1);
			image_speed = 0.25;

			walkup = function() {
				scr_lerpvar("y", loc.y, endloc.y, wait2);
				delay_function(function() {
					scr_lerp_imageblend(id, c_white, c_black, round(wait2 / 2), 1, "in");
				}, round(wait2 / 2));
				sprite_index = spr_yellow_walk_up;
			};

			endfunc = function() {
				x = room_width * 4;
				visible = false;
				c_waitcustom_end();
			};

			delay_function(walkup, wait1);
			delay_function(endfunc, wait1 + wait2);
		}
	});
	c_waitcustom();
	c_wait(15);
	c_sprite_set(su, 416);
	c_speaker("susie");
	c_msgsetloc(0, "\\EF* .../", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_334_0");
	c_msgnextloc("\\EG* Maybe he's joking.../%", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_335_0");
	c_talk_wait();
	var suend = {
		x: kr1.x - 54,
		y: kr1.y - 16
	};
	var raend = {
		x: kr1.x - 98,
		y: kr1.y - 12
	};
	c_sel(su);
	var suendwait = c_walkto_straight(su3, suend, 6, undefined, "r");
	c_sel(ra);
	var raendwait = c_walkto_straight(ra2, raend, 4, undefined, "r");
	var endwait = max(raendwait, suendwait) + 1;
	c_panobj(kr_actor, endwait);
	c_customfunc(function() {
		with (obj_caterpillarchara)
			scr_set_facing_sprites(name + "unhappy");
	});
	c_wait(endwait);
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_terminatekillactors();
}

if (con == 13 && !instance_exists(obj_cutscene_master)) {
	maketheseonesfade();
	scr_keyitemremove(29);
	global.interact = 0;
	con = 14;
	global.flag[leftplot] = plotphase1a;
}

if (con == 20) {
	global.facing = 3;

	with (obj_markerAny) {
		if (image_index == 4) {
			setxy(x, y, 1200);
			global.facing = 0;
		}
	}

	with (obj_caterpillarchara) {
		if (name == "susie") {
			scr_set_facing_sprites("susieunhappy");
			setxy(obj_mainchara.x - 6, obj_mainchara.y - 16);
		}

		if (name == "ralsei") {
			scr_set_facing_sprites("ralseiunhappy");
			setxy(obj_mainchara.x - 2, obj_mainchara.y - 12);
		}

		scr_caterpillar_interpolate();
	}

	blue = scr_marker_fromasset(findsprite(spr_blue_walk_back, "CUT2_1", #FFFF99), undefined, 1, 1);

	with (obj_castlereflect_manager) {
		add_reflection(other.blue);
		add_sprite_offset(279, -4, 0);
	}

	with (blue) {
		image_blend = c_white;
		image_speed = 0;
		image_index = 0;
		fade = 0;
		blend = c_black;
		blendspd = 0;

		step_func = function() {
			if (fade) {
				blend += blendspd;

				if (blend >= #010000) {
					blend = #010000;
					fade = false;
					x = room_width * 4;
				}

				image_blend = merge_color(c_white, c_black, blend);
			}
		};
	}

	con = 21;
}

if (con == 21 && !instance_exists(obj_persistentfadein)) {
	con = 22;
	var lay = "CUT2_1";
	bl0 = blue;
	bl1 = findspriteinfo(spr_blue_walk_back, lay, #FF4C4C);
	bl2 = findspriteinfo(spr_blue_walk_back, lay, #FFB932);
	blwait1 = scr_returnwait_instance(bl0, bl1, 2);
	blwait2 = scr_returnwait_instance(bl1, bl2, 2);
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var kr2 = findspriteinfo(spr_krisl_dark, "cut2_1", undefined, undefined);
	var su1 = su_actor;
	var su2 = {
		x: kr2.x + 42,
		y: kr2.y - 16
	};
	var ra1 = ra_actor;
	var ra2 = {
		x: kr2.x + 94,
		y: kr2.y - 12
	};
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("d");
	c_sel(ra);
	c_facing("ralseiunhappy");
	c_facing("d");
	c_wait(1);
	c_sel(kr);
	var krwait = c_walkto_straight(kr1, kr2, 4, 0, "l");
	c_pannable(1);
	c_panobj_fancy(kr2, krwait);
	c_wait(15);
	c_sel(su);
	var suwait = c_walkto_straight(su1, su2, 4, 0, "l");
	c_wait(15);
	c_sel(ra);
	var rawait = c_walkto_straight(ra1, ra2, 4, 0, "l");
	c_wait(15);
	c_lerpvar_instance(blue, "y", bl0.y, bl1.y, blwait1);
	c_var_instance(blue, "image_speed", 0.25);
	c_wait(blwait1);
	c_var_instance(blue, "image_speed", 0);
	c_wait(12);
	c_speaker("bluef");
	c_msgsetloc(0, "\\E5* .../%", "obj_dw_fcastle_left_twodoors_slash_Step_0_gml_465_0");
	c_talk_wait();
	c_wait(8);
	c_customfunc(function() {
		with (bluedoor)
			asset.image_index = 1;

		snd_play(snd_locker);
	});
	c_wait(15);
	c_customfunc(function() {
		with (blue) {
			bl2 = other.bl2;
			blwait2 = other.blwait2;
			image_speed = 0.25;
			scr_lerpvar("y", y, bl2.y, blwait2);
			delay_function(function() {
				fade = 1;
			}, round(blwait2 / 2));
			blendspd = 1 / blwait2;
			delay_function(function() {
				c_waitcustom_end();
			}, blwait2);
		}
	});
	c_waitcustom();
	c_wait(15);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 22 && !instance_exists(obj_cutscene_master)) {
	global.facing = 0;
	global.interact = 0;
	con = 23;
	global.flag[leftplot] = plotphase2a;
	scr_tempsave();
}

event_user(1);
