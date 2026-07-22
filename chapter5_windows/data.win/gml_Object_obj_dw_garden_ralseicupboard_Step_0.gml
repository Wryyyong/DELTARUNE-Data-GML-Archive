if (!init) {
	if (global.flag[1306] > 0) {
		with (obj_doorAny)
			doorFadeMusic = false;
	}

	init = 1;
}

if (lightscon == 0) {
	var trig = 0;

	for (var i = 0; i < array_length(lightsnpc); i++) {
		if (lightsnpc[i].myinteract == 3)
			trig = 1;
	}

	if (trig) {
		scr_speaker("no_name");
		msgsetloc(0, "* (It's an inconveniently shaped lamp.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1216_0");
		d_make();
		lightscon = 1;
		global.interact = 1;
	}
}

if (lightscon == 1 && !d_ex()) {
	lightscon = 0;

	for (var i = 0; i < array_length(lightsnpc); i++)
		lightsnpc[i].myinteract = 0;

	global.interact = 0;
}

if (cutscene == 0) {
	if (scr_trigcheck("cut1") || cupboard.myinteract == 3) {
		global.interact = 1;
		cutscene = -1;
		scr_delay_var("cutscene", 1, 1);
		scr_getchar(3);

		with (scr_makecaterpillar(room_width, room_height, 3, 1)) {
			halign = 2;
			valign = 12;
			x -= halign;
			y -= valign;
		}
	}
}

