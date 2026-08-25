var makesave = function() {
	var loc = findspriteinfo(spr_savepoint);

	with (instance_create(loc.x, loc.y, obj_savepoint)) {
		image_alpha = 0;
		scr_lerpvar("image_alpha", 0, 1, 15);
	}
};

var cx = camerax();
var cy = cameray();
scr_populatechars();

if (!init) {
	init = 1;

	with (obj_waterable_trigger) {
		if (extflag == "water_left")
			on_water = other.water_left;

		if (extflag == "water_right")
			on_water = other.water_right;
	}
}

if (scr_debug()) {
	if (keyboard_check(ord("1")) || global.tempflag[90] == 0.12) {
		global.tempflag[90] = 0;

		with (obj_chaseenemy) {
			if (x < (room_width / 2))
				instance_destroy();
		}

		var dothis = function() {
			var pos = findspriteinfo(spr_krisu_dark);
			setxy(pos.x, pos.y, 1198);

			with (obj_caterpillarchara)
				setxy(pos.x, pos.y);

			cutscene = 3;
		};

		if (cutscene == 0) {
			cutscene = -4;
			scr_script_delayed(dothis, 1);
		}
	}

	if (keyboard_check(ord("4")) || global.tempflag[90] == 43) {
		global.tempflag[90] = 0;

		if (cutscene == 0) {
			snd_free_all();
			scr_musicer("flowery.ogg", 0.8);
			var setkris = findspriteinfo(spr_krisu_dark, "HAT1_ASSETS");
			setxy(setkris.x, setkris.y, 1198);
			var encounterno = 226;
			var flend = findspriteinfo(spr_flowery_walk_right_jacket, undefined, c_fuchsia);

			with (obj_caterpillar_generic)
				instance_destroy();

			flowerycaterpillar = instance_create(flend.x, flend.y, obj_caterpillar_generic);

			with (flowerycaterpillar) {
				usprite = spr_flowery_walk_upright_jacket;
				dsprite = spr_flowery_walk_downright_jacket;
				lsprite = spr_flowery_walk_downleft_jacket;
				rsprite = spr_flowery_walk_downright_jacket;
				targetdist = 26;
				halign = 4;
				valign = 44;
				sprite_index = rsprite;
				name = "flowery";
				scr_size(2, 2);
			}

			with (leftEnemy)
				instance_destroy();

			var len = findspriteinfo(spr_enemy_floradin_spared, undefined, c_yellow);
			leftEnemy = instance_create(len.x, len.y, obj_chaseenemy);

			with (leftEnemy) {
				alerttype = -1;
				encounterflag = 1471;
				myencounter = encounterno;
				sprite_index = spr_enemy_floradin;
				touchsprite = sprite_index;
				event_user(0);
			}

			cutscene = 5;
			rahatnpc = scr_makenpc_fromasset(findsprite(spr_ralsei_hat_flower_grow));
			rahatnpc.marker.image_index = 0;
			rahatnpc.marker.image_blend = c_white;
		}
	}
}

if (cutscene == 0) {
	if (instance_number(obj_chaseenemy) < 2) {
		if (scr_trigcheck("cut2start")) {
			cutscene = 3;

			with (plaque) {
				with (sparkle) {
					scr_afterimagefast();
					instance_destroy();
				}
			}
		}
	}
}