if (cutscene == 1) {
	cutscene = 2;
	var ver = 0;

	if (cupboard.myinteract == 3) {
		ver = 1;
		cupboard.myinteract = 99;
	}

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_sel(ra);
	c_autowalk(0);
	c_sprite(spr_ralsei_skid);
	c_var_instance(ra_actor, "visible", false);

	if (ver == 0) {
		c_sel(su);
		c_customfunc(function() {
			var susie = -4;

			with (obj_actor) {
				if (name == "susie")
					susie = id;
			}

			with (scr_marker_ext(scr_even(susie.x + (susie.sprite_width / 2)), scr_even(susie.y) - 20, spr_exc, 2, 2, undefined, undefined, undefined, susie.depth - 1)) {
				scr_limitval_upper(id, "y", y);
				vspeed = -6;
				gravity = 1;
				scr_doom(id, 20);
			}
		});
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\EC* Hey^1, Kris^1, I just realized.../", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_84_0");
		c_msgnextloc("\\E6* Where the hell is Ralsei?/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_85_0");
		c_talk_wait();
	}

	var krpos1 = scr_charmarker("kris", "cut1_interact");
	var supos1 = scr_charmarker("susie", "cut1_interact");
	var campos1 = scr_genmarker("cut1_campos1");

	if (ver == 1) {
		var krtime = scr_returnwait_instance(kr_actor, krpos1, 4);
		var sutime = scr_returnwait_instance(su_actor, supos1, 6);
		var waittime = max(krtime, sutime, 15);
		c_sel(kr);
		c_walkdirect(krpos1.x, krpos1.y, krtime);
		c_delayfacing(krtime + 1, "u");
		c_sel(su);
		c_walkdirect(supos1.x, supos1.y, sutime);
		c_delayfacing(sutime + 1, "u");
		c_pan_fancy(campos1.x, campos1.y, waittime + 1);
		c_wait(waittime + 1 + 15);
	}

	var krpos2 = scr_charmarker("kris", "cut1_pos2");
	var supos2 = scr_charmarker("susie", "cut1_pos2");

	if (ver == 0) {
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_sheeh);
		c_var_instance(su_actor, "hspeed", -6);
		c_var_instance(su_actor, "friction", 0.5);
		c_sel(kr);
		c_facing("r");
	}

	if (ver == 1) {
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_sheeh_flip);
		c_jump(supos2.x, supos2.y, 8, 4);
		c_sel(kr);
		c_autowalk(0);
		c_facing("r");
		c_jump(krpos2.x, krpos2.y, 8, 4);
	}

	c_customfunc(function() {
		with (obj_dw_garden_ralseicupboard) {
			with (cupboard.marker)
				scr_lerpvar("image_index", 0, 5, 8, 3, "out");
		}
	});
	c_wait_if(cupboard.marker, "image_index", ">", 2.8);
	c_sndplay(snd_locker);
	var spritesArray = layer_get_all_elements("cut1_assets");
	var rapos1, rapos2;

	for (var i = 0; i < array_length(spritesArray); i++) {
		if (layer_sprite_get_sprite(spritesArray[i]) == 3109)
			rapos1 = scr_assetgetinfo(spritesArray[i]);

		if (layer_sprite_get_sprite(spritesArray[i]) == 7452)
			rapos2 = scr_assetgetinfo(spritesArray[i]);
	}

	c_sel(ra);
	c_autodepth(false);
	c_depth(cupboard.marker.depth - 10);
	c_sprite(spr_ralsei_fallfromcabinet);
	c_setxy(rapos1[2], rapos1[3]);
	c_var_instance(ra_actor, "visible", true);
	c_imagespeed(0.08333333333333333);
	c_wait_if(ra_actor, "image_index", ">=", 5);
	c_snd_play_x(snd_wing, 0.8, 1.2);
	c_wait_if(ra_actor, "image_index", ">=", 7);
	c_snd_play_x(snd_wing, 0.6, 0.8);
	c_imagespeed(0);

	if (ver == 1) {
		c_wait(12);
		c_sel(su);
		c_sprite(spr_susie_walk_left_dw_look_down);
	}

	c_sel(ra);
	c_wait(15);
	c_autodepth(1);
	c_setxy(rapos2[2], rapos2[3]);
	c_sprite(spr_ralsei_fallen_rubhead);
	c_imagespeed(0.125);

	if (ver == 0) {
		c_wait(30);
		var sustart = {
			x: su_actor.x,
			y: su_actor.y
		};
		var loc0 = findspriteinfo(spr_susie_walk_down_dw, "cut1_sulocs", undefined, undefined);
		var loc1 = findspriteinfo(spr_susiel_dark, "cut1_sulocs", undefined, undefined);
		var loc2 = findspriteinfo(spr_susie_walk_left_dw, "cut1_sulocs", undefined, undefined);
		var locs = [{
			inst: loc0,
			pref: "h",
			spd: 6
		}, {
			inst: loc1,
			pref: "v",
			spd: 6
		}, {
			inst: loc2,
			pref: "h",
			spd: 4
		}];
		c_wait(5);
		c_sel(su);
		c_autowalk(1);
		var wait = c_walktostraight_list(sustart, locs, "l");
		c_sel(kr);
		c_walkto(krpos2, wait, "r");
		c_pan_fancy(campos1.x, campos1.y, wait);
		c_wait(wait);
	}

	if (scr_flag_get(1743) == 0) {
		c_msgside("top");
		c_speaker("ralsei");
		c_msgsetloc(0, "\\EC* Ah..^1. ahh!^1! Kris!^1! Susie!!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_223_0");
		var sustring = stringsetloc("... something good inside? Think I can fit?", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_225_0");
		scr_smallface(0, "susie", 25, 190, "bottom", sustring);
		c_facenext("susie", "6");
		c_msgnextloc("\\E6* Woah^1, why were you in there?\\f0/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_229_0");
		c_facenext("ralsei", "V");
		c_msgnextloc("\\EV* No^1! That..^1. that stupid flower guy stuck me in here!!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_231_0");
		c_msgnextloc("\\Ec* He..^1. he didn't want Asgore to see me^1, so he.../%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_232_0");
		c_talk();
		c_wait_box_end(0);
		c_sel(ra);
		c_imagespeed(0);
		c_wait_box_end(2);
		c_sel(su);
		c_facing("u");
		c_wait_box(4);
		c_sel(su);
		c_facing("l");
		c_wait_talk();
		c_sel(ra);
		var pos = scr_charmarker("ralsei", "cut1_pos3");
		c_setxy(pos.x, pos.y + 8);
		c_sprite(spr_ralsei_getup_annoyed);
		c_sndplay_x(snd_wing, 0.7, 0.8);
		c_shakeobj();
		c_wait(12);
		c_sndplay_x(snd_wing, 0.7, 1);
		c_setxy(pos.x, pos.y - 8);
		c_sprite(spr_ralsei_annoyed_down);
		var rapos = scr_charmarker("ralsei", "cut1_pos3");
		c_sel(ra);
		c_setxy(rapos.x, rapos.y);
		c_autowalk(true);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\El* Ugh^1, what is his problem^1, anyhow?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_271_0");
		c_facenext("susie", "M");
		c_msgnextloc("\\EM* Yeah^1, talk about a pain in the ass! That guy was--/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_273_0");
		c_talk();
		c_wait_box_end(2);
		c_sel(su);
		c_sprite(spr_susie_walk_left_dw_unhappy);
		c_wait_talk();
		c_customfunc(function() {
			with (obj_actor) {
				if (name == "susie") {
					var count = 0;
					count += 7;
					scr_delay_var("sprite_index", 2053, count);
					snd_play_delay(snd_xylophone_blink, count, undefined, 1);
					count += 7;
					scr_delay_var("sprite_index", 584, count);
					count += 7;
					scr_delay_var("sprite_index", 2053, count);
					snd_play_delay(snd_xylophone_blink, count, undefined, 1);
					count += 7;
					scr_delay_var("sprite_index", 2783, count);
				}
			}
		});
		c_wait(36);
		c_wait(30);
		c_sndplay(snd_suslaugh);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_laugh_dw);
		c_sel(ra);
		c_sprite(spr_ralsei_shocked_subtle_right);
		c_customfunc(function() {
			with (ra_actor)
				scr_shakeobj(undefined, 6);
		});
		c_customfunc(function() {
			with (obj_actor) {
				if (name == "susie") {
					image_index = 1;
					scr_delay_var("image_index", 0, round(2.46));
					scr_delay_var("image_index", 1, round(9.06));
					scr_delay_var("image_index", 0, round(14.61));
					scr_delay_var("image_index", 1, round(22.02));
					scr_delay_var("image_index", 0, round(27.93));
					scr_delay_var("image_index", 1, round(35.22));
				}
			}
		});
		c_wait(35);
		c_msgside("top");
		c_speaker("susie");
		c_msgsetloc(0, "\\E7* Wait^1, Ralsei^1, since when were YOU such a hater!?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_323_0");
		c_facenext("ralsei", "O");
		c_msgnextloc("\\EO* N-no^1, I just..^1. err.../", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_325_0");
		c_msgnextloc("\\El* Nevermind!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_326_0");
		c_msgnextloc("\\EE* Let's just go./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_327_0");
		c_facenext("susie", "2");
		c_msgnextloc("\\E2* Heh^1, got it./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_329_0");
		c_talk();
		c_wait_box(0);
		c_wait_box(2);
		c_sel(ra);
		c_sprite(spr_ralsei_walk_down_blush);
		c_sel(su);
		c_imageindex(0);
		c_facing("l");
		c_wait_box(3);
		c_sel(ra);
		c_sprite(spr_ralsei_annoyed_down);
		c_wait_box(4);
		c_facing("l");
		c_wait_talk();
	} else {
		c_sel(ra);
		var pos = scr_charmarker("ralsei", "cut1_pos3");
		c_setxy(pos.x, pos.y + 8);
		c_sprite(spr_ralsei_getup_annoyed);
		c_sndplay_x(snd_wing, 0.7, 0.8);
		c_shakeobj();
		c_wait(12);
		c_sndplay_x(snd_wing, 0.7, 1);
		c_setxy(pos.x, 626);
		c_sprite(spr_ralsei_walk_down);
		c_halt();
		c_wait(5);
		c_autowalk(0);
		c_sprite(spr_ralsei_walk_left);
		c_walk("l", 2, 4);
		c_imageindex(1);
		c_wait(4);
		c_imageindex(0);
		c_wait(4);
		c_sprite(spr_ralsei_walk_left_smile);
		c_sel(su);
		c_sprite(spr_susie_surprised_left);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\E1* Kris!^1! You're okay!!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_379_0");
		c_facenext("susie", "K");
		c_msgnextloc("\\EK* Hey^1, uh^1, why were you in there?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_381_0");
		c_facenext("ralsei", "K");
		c_msgnextloc("\\EK* Oh^1, that stupid Flowery put me in here./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_383_0");
		c_msgnextloc("\\E1* But^1, Kris^1! I'm just happy you're okay.../", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_384_0");
		c_msgnextloc("\\E2* I hope we can have a great day today!/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_385_0");
		c_talk();
		c_wait_box(2);
		c_sel(ra);
		c_sprite(spr_ralsei_surprised_left);
		c_sel(su);
		c_sprite(spr_susie_up_look_left);
		c_wait_box(4);
		c_sel(ra);
		c_sprite(spr_ralsei_annoyed_little_left);
		c_sel(su);
		c_sprite(spr_susie_up_look_left_full);
		c_wait_box(5);
		c_sel(ra);
		c_sprite(spr_ralsei_walk_left_smile);
		c_sel(su);
		c_sprite(spr_susie_slightsurprise_left_dw);
		c_wait_box(6);
		c_sel(ra);
		c_sprite(spr_ralsei_pose);
		c_wait_talk();
		c_wait(30);
		c_sel(ra);
		c_sprite(spr_ralsei_pose_look_left);
		c_speaker("susie");
		c_msgsetloc(0, "\\E2* Hey^1, go back a sec^1. Since when do YOU call people stupid?/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_421_0");
		c_talk();
		c_sel(su);
		c_sprite(spr_susie_playful_punch_dw);
		c_addxy(-8, 0);
		c_imageindex(0);
		c_imagespeed(0);
		c_wait(10);
		c_imageindex(1);
		c_sel(ra);
		c_shakeobj();
		c_soundplay(snd_bump);
		c_wait_talk();
		c_sel(ra);
		c_sprite(spr_ralsei_walk_right_smile);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* S-Sorry^1! I mean^1, he's actually probably pretty smart./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_443_0");
		c_facenext("susie", "A");
		c_msgnextloc("\\EA* Yeah^1, I mean he did go to college./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_445_0");
		c_facenext("ralsei", "X");
		c_msgnextloc("\\EX* (He did not go to college.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_447_0");
		c_talk();
		c_wait_box(2);
		c_sel(su);
		c_sprite(spr_susie_walk_back_arm_left);
		c_halt();
		c_wait_box(4);
		c_sel(ra);
		c_sprite(spr_ralsei_annoyed_little_right);
		c_halt();
		c_wait_talk();
	}

	var suposend = scr_charmarker("susie", "cut1_end");
	var raposend = scr_charmarker("ralsei", "cut1_end");
	c_sel(su);
	c_autowalk(1);
	c_walkdirect(suposend.x, suposend.y, 15);
	c_delayfacing(16, "l");
	c_sel(ra);
	c_walkdirect(raposend.x, raposend.y, 15);
	c_delayfacing(16, "l");
	c_panobj(kr_actor, 15);
	c_wait(16);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		global.facing = 0;
	});
	c_wait(1);
	c_actortokris();
	c_pannable(0);
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscene == 2 && !instance_exists(obj_cutscene_master)) {
	cupboard.myinteract = 0;
	global.plot = plot1;
	scr_caterpillar_interpolate("all");
	global.facing = 0;
	global.interact = 0;
	cutscene = 3;
}

if (cutscene == 3 && global.interact == 0) {
	if (scr_trigcheck("cut2")) {
		global.interact = 1;
		cutscene = 4;
	}
}

if (cutscene == 4) {
	global.interact = 1;
	cutscene = 5;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	snd_volume(global.currentsong[1], 0, 60);
	var flpos1 = findspriteinfo(spr_flowery_walk_right_jacket, undefined, #FF3232);
	fl = actor_count + 1;
	flowery_actor = instance_create(flpos1.x, flpos1.y, obj_actor);
	scr_actor_setup(fl, flowery_actor, "flowery_jacket");
	flowery_actor.sprite_index = flpos1.sprite_index;
	flowery_actor.depth = layer_get_depth("BACKGROUND_ASSETS") + 20;
	flowery_actor.auto_depth = false;
	var bpos = findspriteinfo(spr_pxwhite, undefined, #FF879A);
	blackout = scr_marker_ext(bpos.x, bpos.y, spr_pxwhite, bpos.image_xscale, bpos.image_yscale, undefined, undefined, c_black, flowery_actor.depth - 1);
	c_wait(1);
	c_pannable(1);
	var krpos1 = findspriteinfo(spr_krisr_dark, undefined, #FF38FF);
	var supos1 = findspriteinfo(spr_susie_walk_right_dw, undefined, #FF38FF);
	var rapos1 = findspriteinfo(spr_ralsei_walk_right, undefined, #FF38FF);
	var krdist1 = scr_returnwait_instance(kr_actor, krpos1, 4);
	var sudist1 = scr_returnwait_instance(su_actor, supos1, 4);
	var radist1 = scr_returnwait_instance(ra_actor, rapos1, 4);
	c_sel(kr);
	c_walkdirect(krpos1.x, krpos1.y, krdist1);
	c_delayfacing(krdist1 + 1, "r");
	c_sel(su);
	c_walkdirect(supos1.x, supos1.y, sudist1);
	c_delayfacing(sudist1 + 1, "r");
	c_sel(ra);
	c_walkdirect(rapos1.x, rapos1.y, radist1);
	c_delayfacing(radist1 + 1, "r");
	var campos = scr_genmarker("cut2cam1");
	c_pan_fancy(campos.x, campos.y, 15);
	c_wait(75);
	var flpos2 = findspriteinfo(spr_flowery_walk_down_jacket, undefined, undefined, undefined, undefined, undefined, 89);
	var flpos2a = findspriteinfo(spr_flowery_walk_right_jacket, undefined, #FF31DC);
	var flpos3 = findspriteinfo(spr_flowery_walk_left_jacket, undefined, undefined, undefined, undefined, undefined, 64);
	var flwait2 = scr_returnwait_instance(flpos1, flpos2a, 1);
	var flwait2a = scr_returnwait_instance(flpos2a, flpos2, 4);
	var flwait3 = scr_returnwait_instance(flpos2, flpos3, 4);
	c_sel(ra);
	c_delaycmd(8, "sprite", spr_ralsei_walk_annoyed_right);
	c_sel(su);
	c_delaycmd(8, "sprite", spr_susie_walk_right_dw_unhappy);
	c_sel(fl);
	c_walkdirect(flpos2a.x, flpos2a.y, flwait2);
	c_wait(flwait2);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VU* Kris^1. Sussie./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_577_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* Y-you...!/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_579_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_shakeobj();
	c_sprite(spr_susie_pointright);
	c_wait_talk();
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_sel(fl);
	c_walkdirect(flpos2.x, flpos2.y, flwait2a);
	c_wait(flwait2a);
	c_autodepth(1);
	c_walkdirect(flpos3.x, flpos3.y, flwait3);
	c_wait(flwait3);
	c_customfunc(function() {
		snd_stop_all();
		scr_musicer("flowery.ogg", 0.8);
	});
	c_facing("l");
	c_var_instance(blackout, "x", room_width * 2);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\V0* How's it growing?/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_607_0");
	c_talk();
	c_wait_box_end(0);
	c_wait(8);
	var rapos2 = findspriteinfo(spr_ralsei_walk_annoyed_right, undefined, #FFFF73);
	var radist2 = scr_returnwait_instance(rapos1, rapos2, 8);
	c_sel(ra);
	c_autofacing(false);
	c_walkdirect(rapos2.x, rapos2.y, radist2);
	c_wait(radist2);
	c_autofacing(false);
	c_wait_talk();
	c_wait(8);
	c_speaker("ralsei");
	c_sel(ra);
	c_sprite(spr_ralsei_walk_mad_right);
	c_msgsetloc(0, "\\Em* FINE^1, thank you!/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_628_0");
	c_talk_wait();
	c_sel(fl);
	var flloctobendoverat = findspriteinfo(spr_flowery_walk_downleft_jacket, "cut2_assets", #0FFFAB);
	c_walkdirect_speed(flloctobendoverat.x, flloctobendoverat.y, 6);
	c_wait_if(flowery_actor, "x", "<=", flloctobendoverat.x);
	c_wait(6);
	var flbend = findspriteinfo(spr_flowery_ralsei_shoulder, "cut2_assets");
	c_sel(fl);
	c_autowalk(0);
	c_sprite(spr_flowery_benddown_solo);
	c_setxy(flbend.x, flbend.y);
	c_wait(4);
	c_sprite(spr_flowery_ralsei_shoulder);
	c_imageindex(1);
	c_sel(ra);
	c_sndplay(snd_wing);
	c_visible(0);
	c_wait(3);
	c_sel(fl);
	c_imageindex(2);
	c_wait(15);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E3\\VD* Aww^1, Raly^1. Happy to see you^1, too^1, lil' guy./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_655_0");
	c_facenext("susie", "M");
	c_msgnextloc("\\EM* Hey^1, jerk^1! Why'd you put Raly^1, uh^1, Ralsei in a wardrobe!?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_657_0");
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2\\VF* Huh^1? I just wanted him to put a little hat on.../%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_659_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_sprite(spr_susie_exasperated);
	c_shakeobj();
	c_wait_box(4);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_annoyed_right);
	c_visible(1);
	c_sel(fl);
	c_sprite(spr_flowery_walk_downleft_jacket);
	c_imageindex(0);
	c_setxy(flloctobendoverat.x, flloctobendoverat.y);
	c_wait_talk();
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	var fl_backupto = findspriteinfo(spr_flowery_walk_downleft_jacket, "cut2_assets", #00CBAB);
	c_sel(fl);
	c_imagespeed(0.25);
	c_walkdirect(fl_backupto.x, fl_backupto.y, 10);
	c_wait(10);
	c_sel(fl);
	c_imagespeed(0);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\V6* It's good for your health./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_689_0");
	c_talk();
	var flowpose = findspriteinfo(spr_flowery_pose, undefined, c_yellow);
	c_sel(fl);
	c_setxy(flowpose.x, flowpose.y);
	c_sprite(spr_flowery_pose);
	c_debugprint("replace snd_sparkle_glock with shine sound");
	c_sound_play_x(snd_sparkle_glock, 0.7, 1.4);
	c_var_instance(id, "hatcon", 1);
	c_wait_if(id, "hatendtime", "!=", -1);
	var hatendloc = findspriteinfo(spr_ralsei_hat, undefined, c_yellow);
	c_wait_if(id, "hatlookup", "=", 1);
	c_sel(ra);
	var hatdrop = findspriteinfo(spr_ralsei_hatdrop);
	c_setxy(hatdrop.x, hatdrop.y);
	c_sprite(spr_ralsei_hatdrop);
	c_autowalk(0);
	c_autofacing(0);
	c_imagespeed(0);
	c_imageindex(1);
	var hatloc = findspriteinfo(spr_ralsei_hat, undefined, c_yellow);
	c_wait_if(id, "hatcon", "=", 8);
	c_sel(ra);
	c_autowalk(0);
	c_autofacing(0);
	c_var("hspeed", -2);
	c_var("friction", 0.3);
	var darkralpos = findspriteinfo(spr_ralseid, undefined, #FF6565);
	c_sel(su);
	c_sprite(spr_susie_sheeh);
	c_shakeobj();
	c_sel(ra);
	c_sndplay(snd_noise);
	c_customfunc(function() {
		snd_play(snd_wing);

		with (obj_actor) {
			if (name == "ralsei") {
				image_index = 2;
				scr_lerpvar("image_index", 2, 9, 28);
			}
		}
	});
	c_wait(28);
	c_wait_talk();
	c_msgstay(28);
	c_speaker("ralsei");
	c_customfunc(function() {
		global.fc = 0;
	});
	c_msgsetloc(0, "\\EC* H..^1. hey^1, what are you.../%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_755_0");
	c_talk();
	c_wait_talk();
	c_customfunc(function() {
		global.flag[1311] = 1;

		with (obj_caterpillarchara) {
			if (name == "ralsei") {
				dsprite = spr_ralseid;
				rsprite = spr_ralseir;
				lsprite = spr_ralseil;
				usprite = spr_ralseiu;
				usprite_blush = spr_ralseiu;
				dsprite_blush = spr_ralseid;
				rsprite_blush = spr_ralseir_blush;
				lsprite_blush = spr_ralseil_blush;
			}
		}

		with (obj_actor) {
			if (name == "ralsei") {
				usprite = spr_ralseiu;
				rsprite = spr_ralseir;
				dsprite = spr_ralseid;
				lsprite = spr_ralseil;
			}
		}
	});
	c_msgstay(4);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E3* D..^1. doing?/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_790_0");
	c_talk();
	c_sndplay(snd_item);
	c_sel(ra);
	darkralpos = findspriteinfo(spr_ralseid, undefined, #FF6565);
	c_setxy(darkralpos.x, darkralpos.y);
	c_sprite(spr_ralseid);
	c_wait_talk();
	c_autofacing(1);
	c_autowalk(1);
	c_facing("d");
	c_wait_talk();
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_wait(15);
	c_sel(fl);
	c_sprite(spr_flowery_walk_downleft_jacket);
	c_msgstay(0);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E3\\VZ* Asgore'll have a heart attack if he sees any of you like that./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_818_0");
	c_talk_wait();
	c_sndplay(snd_wing);
	var flwalkaway1 = findspriteinfo(spr_flowery_walk_right_jacket_hand_up, undefined, #FF7F7F);
	c_sel(fl);
	c_setxy(flwalkaway1.x, flwalkaway1.y);
	c_autowalk(0);
	c_var("image_speed", 0);
	c_sprite(spr_flowery_walk_right_jacket_hand_up);
	c_wait(8);
	c_msgstay(4);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E2\\VB* ..^1. besides^1, Kris^1, doesn't he look much better this way?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_834_0");
	c_msgnextloc("\\E0\\V0* Hahahahaflowershahahaha./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_835_0");
	c_talk();
	c_wait_box(1);
	c_sel(fl);
	c_var("image_speed", 0.25);
	c_walk("r", 6, 120);
	c_mus2("volume", 0, 60);
	c_wait_talk();
	var campos2 = scr_genmarker("cut2cam2");
	var camwait = scr_returnwait_instance(campos, campos2, 4);
	c_pan_fancy(campos2.x, campos2.y, camwait);
	c_sel(ra);
	c_facing("l");
	c_wait(15);
	c_sel(ra);
	c_sprite(spr_ralsei_lowerhead_left_hat);
	c_msgstay(4);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E4* G..^1. guess I'll just look like this for now.../", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_860_0");
	c_msgnextloc("\\E0* ..^1. well^1, let's just try to get to the Fountain./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_861_0");
	c_talk();
	c_wait_box(1);
	c_sel(ra);
	c_facing("r");
	c_wait_talk();
	var suposstepforward = findspriteinfo(spr_susie_walk_right_dw, undefined, #FF3759);
	var suwaittimeforward = scr_returnwait_instance(supos1, suposstepforward, 4);
	c_sel(su);
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* Right..^1. if we don't get it soon then.../", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_874_0");
	c_facenext("ralsei", "4");
	c_msgnextloc("\\E4* The Knight might appear and take Asgore./", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_876_0");
	c_facenext("susie", "0");
	c_msgnextloc("\\E0* ..^1. let's go./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_878_0");
	c_talk();
	c_wait_box(0);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_look_down);
	c_wait_box(2);
	c_sel(ra);
	c_facing("l");
	c_wait_box(4);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_wait_talk();
	var rawaitreturn = scr_returnwait_instance(darkralpos, rapos1, 4);
	c_sel(su);
	c_delayfacing(rawaitreturn + 1, "r");
	c_sel(ra);
	c_walkdirect(rapos1.x, rapos1.y, rawaitreturn);
	c_delayfacing(rawaitreturn, "r");
	var finalwait = max(suwaittimeforward, rawaitreturn) + 1;
	c_panobj(kr_actor, finalwait - 1);
	c_wait(finalwait);
	c_wait(1);
	c_sel(ra);
	c_facing("r");
	c_sndplay(snd_swing);
	var facing = ["d", "l", "u", "r"];

	for (var i = 0; i < 5; i++) {
		var face = facing[scr_wrap(i, 0, 3)];
		c_sel(kr);
		c_facing(face);
		c_sel(ra);
		c_facing(face);
		c_sel(su);
		c_facing(face);
		c_wait(3);
	}

	c_sel(kr);
	c_sprite(spr_kris_pose);
	c_sndplay(snd_bell);
	c_sel(su);
	c_sprite(spr_susie_pose);
	c_sel(ra);
	c_sprite(spr_ralsei_dark_pose);
	c_wait(30);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		global.facing = 0;
		snd_stop_all();
		scr_musicer("birds_ch5.ogg", 1);
	});
	c_wait(1);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscene == 5 && !instance_exists(obj_cutscene_master)) {
	global.interact = 0;
	scr_caterpillar_interpolate("all");
	global.plot = plot2;
	cutscene = 6;
}

if (cutscene == 6) {
	if (scr_trigcheck("turnoffvoiceclips")) {
		cutscene = 7;
		global.interact = 1;
		scr_speaker("ralsei");
		msgsetloc(0, "\\E1* (Umm^1, Kris...^1? Just a reminder^1, but...)/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_962_0");
		msgnextloc("\\E8* (You can TURN OFF VOICE CLIPS in the CONFIG MENU!)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_963_0");
		d_make(undefined, undefined, undefined, 1);
	}
}

if (cutscene == 7 && !d_ex()) {
	global.interact = 0;
	cutscene = 8;
}

if (hatcon == 1) {
	hatendpoint = findspriteinfo(spr_ralsei_hat, undefined, c_yellow);
	hat = scr_marker_ext(hatendpoint.x, cameray() - 40, spr_ralsei_hat, 2, 2, undefined, undefined, undefined, 500);
	hat.xloc = 240;
	hat.x = hatendpoint.x + hat.xloc;
	hatcon = 2;
	hattimer = 0;
	hat.gravity = 0.05;
	hatendtime = scr_returnwait_gravity(hat, hat.y, hatendpoint.y, hat.gravity, 0) - 1;
	hatdist = hatendtime;

	with (hat)
		scr_lerpvar("xloc", xloc, 0, other.hatendtime, 2, "out");
}

if (hatcon == 2) {
	hattimer++;
	hatdist--;
	hat.x = (hatendpoint.x + hat.xloc) - (sin(hattimer / 8) * min(hatdist * 6, 40));

	if (hatlookup == 0) {
		if (hat.y > (hatendpoint.y - 120)) {
			hatlookup = 1;
			show_debug_message_concat(hattimer);
		}
	}

	if (hattimer >= hatendtime) {
		hatcon = 8;
		safe_delete(hat);
	}
}

var startline = stringsetloc("* (It's a wardrobe of unnecessary things...)/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1014_0");
var dooropensnd = 313;
var doorclosesnd = 312;

with (cbo1) {
	if (myinteract == 3) {
		global.interact = 1;
		snd_play(dooropensnd);
		scr_speaker("no_name");
		msgset(0, startline);
		msgnextloc("* (It seems to contain a golden suit of armor.)/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1025_0");
		msgnextloc("* (..^1. it's too big to wear.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1026_0");
		d_make();
		myinteract = 999;
		talked++;
		marker.image_index = 3;
	}

	if (myinteract == 999 && !d_ex()) {
		snd_play(doorclosesnd);
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (cbo2) {
	if (myinteract == 3) {
		global.interact = 1;
		snd_play(dooropensnd);
		scr_speaker("no_name");
		msgset(0, startline);
		msgnextloc("* (It seems to contain 500 POINTs!)/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1050_0");
		msgnextloc("* (..^1. you don't need POINTs.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1051_0");
		d_make();
		myinteract = 999;
		talked++;
		marker.image_index = 3;
	}

	if (myinteract == 999 && !d_ex()) {
		snd_play(doorclosesnd);
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (cbo3) {
	if (myinteract == 3) {
		global.interact = 1;
		snd_play(dooropensnd);
		scr_speaker("no_name");
		msgset(0, startline);
		msgnextloc("* (..^1. it seems to contain half of a photograph.)/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1075_0");
		msgnextloc("* (..^1. you don't need to look at this.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1076_0");
		d_make();
		myinteract = 999;
		talked++;
		marker.image_index = 3;
	}

	if (myinteract == 999 && !d_ex()) {
		snd_play(doorclosesnd);
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (cupboard) {
	if (other.cutscene > 1) {
		if (myinteract == 3) {
			dohat = false;
			myinteract = 999;

			if (marker.image_index == 0) {
				snd_play(dooropensnd);
				marker.image_index = 3;
			}

			global.interact = 1;
			var stayer = 0;

			if (global.flag[1311] == 0) {
				if (!talked) {
					scr_speaker("susie");
					msgsetloc(0, "\\E7* ..^1. dude^1, there's hats in here^1! You want one?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1112_0");
					scr_anyface_next("ralsei", "l");
					msgnextloc("\\El* Umm^1, no thanks^1! I'm just fine without one!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1114_0");
					scr_anyface_next("susie", "2");
					msgnextloc("\\E2* Okay./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1116_0");
					dohat = true;
					talked++;
				} else {
					scr_speaker("ralsei");
					msgsetloc(0, "\\EQ* Did..^1. you ask Kris if they want to wear one?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1123_0");
					scr_anyface_next("susie", "2");
					msgnextloc("\\E2* Nah^1, they have to./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1125_0");
				}
			} else if (!talked) {
				scr_speaker("susie");
				msgsetloc(0, "\\E7* Hey^1, there's hats in here!/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1133_0");
				msgnextloc("\\E9* ..^1. Ralsei^1, we're a team^1, right^1? You don't gotta do it alone./%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1134_0");
				talked++;
				myinteract = 40;
				stayer = 4;
			} else {
				scr_speaker("susie");
				msgsetloc(0, "\\EK* Hey^1, how did Flowery know about your hat anyway?/", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1142_0");
				scr_anyface_next("ralsei", "E");
				msgnextloc("\\EE* Ugh^1, I don't know^1, probably from my icon or something.../%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1144_0");
			}

			d_make(undefined, undefined, stayer);
		}

		if (myinteract == 40 && !d_ex()) {
			other.wearing_hat = true;
			var f1 = stringsetloc("Aww, Susie!", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1157_0");
			var f2 = stringsetloc("W-Wait...", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1158_0");
			scr_smallface(0, "ralsei", 7, 200, 68, f1);
			scr_smallface(1, "ralsei", 9, 420, 65, f2);
			scr_speaker("susie");
			msgsetloc(0, "\\E8* We'll all look stupid..^1. together.\\f0\\f1/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1161_0");
			d_make();
			myinteract = 999;
		}

		if (myinteract == 999 && !d_ex()) {
			if (dohat)
				other.wearing_hat = true;

			dohat = false;
			snd_play(doorclosesnd);
			myinteract = 0;
			marker.image_index = 0;
			global.interact = 0;
		}
	}
}

with (flowerybush) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a conveniently-shaped plant^1. Maybe..^1. the most convenient.)/%", "obj_dw_garden_ralseicupboard_slash_Step_0_gml_1187_0");
		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}