if (cutscene == 3) {
	global.interact = 1;
	cutscene = 4;
	scr_cutscene_make();
	scr_maincharacters_actors();

	with (obj_chaseenemy)
		myencounter = 226;

	var campos = scr_genmarker("cut1cam1");
	var krpos = scr_charmarker("kris", "cut2_begin");
	var supos = scr_charmarker("susie", "cut2_begin");
	var rapos = scr_charmarker("ralsei", "cut2_begin");
	var krwait = scr_returnwait_instance(kr_actor, krpos, 6);
	var suwait = scr_returnwait_instance(su_actor, supos, 6);
	var rawait = scr_returnwait_instance(ra_actor, rapos, 6);
	var flpos1 = findspriteinfo(spr_flowery_pose_point_cooler, "CUT2_ASSETS");
	var fl = actor_count + 1;
	flowery_actor = instance_create(flpos1.x, flpos1.y, obj_actor);
	scr_actor_setup(fl, flowery_actor, "flowery_jacket");
	flowery_actor.sprite_index = flpos1.sprite_index;
	flowery_actor.visible = false;
	c_pannable(true);
	c_sel(kr);
	c_walkdirect(krpos.x, krpos.y, krwait);
	c_delayfacing(krwait + 1, "u");
	c_sel(su);
	c_walkdirect(supos.x, supos.y, suwait);
	c_delayfacing(suwait + 1, "u");
	c_sel(ra);
	c_walkdirect(rapos.x, rapos.y, rawait);
	c_delayfacing(rawait + 1, "u");
	var totalwaittime = max(suwait, krwait, rawait) + 1;
	c_pan_fancy(campos.x, campos.y, round(totalwaittime / 2));
	c_wait(totalwaittime);
	c_wait(20);
	c_msgside("bottom");
	c_speaker("susie");
	c_msgsetloc(0, "\\EC* Damn^1, thought that would open the door./", "obj_dw_garden_enemyrush_slash_Step_0_gml_189_0");
	c_msgsprite(su, 584);
	c_msgnextloc("\\E1* Ralsei^1, any ideas?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_190_0");
	c_msgsprite(su, 592);
	c_facenext("ralsei", "1");
	c_msgnextloc("\\E1* Umm^1, well.../%", "obj_dw_garden_enemyrush_slash_Step_0_gml_192_0");
	c_msgsprite(ra, 8258);
	c_talk();
	c_sel(ra);
	c_facing("d");
	c_sel(kr);
	c_facing("r");
	c_wait_talk();
	c_sel(fl);
	c_setxy(flpos1.x, flpos1.y - 340);
	c_var("visible", true);
	c_autowalk(0);
	c_autodepth(0);
	c_depth(ra_actor.depth - 1);
	c_sound_play(snd_fall);
	c_var("gravity", 0.7);
	c_wait_if(flowery_actor, "y", ">=", flpos1.y - 60);
	c_var("gravity", 0);
	c_var("vspeed", 0);
	c_setxy(flpos1.x, flpos1.y);
	c_customfunc(function() {
		k_d();
	});
	c_customfunc(function() {
		getpausesong = audio_sound_get_track_position(global.currentsong[1]);
		show_debug_message_concat("getpausesong", getpausesong);
		snd_free_all();
		scr_musicer("flowery.ogg", 0.8);
	});
	c_sound_play(snd_splat);
	c_sel(ra);
	c_visible(false);
	c_customfunc(function() {
		rahatnpc = scr_makenpc_fromasset(findsprite(spr_ralsei_hat_flower_grow));
		rahatnpc.marker.image_index = 0;
		rahatnpc.marker.image_blend = c_white;
	});
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_sheeh_flip);
	var hopto = findspriteinfo(spr_susie_sheeh_flip, undefined, #FF9999);
	c_jump(hopto.x, hopto.y, 16, 6);
	c_wait(15);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VA* Thought I heard some princesses in distress./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_262_0");
	c_talk_wait();
	c_customfunc(function() {
		with (flowery_actor) {
			scr_depth();
			var fl_1 = findspriteinfo(spr_flowery_pose_point_cooler, "CUT2_ASSETS", c_white);
			var fl_2 = findspriteinfo(spr_flowery_pose_point_cooler, "CUT_FLAPPEARS", #FF7F7F);
			scr_lerpvar("x", fl_1.x, fl_2.x, 18, 2, "out");
			scr_delay_var("sprite_index", 3247, 9);
		}
	});
	var surunfrom1 = findspriteinfo(spr_susie_sheeh_flip, "CUT2_ASSETS", #FF9999);
	var surunto1 = findspriteinfo(spr_susie_left_dw, "CUT_FLAPPEARS", #FF6565);
	var surunwait1 = scr_returnwait_instance(surunfrom1, surunto1, 6);
	c_sel(su);
	c_autowalk(1);
	c_walkdirect(surunto1.x, surunto1.y, surunwait1);
	c_customfunc(function() {
		var crouchandpoke = function() {
			with (obj_actor) {
				if (name == "susie") {
					sprite_index = spr_susie_poke_hat;
					auto_walk = false;
					scr_delay_var("image_speed", 1/15, 1);
					image_index = 1;
				}
			}
		};

		scr_script_delayed(crouchandpoke, 16);
	});
	c_wait(max(surunwait1, 18));
	c_speaker("susie");
	c_msgsetloc(0, "\\E5* H-hey^1, what did you do to Ralsei!?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_310_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0\\VJ* A battle^1, huh^1? I'll have the sitch solved in a jiff./", "obj_dw_garden_enemyrush_slash_Step_0_gml_312_0");
	c_msgnextloc("\\E2\\Vl* Just leaf it to me!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_313_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_autowalk(1);
	c_sprite(spr_susie_walk_left_dw_unhappy);
	c_sel(fl);
	c_sprite(spr_flowery_walk_downright_jacket);
	c_wait_box(3);
	c_sel(fl);
	c_sprite(spr_flowery_pose);
	c_wait_talk();
	c_wait(8);
	c_sel(su);
	c_sprite(spr_susie_walk_left_dw_unhappy);
	c_wait(8);
	c_speaker("susie");
	c_msgsetloc(0, "\\EC* Kris^1, we aren't seriously gonna let this guy.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_339_0");
	c_msgsprite(su, 2689);
	c_facenext("no_name", 0);
	c_msgnextloc("* (Flowery joined the party!)", "obj_dw_garden_enemyrush_slash_Step_0_gml_341_0");
	c_talk();
	c_wait_box(2);
	c_sel(fl);
	c_sprite(spr_flowery_pose_point_cooler);
	c_customfunc(function() {
		with (obj_actor) {
			if (name == "susie") {
				usprite = spr_susie_walk_up_dw;
				rsprite = spr_susie_walk_right_dw_unhappy;
				dsprite = spr_susie_walk_down_dw_unhappy;
				lsprite = spr_susie_walk_left_dw_unhappy;
			}
		}

		snd_pause(global.currentsong[1]);
		snd_volume(global.currentsong[1], 0, 5);
		snd_play(snd_flowery_joined);
	});
	c_wait(104);
	c_customfunc(function() {
		k_d();
	});
	c_wait_talk();
	var suend = scr_charmarker("susie", "cut2_end");
	var flend = findspriteinfo(spr_flowery_walk_right_jacket, undefined, c_fuchsia);
	c_sel(su);
	c_autowalk(1);
	c_walkdirect(suend.x, suend.y, 30);
	c_customfunc(function() {
		global.facing = 0;
	});
	c_sel(fl);
	c_autowalk(1);
	c_autodepth(1);
	c_walkdirect(flend.x, flend.y, 30);
	c_delayfacing(31, "r");
	c_panobj_fancy(kr_actor, 30);
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 0);
		snd_resume(global.currentsong[1]);
		snd_volume(global.currentsong[1], 0.7, 60);
	});
	c_wait(31);
	c_customfunc(function() {
		with (obj_caterpillarchara) {
			if (name == "ralsei") {
				follow = false;
				visible = false;
				setxy(99999, 999);
			}
		}
	});
	c_actortokris();
	c_customfunc(function() {
		with (obj_actor) {
			if (name == "susie")
				visible = false;
		}

		with (obj_caterpillarchara) {
			if (name == "susie") {
				sprite_index = rsprite;
				lsprite = spr_susie_walk_left_dw_unhappy;
				rsprite = spr_susie_walk_right_dw_unhappy;
				dsprite = spr_susie_walk_down_dw_unhappy;
				var pos = scr_charmarker("susie", "cut2_end");
				setxy(pos.x, pos.y);
				visible = true;
				scr_caterpillar_interpolate("all");
			}
		}

		var flend = findspriteinfo(spr_flowery_walk_right_jacket, undefined, c_fuchsia);
		flowerycaterpillar = instance_create(flend.x, flend.y, obj_caterpillar_generic);

		with (flowerycaterpillar) {
			usprite = spr_flowery_walk_upright_jacket;
			dsprite = spr_flowery_walk_downright_jacket;
			lsprite = spr_flowery_walk_downleft_jacket;
			rsprite = spr_flowery_walk_downright_jacket;
			targetdist = 26;
			halign = 4;
			valign = 44;
			sprite_index = rsprite;
			name = "flowery";
			scr_size(2, 2);
		}

		global.facing = 0;
	});
	c_wait(1);
	c_pannable(0);
	c_terminatekillactors();
}

if (cutscene == 4 && !instance_exists(obj_cutscene_master)) {
	cutscene = 5;
	global.interact = 0;

	with (obj_caterpillar_generic)
		interpolate = true;
}

var canhat = false;

if (cutscene == 5)
	canhat = true;

with (rahatnpc) {
	if (!canhat)
		myinteract = 0;

	if (myinteract == 3) {
		if (other.hatcon == 0) {
			global.interact = 1;
			other.hatcon = 1;
			myinteract = 0;
		}

		if (other.hatcon == 5) {
			global.interact = 1;
			other.hatcon = 6;
			myinteract = 0;
		} else {
			myinteract = 0;
		}
	}
}

if (hatcon == 1) {
	scr_cutscene_make();
	hatcon = 4;
	var krisloc = findspriteinfo(spr_krisd_dark, "HAT1_ASSETS");
	var loc = 0;

	if (obj_mainchara.bbox_bottom > rahatnpc.marker.bbox_bottom) {
		krisloc = findspriteinfo(spr_krisu_dark, "HAT1_ASSETS");
		loc = 1;
	}

	var suloc = findspriteinfo(spr_debug_sumarker, "HAT1_ASSETS");
	var flloc = findspriteinfo(spr_flowery_walk_left_jacket, "HAT1_ASSETS");
	scr_maincharacters_actors();
	var fl = actor_count + 1;
	flowery_actor = instance_create(flowerycaterpillar.x, flowerycaterpillar.y, obj_actor);
	scr_actor_setup(fl, flowery_actor, "flowery_jacket");
	flowerycaterpillar.visible = false;
	flowery_actor.sprite_index = flowerycaterpillar.sprite_index;
	var krwait = scr_returnwait_instance(kr_actor, krisloc, 4);
	var suwait = scr_returnwait_instance(su_actor, suloc, 6);
	var flwait = scr_returnwait_instance(flowery_actor, flloc, 6);
	c_pannable(1);
	var camloc = scr_genmarker("hatcam");
	c_pan_fancy(camloc.x, camloc.y, max(krwait, suwait, flwait));
	c_sel(kr);
	c_walkdirect(krisloc.x, krisloc.y, krwait);

	if (loc == 0)
		c_delayfacing(krwait + 1, "d");
	else
		c_delayfacing(krwait + 1, "u");

	c_sel(fl);
	c_walkdirect(flloc.x, flloc.y, flwait);
	c_delayfacing(flwait + 1, "l");
	c_sel(su);
	c_walkdirect(suloc.x, suloc.y, suwait);
	c_delayfacing(suwait + 1, "r");
	c_wait(max(suwait, flwait, krwait) + 1);
	c_wait(8);
	c_sprite_set(su, 7323, 0, 0);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* Uhh^1, hey^1, is Ralsei OK?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_544_0");
	c_talk_wait();
	c_wait(8);
	c_sndplay(snd_magicsprinkle);
	c_customfunc(function() {
		scr_debug_print("Replace with Harp Sound");
	});
	c_sel(fl);
	c_sprite(spr_flowery_pose_point_cooler);
	c_customfunc(function() {
		with (rahatnpc.marker)
			scr_lerpvar("image_index", 0, sprite_get_number(sprite_index) - 1, 18, 2, "out");
	});
	c_wait(18);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\V6* He is now./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_563_0");
	c_talk_wait();
	c_panobj_fancy(kr_actor, 15);
	c_wait(16);
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_customfunc(function() {
		flowerycaterpillar.interpolate = 1;
		var flend = findspriteinfo(spr_flowery_walk_left_jacket, "HAT1_ASSETS");
		setxy(flend.x, flend.y, flowerycaterpillar);
		flowerycaterpillar.visible = true;
	});
	c_terminatekillactors();
}

if (hatcon == 4 && !instance_exists(obj_cutscene_master)) {
	global.facing = 0;

	with (flowerycaterpillar)
		forcefacing = 0;

	hatcon = 5;
	rahatnpc.myinteract = 0;
	scr_caterpillar_interpolate("all");
	global.interact = 0;
}

if (hatcon == 6) {
	scr_cutscene_make();
	hatcon = 7;
	var krisloc = findspriteinfo(spr_krisd_dark, "HAT1_ASSETS");
	var loc = 0;

	if (obj_mainchara.bbox_bottom > rahatnpc.marker.bbox_bottom) {
		krisloc = findspriteinfo(spr_krisu_dark, "HAT1_ASSETS");
		loc = 1;
	}

	var suloc = findspriteinfo(spr_debug_sumarker, "HAT1_ASSETS");
	var flloc = findspriteinfo(spr_flowery_walk_left_jacket, "HAT1_ASSETS");
	scr_maincharacters_actors();
	var fl = actor_count + 1;
	flowery_actor = instance_create(flowerycaterpillar.x, flowerycaterpillar.y, obj_actor);
	scr_actor_setup(fl, flowery_actor, "flowery_jacket");
	flowerycaterpillar.visible = false;
	flowery_actor.sprite_index = flowerycaterpillar.sprite_index;
	var krwait = scr_returnwait_instance(kr_actor, krisloc, 4);
	var suwait = scr_returnwait_instance(su_actor, suloc, 6);
	var flwait = scr_returnwait_instance(flowery_actor, flloc, 6);
	c_pannable(1);
	var camloc = scr_genmarker("hatcam");
	c_pan_fancy(camloc.x, camloc.y, max(krwait, suwait, flwait));
	c_sel(kr);
	c_walkdirect(krisloc.x, krisloc.y, krwait);

	if (loc == 0)
		c_delayfacing(krwait + 1, "d");
	else
		c_delayfacing(krwait + 1, "u");

	c_sel(fl);
	c_walkdirect(flloc.x, flloc.y, flwait);
	c_delayfacing(flwait + 1, "l");
	c_sel(su);
	c_walkdirect(suloc.x, suloc.y, suwait);
	c_delayfacing(suwait + 1, "r");
	c_wait(max(suwait, flwait, krwait) + 1);
	c_wait(8);
	c_sprite_set(su, 7323, 0, 0);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* Ralsei^1, you^1, uh^1, ok?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_641_0");
	c_talk_wait();
	c_wait(8);
	c_customfunc(function() {
		grumble = scr_marker_fromasset(findsprite(spr_blcon_grumble), rahatnpc.marker.depth);
		grumble.image_speed = 0.25;
		grumble.image_alpha = 1;
		grumbleflower = scr_marker_fromasset(findsprite(spr_flower_grow, "HAT1_ASSETS"), rahatnpc.marker.depth);
		grumbleflower.image_speed = 0;
		grumbleflower.visible = false;
	});
	c_wait(30);
	c_wait(8);
	c_sndplay(snd_magicsprinkle);
	c_customfunc(function() {
		scr_debug_print("Replace with Harp Sound");
	});
	c_sel(fl);
	c_sprite(spr_flowery_pose_point_cooler);
	c_customfunc(function() {
		with (grumbleflower) {
			visible = true;
			image_index = 0;
			scr_lerpvar("image_index", 0, sprite_get_number(sprite_index) - 1, 18, 2, "out");
		}
	});
	c_wait(18);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\V6* He is now./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_677_0");
	c_talk_wait();
	c_panobj_fancy(kr_actor, 15);
	c_wait(16);
	c_actortokris();
	c_actortocaterpillar();
	c_pannable(0);
	c_customfunc(function() {
		flowerycaterpillar.interpolate = 1;
		var flend = findspriteinfo(spr_flowery_walk_left_jacket, "HAT1_ASSETS");
		setxy(flend.x, flend.y, flowerycaterpillar);
		flowerycaterpillar.visible = true;
	});
	c_terminatekillactors();
}

if (hatcon == 7 && !instance_exists(obj_cutscene_master)) {
	global.facing = 0;

	with (flowerycaterpillar)
		forcefacing = 0;

	hatcon = 10;
	rahatnpc.myinteract = 0;
	scr_caterpillar_interpolate("all");
	global.interact = 0;
}

if (cutscene == 5) {
	if (bcon == 0) {
		var trig = 0;

		with (obj_testoverworldenemy)
			trig = 1;

		if (trig) {
			bcon = 1;
			flowerybattle = scr_marker_ext(flowerycaterpillar.x, flowerycaterpillar.y, flowerycaterpillar.sprite_index, 2, 2, undefined, undefined, undefined, 160);
			flowerycaterpillar.visible = false;
			btime = 0;
			cutscene = 5.1;
		}
	}
}

if (bcon == 1) {
	var flowbat = {
		x: camerax() + 80,
		y: cameray() + 180
	};
	var trig = 0;
	btime++;

	if (btime == 20) {
		var movetime = 11;

		with (flowerybattle) {
			sprite_index = spr_flowery_walk_downright_jacket;
			scr_lerpvar("x", x, flowbat.x, movetime);
			scr_lerpvar("y", y, flowbat.y, movetime);
		}

		bcon = 2;
		scr_delay_var("bcon", 3, movetime + 1);
	}
}

if (bcon == 2) {
	with (flowerybattle) {
		with (scr_afterimage())
			image_alpha = 0.4;
	}
}

if (cutscene == 7) {
	show_debug_message_concat("START OF CUTSCENE=7");
	cutscene = 8;
	scr_cutscene_make();
	scr_maincharacters_actors();
	su_actor.sprite_index = spr_susie_sheeh;
	var campos_start = findspriteinfo(spr_debug_cameraregionpreview, "CUT_AFTERBATTLE1", c_red);
	var camdist = scr_returnwait(campos_start.x, campos_start.y, camerax(), cameray(), 12);
	var flstart = findspriteinfo(spr_flowery_pose_point_cooler, "CUT_AFTERBATTLE1", #FF0033);
	var fl = actor_count + 1;
	flowery_actor = instance_create(flstart.x, flstart.y, obj_actor);
	scr_actor_setup(fl, flowery_actor, "flowery_jacket");
	flowery_actor.sprite_index = flstart.sprite_index;
	var krstart = findspriteinfo(spr_krisl_dark, "CUT_AFTERBATTLE1");
	c_sel(kr);
	c_setxy(krstart.x, krstart.y);
	c_facing("r");
	var sustart = findspriteinfo(spr_susie_shock_r, "CUT_AFTERBATTLE1");
	c_sel(su);
	c_setxy(sustart.x, sustart.y);
	c_sprite(spr_susie_sheeh);
	c_sel(ra);
	c_sprite(spr_pxwhite);
	c_visible(false);
	c_pannable(1);
	c_msgside("bottom");
	c_speaker("flowery");
	c_msgsetloc(0, "\\E2\\Vs* Heh..^1. all according to plant./", "obj_dw_garden_enemyrush_slash_Step_0_gml_797_0");
	c_facenext("susie", "7");
	c_msgnextloc("\\E7* Dude^1! That was actually kinda sick!!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_799_0");
	c_talk();
	c_wait_box(0);
	c_wait_box(2);
	c_wait_talk();
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_shrug_downleft_jacket);
	c_customfunc(function() {
		global.writersnd[0] = snd_flowery_voiceclip_stingus;
	});
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\Vz* Yeah^1, I have maximum stats!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_817_0");
	c_talk_wait();
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_customfunc(function() {
		with (rahatnpc)
			setxy(999999, y);
	});
	var raloc = findspriteinfo(spr_ralsei_raisefromground, "CUT_AFTERBATTLE1");
	c_sel(ra);
	c_visible(true);
	c_setxy(raloc.x, raloc.y);
	c_sprite(raloc.sprite_index);
	c_autowalk(0);
	c_shakeobj();
	c_sndplay(snd_wing);
	c_wait(15);
	c_customfunc(function() {
		with (ra_actor)
			scr_lerpvar("image_index", 0, 3, 8, 2, "out");
	});
	c_wait(8);
	c_sel(kr);
	c_facing("r");
	c_wait(20);
	c_sel(fl);
	c_facing("l");
	c_customfunc(function() {
		with (ra_actor) {
			var imgspeed = 3;
			sprite_index = spr_ralsei_popout;
			image_index = 0;
			image_speed = 0;
			var imnum = sprite_get_number(spr_ralsei_popout) - 1;
			scr_lerpvar("image_index", 0, imnum, imnum * imgspeed);
			scr_delay_var("x", x - 2, 10 * imgspeed);
			scr_delay_var("y", y + 2, 10 * imgspeed);
			snd_play_delay(snd_noise, 1 * imgspeed, 0.7, 1);
			snd_play_delay(snd_noise, 8 * imgspeed, 0.7, 1.4);
			snd_play_delay(snd_wing, 10 * imgspeed, 0.7, 1);
		}
	});
	c_wait(42);
	var rawalkto = findspriteinfo(spr_ralseil, "CUT_AFTERBATTLE1", c_yellow);
	c_sel(ra);
	c_setxy(rawalkto.x, rawalkto.y);
	c_sprite_set(ra, 3788, 0, 0);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ED* Y..^1. you can't just give yourself 999 in everything!!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_893_0");
	c_talk_wait();
	c_sel(fl);
	c_facing("l");
	c_autowalk(1);
	c_sel(ra);
	c_setxy(rawalkto.x, rawalkto.y);
	c_facing("r");
	var flidletowalkleft1 = findspriteinfo(spr_flowery_walk_downleft, "CUT_AFTERBATTLE1", c_yellow);
	var flidletowalkleft2 = findspriteinfo(spr_flowery_walk_downleft, "CUT_AFTERBATTLE1", c_blue);
	var flwalkwait = scr_returnwait_instance(flidletowalkleft1, flidletowalkleft2, 4);
	var flra = findspriteinfo(spr_flowery_ralseidark_shoulder);
	c_sel(fl);
	c_setxy(flidletowalkleft1.x, flidletowalkleft1.y);
	c_walkdirect(flidletowalkleft2.x, flidletowalkleft2.y, flwalkwait);
	c_wait(flwalkwait + 1);
	c_sel(ra);
	c_visible(false);
	c_setxy(rawalkto.x, rawalkto.y);
	c_sel(fl);
	c_sprite(spr_flowery_ralseidark_shoulder_b);
	c_setxy(flra.x, flra.y);
	c_autowalk(0);
	c_imagespeed(0);
	c_imageindex(0);
	c_wait(6);
	c_imageindex(1);
	c_sprite(spr_flowery_ralseidark_shoulder);
	c_sndplay_x(snd_noise, 0.7, 1.2);
	c_wait(4);
	c_imageindex(2);
	c_wait(15);
	c_msgstay(5);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E2\\VN* Heh^1, guess you'd be the expert^1, Raly.../%", "obj_dw_garden_enemyrush_slash_Step_0_gml_939_0");
	c_talk();
	c_wait_talk();
	c_msgstay(0);
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* What are you guys talking about?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_961_0");
	c_facenext("ralsei", "K");
	c_msgnextloc("\\EK* Huh^1? Umm^1, I.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_963_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0\\VS* Hey^1, let's keep this conversation later./", "obj_dw_garden_enemyrush_slash_Step_0_gml_965_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* (Flowery left the party.)/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_967_0");
	c_talk();
	c_wait_box(2);
	c_sel(fl);
	c_sprite(spr_flowery_ralseidark_shoulder_b);
	c_imageindex(3);
	c_wait_box(4);
	c_sel(ra);
	c_visible(1);
	c_sprite_set(ra, 3788);
	var flloc_1 = findspriteinfo(spr_flowery_walk_downleft, "CUT_AFTERBATTLE1", c_blue);
	c_sel(fl);
	c_setxy(flloc_1.x, flloc_1.y);
	c_facing("l");
	c_imageindex(0);
	c_wait_box_end(6);
	c_sel(fl);
	c_facing("r");
	c_wait_talk();
	c_customfunc(function() {
		snd_volume(global.currentsong[1], 0, 60);
	});
	var flloc_2 = findspriteinfo(spr_flowery_walk_right_jacket_hand_up, "CUT_AFTERBATTLE2", #42FF3F);
	var flloc_2wait = scr_returnwait_instance(flloc_1, flloc_2, 4);
	c_sel(fl);
	c_autowalk(1);
	c_walkdirect(flloc_2.x, flloc_2.y, flloc_2wait);
	c_wait(flloc_2wait);
	c_customfunc(function() {
		maketreasure = true;
	});
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VH* I have my own parties to attend to^1. With your dad./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1013_0");
	c_msgnextloc("\\E0\\V2* Ciao!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1014_0");
	c_talk();
	c_wait_box(0);
	c_wait_box(1);
	c_customfunc(function() {
		fakebouncingflowery = scr_marker_frominstance(flowery_actor);

		with (fakebouncingflowery) {
			sprite_index = spr_flowery_walk_right_jacket_hand_up;
			image_speed = 0.16666666666666666;
			con = 0;
			targspeed = 4;
			hspeed = targspeed;
			timer = 0;
			maxloc = camerax() + 640;
		}

		bcon = -1;
	});
	c_sel(fl);
	c_visible(0);
	c_wait_talk();
	c_customfunc(function() {
		with (fakebouncingflowery) {
			con = 1;
			scr_doom(id, 240);
		}
	});
	var camloc_almsotover = findspriteinfo(spr_debug_cameraregionpreview, "CUT_AFTERBATTLE1", #65FF72);
	c_pan_fancy(camloc_almsotover.x, camloc_almsotover.y, 30);
	c_wait(30);
	c_sprite_set(ra, 1077, 0, 0);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EE* S-stupid Flowery..^1. why does he have to be so.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1060_0");
	c_facenext("susie", "C");
	c_msgnextloc("\\EC* Yeah^1, talk about a jerk./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1062_0");
	c_msgfunc(function() {
		with (su_actor)
			setxy(x - 10, y - 6);

		sprite_set(su_actor, 7431);
	});
	c_msgnextloc("\\EL* ..^1. WAS pretty cool how he beat those guys though./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1063_0");
	c_msgsprite(su, 576);
	c_msgfunc(function() {
		with (su_actor)
			setxy(x + 10, y + 6);
	});
	c_facenext("ralsei", "3");
	c_msgnextloc("\\E3* S-Susie!?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1067_0");
	c_msgfunc(function() {
		with (ra_actor) {
			scr_shakeobj();
			sprite_index = spr_ralsei_shock_overworld_left;
			snd_play(snd_wing);
		}
	});
	c_facenext("susie", "M");
	c_msgnextloc("\\EM* Look^1, I'm not saying he's not weird^1! But^1, y'know./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1076_0");
	c_msgfunc(function() {
		with (su_actor)
			setxy(x - 10, y - 6);

		sprite_set(su_actor, 7431);
	});
	c_msgnextloc("\\EA* Maybe he's^1, uh^1, a useful jerk...?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1080_0");
	c_msgsprite(su, 587);
	c_msgfunc(function() {
		with (su_actor)
			setxy(x + 10, y + 6);
	});
	c_facenext("ralsei", "D");
	c_msgnextloc("\\ED* .../%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1087_0");
	c_msgsprite(ra, 7975);
	c_talk();
	c_wait_talk();
	var suendpoint = findspriteinfo(spr_susie_walk_right_dw, "CUT_AFTERBATTLE1");
	var raendpoint = findspriteinfo(spr_ralseir, "CUT_AFTERBATTLE1");
	var rawait = scr_returnwait_instance(rawalkto, raendpoint, 6);
	var suwait = scr_returnwait_instance(sustart, suendpoint, 4);
	var waittime = max(suwait, rawait) + 1;
	c_sel(ra);
	c_autowalk(1);
	c_autodepth(1);
	c_walkdirect(raendpoint.x, raendpoint.y, rawait);
	c_sprite_set(ra, 7975, 0, 0.25);
	c_delay_sprite(rawait + 1, ra, 3105, 0, 0);
	c_sel(su);
	c_walkdirect(suendpoint.x, suendpoint.y, suwait);
	c_delayfacing(suwait + 1, "r");
	c_panobj_fancy(kr_actor, waittime);
	c_wait(waittime);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EC* ..^1. let's just go./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1118_0");
	c_msgsprite(ra, 3105);
	c_talk();
	c_wait_talk();
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		global.facing = 0;
		snd_free_all();
		scr_musicer("field_of_hopes_insaneintherain_loop.ogg", 0.7, 1, undefined, 30);
		audio_sound_set_track_position(global.currentsong[1], getpausesong);
	});
	c_wait(2);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscene == 8 && !instance_exists(obj_cutscene_master)) {
	stayinteract = false;
	makesave();

	with (obj_caterpillar_generic) {
		show_debug_message_concat("floweryGOne");
		instance_destroy();
	}

	makenpc = 1;
	global.interact = 0;
	obj_mainchara.freeze = 0;
	scr_caterpillar_interpolate("all");
	cutscene = 9;
	global.plot = plot1;
}

if (bcon == 3.1) {
	stayinteract = true;
	scr_speaker("no_name");
	msgsetloc(0, "* Some enemies showed up!/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1158_0");
	scr_anyface_next("flowery", "0");
	msgnextloc("\\E0\\Vl* Heh^1, Leaf it to me!/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1160_0");
	b_make(10, -6);
	bcon = 3.2;
	timer = 0;
}

if (bcon == 3.2 && !b_ex()) {
	timer++;

	if (timer == 6) {
		if (flvoice())
			snd_play_flowery(317);

		flowerybattle.sprite_index = spr_flowery_pose;

		with (flowerybattle)
			scr_flip("h");
	}

	var targtime = 90;

	if (button3_h() || !flvoice())
		targtime = 6;

	if (timer >= targtime) {
		timer = 0;
		bcon = 3.25;
	}
}

if (bcon == 3.25) {
	timer++;

	if (timer == 1) {
		with (flowerybattle) {
			scr_flip("h");
			sprite_index = spr_flowery_shrug_spin;
			image_speed = 0.5;
			image_index = 999;
			depth = 15;
			scr_lerpvar("x", x, camerax() + 360, 15);
			vspeed = -18;
			gravity = 2;
		}
	}

	if (timer > 1) {
		var rainbow = flrainbow();
		var col = rainbow[scr_wrap(timer, 0, array_length(rainbow) - 1)];

		with (flowerybattle) {
			with (scr_afterimage_fog(undefined, col, 8)) {
				depth = (other.depth + 40) - obj_dw_garden_enemyrush.timer;
				image_speed = 0;
			}
		}
	}

	if (timer == 16) {
		with (flowerybattle) {
			sprite_index = spr_flowery_walk_downright;
			image_index = 0;
			y = cameray() + 164;
			gravity = 0;
			vspeed = 0;
			image_speed = 0;
			snd_play(snd_noise);
			other.bcon = 3.29;
			other.timer = 0;
		}
	}
}

if (bcon == 3.29) {
	timer++;

	if (timer == 15) {
		timer = 0;
		bcon = 3.3;
	}
}

if (bcon == 3.3) {
	timer++;
	var fl = flowerybattle;

	if (timer == 5) {
		fl.sprite_index = spr_flowery_grabfloradins;
		fl.image_index = 0;
		fl.image_speed = 0;

		with (obj_floradinn_enemy) {
			if (x < (cx + 386))
				other.leftfl = scr_marker_frominstance();
			else
				other.rightfl = scr_marker_frominstance();

			visible = false;
		}

		leftfl.image_blend = c_white;
		rightfl.image_blend = c_white;
	}

	if (timer == 8)
		fl.image_index = 1;

	if (timer == 11) {
		scr_battle_sprite_set("susie", spr_susie_sheeh, 0, 0);

		with (obj_herosusie)
			scr_shakeobj();

		fl.image_index = 2;
		snd_play(snd_grab, 0.7, 1);
		rightfl.visible = false;
	}

	if (timer == 14)
		fl.image_index = 3;

	if (timer == 17)
		fl.image_index = 4;

	if (timer == 20) {
		fl.image_index = 5;
		snd_play(snd_grab, 0.7, 1.2);
		leftfl.visible = false;
	}

	if (timer == 23)
		fl.image_index = 5;

	if (timer == 26)
		fl.image_index = 6;

	if (timer == 29) {
		snd_play(snd_wing);
		fl.image_index = 7;
	}

	if (timer == 33)
		fl.image_index = 8;

	if (timer == 45) {
		snd_play(snd_coaster_kiss);
		heart = scr_marker_ext(cx + 386, cy + 102, spr_kissheart, 2, 2, undefined, undefined, undefined, 0);

		with (heart) {
			gravity = 0.5;
			vspeed = -3;
			hspeed = 2;
			scr_lerpvar("image_xscale", 2, 1, 12);
			scr_lerpvar("image_yscale", 2, 1, 12);
			scr_lerpvar("image_alpha", 4, 0, 9);
			scr_doom(id, 9);
		}

		fl.image_index = 9;
	}

	if (timer == 48)
		fl.image_index = 10;

	if (timer == 51)
		fl.image_index = 11;

	if (timer == 63)
		fl.image_index = 12;

	if (timer == 75)
		fl.image_index = 13;

	if (timer == 83) {
		snd_play(snd_wing);
		snd_play(snd_sparkle_gem);
		fl.image_index = 14;

		with (leftfl) {
			image_speed = 0;
			image_index = 0;
			sprite_index = spr_enemy_floradin_spared;
			scr_flip("h");
			visible = true;
			setxy(cx + 384, cy + 142 + 4);
			depth = fl.depth - 10;
			gravity = 0.5;
			vspeed = -24;
		}

		with (rightfl) {
			image_speed = 0;
			image_index = 0;
			sprite_index = spr_enemy_floradin_spared;
			visible = true;
			setxy(cx + 398, cy + 142 + 4);
			depth = fl.depth + 10;
			gravity = 0.5;
			vspeed = -24;
		}

		with (fl)
			scr_delay_var("image_index", 15, 2);

		with (fl)
			scr_delay_var("image_index", 16, 4);

		bcon = 3.4;
		timer = 0;
	}
}

if (bcon == 3.4) {
	timer++;

	if ((timer % 2) == 0) {
		var makers = [leftfl, rightfl];

		for (var i = 0; i < array_length(makers); i++) {
			with (makers[i]) {
				var xloc = x + 38 + random_range(-16, 16);

				if (i == 0)
					xloc -= 76;

				with (scr_marker_ext(xloc, y + 56 + random_range(-4, 6), spr_shine_white, 2, 2, 0.2, 0, undefined, depth + 1, undefined, 15)) {
					gravity = 0.5;
					scr_lerpvar("image_alpha", random_range(1, 2), 0, irandom_range(15, 20));
				}
			}
		}
	}

	if (timer == 30) {
		leftfl.gravity = 0;
		leftfl.vspeed = 0;
		rightfl.gravity = 0;
		rightfl.vspeed = 0;
		leftfl.visible = false;
		rightfl.visible = false;
		global.typer = 96;
		global.writersnd[0] = snd_flowery_voiceclip_heh_it_s_my_jarona;
		msgsetloc(0, "\\E0\\VzHeh^1, How'd you&like my Jarona/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1416_0");
		scr_enemyblcon(flowerybattle.x - 40, flowerybattle.y + 32, 10);

		with (flowerybattle) {
			x += 8;
			y += 2;
			sprite_index = spr_flowery_pose_point_cooler;
		}

		snd_play(snd_wing);
		timer = 0;
		bcon = 3.5;
	}
}

if (bcon == 3.5 && !instance_exists(obj_battleblcon)) {
	safe_delete(leftfl);
	safe_delete(rightfl);
	bcon = 9.99;
}

if (makenpc) {
	kissedfloradinn = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_spared, lay, #C528FF));
	kissedfloradinn2 = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_spared, lay, #FF9999));

	if (makenpc == 1) {
		kissingenthusiast = scr_makenpc_fromasset(findsprite(spr_enemy_floradin, "CUT_AFTERBATTLE2", #72FF7E));
		kissingenthusiast.flowery = -4;
	}

	kissedfloradinn.watered = false;
	kissedfloradinn.watertalk = 0;
	kissedfloradinn.marker.flowermarker = -4;

	kissedfloradinn.can_water = function() {
		return kissedfloradinn.marker.flowermarker == -4;
	};

	kissedfloradinn2.watered = false;
	kissedfloradinn2.watertalk = 0;
	kissedfloradinn2.marker.flowermarker = -4;

	kissedfloradinn2.can_water = function() {
		return kissedfloradinn2.marker.flowermarker == -4;
	};

	with (kissedfloradinn)
		marker.image_blend = c_white;

	with (kissedfloradinn2)
		marker.image_blend = c_white;

	with (kissingenthusiast)
		marker.image_blend = c_white;

	kissedfloradinn.draw_watering_reticle = function() {
		with (obj_dw_garden_enemyrush.kissedfloradinn.marker) {
			if (flowermarker == -4)
				scr_draw_outline(2, 16776960, 1);
		}
	};

	kissedfloradinn2.draw_watering_reticle = function() {
		with (obj_dw_garden_enemyrush.kissedfloradinn2.marker) {
			if (flowermarker == -4)
				scr_draw_outline(2, 16776960, 1);
		}
	};

	makenpc = 0;
}

function loadtext(arg0) {
	if (watered) {
		if (watertalk == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Wow^1, I can't believe I was watered by Master Flowery's kiss.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1466_0");

			if (global.flag[1311] == 1) {
				scr_anyface_next("ralsei", "9");
				msgnextloc("\\E9* That's not what that was.../%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1469_0");
			} else {
				scr_anyface_next("ralsei", "X");
				msgnextloc("\\EX* That's not what that was.../%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1472_0");
			}
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* This moisture..^1. it must be from my tears.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1478_0");
			msgnextloc("* After getting a great Kiss from Master Flowery.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1479_0");

			if (global.flag[1311] == 1) {
				scr_anyface_next("ralsei", "H");
				msgnextloc("\\EH* Is anyone listening?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1482_0");
			} else {
				scr_anyface_next("ralsei", "U");
				msgnextloc("\\EU* Is anyone listening?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1485_0");
			}
		}
	} else if (arg0 == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* A k-kiss from Master Flowery..^1. I'm so happy I can't believe it.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1492_0");

		if (global.flag[1311] == 1) {
			scr_anyface_next("ralsei", "G");
			msgnextloc("\\EG* Umm..^1. do you guys realize you kissed each other...?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1495_0");
		} else {
			scr_anyface_next("ralsei", "o");
			msgnextloc("\\Eo* Umm..^1. do you guys realize you kissed each other...?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1498_0");
		}
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* My first kiss..^1. I'm glad it was with Master Flowery^1. He was so gentle.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1504_0");

		if (global.flag[1311] == 1) {
			scr_anyface_next("ralsei", "J");
			msgnextloc("\\EJ* Guys?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1508_0");
		} else {
			scr_anyface_next("ralsei", "o");
			msgnextloc("\\Eo* Guys?/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1511_0");
		}
	}

	if (watered) {
		with (obj_dw_garden_enemyrush.kissedfloradinn)
			watertalk = 1;

		with (obj_dw_garden_enemyrush.kissedfloradinn2)
			watertalk = 1;
	} else {
		with (obj_dw_garden_enemyrush.kissedfloradinn)
			talked = 1;

		with (obj_dw_garden_enemyrush.kissedfloradinn2)
			talked = 1;
	}
}

with (kissedfloradinn) {
	if (myinteract == 3) {
		global.interact = 1;
		loadtext(talked);
		d_make();
		myinteract = 999;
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

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (kissedfloradinn2) {
	if (myinteract == 3) {
		global.interact = 1;
		loadtext(talked);
		d_make();
		myinteract = 999;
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

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (kissingenthusiast) {
	if (myinteract == 3) {
		global.interact = 1;

		if (!talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* That was so romantic^1, I got SPAREd just by watching it happen./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1591_0");
			msgnextloc("* It must be because Master Flowery's romance stats are..^1. maximum./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1592_0");
			scr_anyface_next("susie", "M");
			msgnextloc("\\EM* Romance stat^1? Umm^1, how did he^1, uh^1, increase that?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1594_0");
			scr_anyface_next("ralsei", "C");
			msgnextloc("\\EC* There ISN'T a romance stat./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1596_0");
			scr_anyface_next("susie", "S");
			msgnextloc("\\ES* Oh./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1598_0");
			msgnextloc("\\ET* Uhhh^1, what stats are there^1, then?/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1599_0");
			scr_anyface_next("ralsei", "K");
			msgnextloc("\\EK* H-huh^1? U-umm..^1. w-well.../", "obj_dw_garden_enemyrush_slash_Step_0_gml_1601_0");
			scr_anyface_next("flowery", "2");
			msgnextloc("\\E2\\Vf* Don't worry Sus^1. I'll explain later./", "obj_dw_garden_enemyrush_slash_Step_0_gml_1603_0");
			scr_anyface_next("susie", "9");
			msgnextloc("\\E9* Cool. Thanks^1, Flowery.\\T+^1^1\\V0\\f0^1^1\\f1/%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1606_0");

			if (!flvoice())
				global.msg[global.msgno] = string_replace(global.msg[global.msgno], "\\V0", "");

			var sf = {
				x: 227,
				y: 35
			};

			if (global.lang == "ja") {
				sf = {
					x: 225,
					y: 35
				};
			}

			var sf1 = stringsetloc("Flowery stat", "obj_dw_garden_enemyrush_slash_Step_0_gml_1610_0");
			scr_smallface(0, "flowery", 0, sf.x, sf.y, sf1);
			sf = {
				x: 320,
				y: 65
			};

			if (global.lang == "ja") {
				sf = {
					x: 294,
					y: 65
				};
			}

			var sf2 = stringsetloc("THAT DOESN'T EXIST EITHER!!", "obj_dw_garden_enemyrush_slash_Step_0_gml_1615_0");
			scr_smallface(1, "ralsei", 17, sf.x, sf.y, sf2);
			myinteract = 998;
			d_make(1);
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* You guys talk too much^1. Except Flowery./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1621_0");
			myinteract = 999;
			d_make();
		}

		talked++;
	}

	if (myinteract == 998) {
		if (d_ex()) {
			if (instance_exists(obj_writer)) {
				if (scr_getmsgno_d() >= 11) {
					flowery = scr_marker_ext(scr_even(camerax() + 520), cameray() + 319, spr_flowery_shrug_downleft, 2, 2, undefined, undefined, undefined, obj_writer.depth + 10);

					with (flowery)
						scr_lerpvar("y", y, cameray() + 250, 12, -1, "out");

					myinteract = 998.9;
				}
			}
		} else {
			myinteract = 998.9;
		}
	}

	if (myinteract == 998.9) {
		if (d_ex()) {
			if (instance_exists(obj_writer)) {
				if (scr_getmsgno_d() >= 13) {
					with (flowery) {
						with (obj_lerpvar) {
							if (target == other.id)
								instance_destroy();
						}

						gravity = 1.5;
						scr_doom(id, 8);
					}

					myinteract = 999;
				}
			}
		} else {
			myinteract = 999;
		}
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (global.typer != 6)
			trig = 1;

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (fakebouncingflowery) {
	hspeed = lerp(hspeed, targspeed, 0.25);

	if (con == 0) {
		if (bbox_right >= (maxloc - 4)) {
			hspeed = -8;
			snd_play(snd_wing, 0.2, 0.6 + random_range(0, 0.2));
		}
	}
}

if (maketreasure) {
	maketreasure = false;
	treasure = scr_makenpc_fromasset(findsprite(spr_treasurebox, "NPCs"));
	treasure.marker.image_index = 0;
	treasure.money = -4;
	treasure.subo = -4;

	if (global.flag[1412] == 1)
		treasure.x = room_width * 4;
}

event_user(4);

with (plaque) {
	siner++;

	if (sparkle == -2)
		sparkle = scr_marker_ext(x + 24, y - 4, spr_shine_white, 2, 2, 0.125, undefined, undefined, marker.depth - 1);

	if (i_ex(sparkle))
		sparkle.image_alpha = (sin(siner / 15) * 0.25) + 0.75;

	if (myinteract == 3) {
		if (i_ex(sparkle)) {
			with (sparkle) {
				with (scr_afterimagefast())
					image_speed = other.image_speed;

				instance_destroy();
			}

			sparkle = -4;
		}

		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a locked door with an inscription.)/", "obj_dw_garden_enemyrush_slash_Step_0_gml_1745_0");
		msgnextloc("* FLOWERS are symbols of LOVE.\n* Defeat the enemies in the manner befitting of a FLOWER./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1746_0");
		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

if (cutscene == 5) {
	if (obj_mainchara.y > 328) {
		obj_mainchara.y = 328;
		global.interact = 1;
		cutscene = 5.0001;
		scr_speaker("flowery");
		msgsetloc(0, "\\E0\\V7* Wow^1, that's no way./%", "obj_dw_garden_enemyrush_slash_Step_0_gml_1769_0");
		d_make(undefined, undefined, undefined, 1);
	}
}

if (cutscene == 5.0001 && !d_ex()) {
	cutscene = 5;
	global.interact = 0;
}

with (kissedfloradinn) {
	with (marker)
		other.depth = depth;
}

with (kissedfloradinn2) {
	with (marker)
		other.depth = depth;
}
