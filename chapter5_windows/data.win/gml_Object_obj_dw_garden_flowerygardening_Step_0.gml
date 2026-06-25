if (!init) {
	init = 1;

	if (scr_get_bitmask_value(global.flag[1369], 0, 1) == 1) {
		cutscenecon = -1;
		event_user(0);

		with (obj_waterable_asset) {
			waterable = true;
			con = 1;
		}
	}

	with (obj_item_knock_off_bar)
		on_knock_away = other.return_can_to_its_place;
}

if (cutscenecon == 0) {
	if (scr_get_bitmask_value(global.flag[1369], 0, 1) == 1) {
		cutscenecon = 1;
		snd_play(snd_won);
	}
}

if (cutscenecon == 1) {
	cutscenecon = 2;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
}

if (cutscenecon == 3) {
	cutscenecon = 4;
	cutscene_master = scr_cutscene_make();
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	var cam2 = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_lime);
	var startcamx = camerax();
	var startcamy = cameray();
	var walkspeed = 6;
	var camspeed = walkspeed;
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, camspeed);
	var camtime2 = scr_returnwait(cam.x, cam.y, cam2.x, cam2.y, camspeed);
	var krmarker = scr_heromarker("kr", "floweryface");
	var ramarker = scr_heromarker("ra", "floweryface");
	var sumarker = scr_heromarker("su", "floweryface");
	scr_maincharacters_actors();
	var _walktimeKr = ceil(point_distance(kr_actor.x, kr_actor.y, krmarker[0], krmarker[1]) / walkspeed);
	var _walktimeRa = ceil(point_distance(ra_actor.x, ra_actor.y, ramarker[0], ramarker[1]) / walkspeed);
	var _walktimeSu = ceil(point_distance(su_actor.x, su_actor.y, sumarker[0], sumarker[1]) / walkspeed);
	var waittime = max(_walktimeKr, _walktimeRa, _walktimeSu, camtime);
	var lay = "ASSETS_FloweryFaceFinish";
	var krisd = findspriteinfo(spr_krisd_dark, lay);
	var krisr = findspriteinfo(spr_krisr_dark, lay);
	var krisl = findspriteinfo(spr_krisl_dark, lay);
	var krisu = findspriteinfo(spr_krisu_dark, lay);
	var sud = findspriteinfo(spr_susied_dark, lay);
	var sur = findspriteinfo(spr_susier_dark, lay);
	var sul = findspriteinfo(spr_susiel_dark, lay);
	var suu = findspriteinfo(spr_susieu_dark, lay);
	var rad = findspriteinfo(spr_ralseid, lay);
	var rar = findspriteinfo(spr_ralseir, lay);
	var ral = findspriteinfo(spr_ralseil, lay);
	var rau = findspriteinfo(spr_ralseiu, lay);
	var camx = camerax();
	var camy = cameray();
	var camstart = {
		x: camx,
		y: camy
	};
	var krstart = {
		x: kr_actor.x,
		y: kr_actor.y
	};
	var rastart = {
		x: ra_actor.x,
		y: ra_actor.y
	};
	var sustart = {
		x: su_actor.x,
		y: su_actor.y
	};
	var targ = [krisd, krisl, krisu, krisr];
	var dest = 0;

	for (var i = 0; i < array_length(targ); i++) {
		var thisDist = point_distance(krstart.x, krstart.y, targ[i].x, targ[i].y);

		if (thisDist < point_distance(krstart.x, krstart.y, targ[dest].x, targ[dest].y))
			dest = i;
	}

	var krpos1 = krisd;
	var supos1 = sud;
	var rapos1 = sud;

	switch (dest) {
		case 1:
			krpos1 = krisl;
			supos1 = sul;
			rapos1 = ral;
			break;

		case 2:
			krpos1 = krisu;
			supos1 = suu;
			rapos1 = rau;
			break;

		case 3:
			krpos1 = krisr;
			supos1 = sur;
			rapos1 = rar;
			break;
	}

	var walkwait = scr_returnwait_instance(krstart, krpos1, 6);
	var facing = ["d", "l", "u", "r"];
	c_wait(15);
	c_pannable(1);
	c_sel(kr);
	c_walkto(krpos1, walkwait, facing[dest]);
	c_sel(ra);
	c_walkto(rapos1, walkwait, facing[dest]);
	c_sel(su);
	c_walkto(supos1, walkwait, facing[dest]);
	c_pan_fancy(cam.x, cam.y, walkwait);
	c_wait(walkwait + 1);
	c_wait(15);

	if (flvoice()) {
		for (var i = 0; i < 4; i++) {
			c_customfunc(function(arg0) {
				snd_play_flowery(106, 0.7 - (0.15 * arg0), 1);
			}, i);
			c_wait(12);
		}
	}

	c_wait(15);
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	camtime2 = 30;
	c_pan_fancy(cam2.x, cam2.y, camtime2, {
		doround: true,
		easetype: "easeinoutcubic"
	});
	c_wait(camtime2 - 10);
	c_snd_play(snd_pacify);
	c_customfunc(function() {
		with (obj_waterable_asset) {
			waterable = true;
			con = 1;
		}
	});
	c_wait(30);
	c_customfunc(function() {
		with (npc_shine) {
			setxy(xstart, y);

			with (marker)
				scr_lerpvar("image_alpha", 0, 1, 30);
		}

		global.flag[1301] = 1;
	});
	c_wait(30);
	c_panobj_fancy(kr_actor, 20, {
		doround: true,
		easetype: "easeinoutcubic"
	});
	c_wait(30);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscenecon == 4 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	cutscenecon = -1;
}

with (npc_shine) {
	with (marker)
		image_index += 0.125;

	if (myinteract == 3) {
		if (other.cutscene == 0) {
			marker.visible = false;
			other.cutscene = 1;

			if (ralseiHatState() == false)
				other.cutscene = 20;

			myinteract = 0;
		} else {
			myinteract = 99;

			if (ralseiHatState()) {
				scr_caterpillar_facing_single("susie", "u");
				scr_speaker("susie");
				msgsetloc(0, "\\ED* ..^1. violets^1, huh./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_246_0");
				msgnextloc("\\EN* They are..^1. kinda pretty^1. I guess./%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_247_0");
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* (Flowers that you already looked at.)/%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_252_0");
			}

			d_make();
			global.interact = 1;
		}
	}

	if (myinteract == 99 && !d_ex()) {
		global.interact = 0;
		myinteract = 0;
	}
}

if (cutscene == 1) {
	cutscene = 2;
	global.interact = 1;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var pos = findspriteinfo(spr_flowery_walk_downright, "CUT_SusieAdvice");
	scr_floweryactor("flowery_left", pos);
	var xleft = findspriteinfo(spr_pxwhite, "ASSETS_HIDEFLOWERY");
	fl_actor.x = xleft.x;
	fl_actor.auto_depth = false;
	fl_actor.depth = layer_get_depth("ASSETS_HIDEFLOWERY") + 1;
	c_pannable(1);
	var camx = camerax();
	var camy = cameray();
	var lay = "CUT_SusieAdvice";
	var camstart = {
		x: camx,
		y: camy
	};
	var campos = findspriteinfo(spr_debug_cameraregionpreview, lay);
	var krstart = {
		x: kr_actor.x,
		y: kr_actor.y
	};
	var rastart = {
		x: ra_actor.x,
		y: ra_actor.y
	};
	var sustart = {
		x: su_actor.x,
		y: su_actor.y
	};
	var walkspeed = 4;
	var kr1 = findspriteinfo(spr_krisr_dark, lay);
	var ra1 = findspriteinfo(spr_ralseir_annoyed, lay);
	var su1 = findspriteinfo(spr_susieu_dark, lay);
	var ra2 = findspriteinfo(spr_ralseir_blush, lay);
	var su2 = findspriteinfo(spr_susiert_dark, lay);
	var krwait1 = scr_returnwait_instance(krstart, kr1, walkspeed);
	var rawait1 = scr_returnwait_instance(rastart, ra1, walkspeed);
	var suwait1 = scr_returnwait_instance(sustart, su1, walkspeed);
	var rawait2 = scr_returnwait_instance(ra1, ra2, walkspeed);
	var suwait2 = scr_returnwait_instance(su1, su2, walkspeed);
	var kr0 = kr_actor;
	var su0 = su_actor;
	var ra0 = ra_actor;
	c_sel(kr);
	krwait1 = c_walkto_straight(kr0, kr1, 4, 0, "u");
	c_sel(ra);
	rawait1 = c_walkto_straight(ra0, ra1, 5, 0, "u");
	c_sel(su);
	suwait1 = c_walkto_straight(su0, su1, 4, 0, "u");
	var maxwait = max(krwait1, rawait1, suwait1);
	c_pan_fancy(campos.x, campos.y, maxwait);
	c_wait(maxwait);
	c_wait(4);
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_speaker("susie");
	c_msgsetloc(0, "\\EN* Hey..^1. you guys think Noelle would like flowers..^1. like these?/%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_332_0");
	c_talk();
	c_wait_talk();
	var flwalkto1 = findspriteinfo(spr_flowery_walk_downright, lay);
	var flwalkto2 = findspriteinfo(spr_flowery_walk_downleft, lay);
	var flwait1 = scr_returnwait(fl_actor.x, fl_actor.y, flwalkto1.x, flwalkto1.y, walkspeed);
	var flwait2 = scr_returnwait(flwalkto1.x, flwalkto1.y, flwalkto1.x, flwalkto2.y, walkspeed);
	var flwait3 = scr_returnwait(flwalkto1.x, flwalkto2.y, flwalkto2.x, flwalkto2.y, walkspeed);
	var halfwaittime = flwait1;
	c_sel(kr);
	c_delayfacing(halfwaittime, "r");
	c_sel(ra);
	c_delaycmd(halfwaittime, "sprite", spr_ralseir_annoyed);
	c_sel(su);
	c_delayfacing(halfwaittime, "r");
	c_sel(fl);
	c_walkto(flwalkto1, flwait1);
	c_wait(flwait1 + 1);
	c_autodepth(1);
	c_walkdirect(flwalkto1.x, flwalkto2.y, flwait2);
	c_wait(flwait2 + 1);
	c_walkto(flwalkto2, flwait3);
	c_wait(flwait3 + 1);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0* You should try these..^1. violets./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_360_0");
	c_facenext("susie", "K");
	c_msgnextloc("\\EK* Huh^1? The hell do you know?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_362_0");
	c_facenext("flowery", "2");
	c_msgnextloc("\\E2* This girl..^1. she likes you already^1, doesn't she?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_364_0");
	c_msgnextloc("\\E3\\VU* Then something pretty like yourself..^1. seems perfect./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_365_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* ..^1. shut it^1, dumbass!/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_367_0");
	c_msgnextloc("\\ED* ..^1. you..^1. really think she'd like 'em^1, though?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_368_0");
	c_facenext("flowery", "0");
	c_msgnextloc("\\E0\\Vl* My guarantee./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_370_0");
	c_msgnextloc("\\E2\\Vf* Go get em^1, princess./%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_371_0");
	c_talk();
	c_wait_box_end(0);
	c_sel(fl);
	c_sprite(spr_flowery_gestureup);
	c_sndplay_x(snd_wing, 0.8, 1.4);
	c_wait_box(1);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_wait_box(4);
	c_sel(fl);
	c_sprite(spr_flowery_shrug_downleft);
	c_wait_box(5);
	c_sel(fl);
	c_sprite(spr_flowery_shrug_downright);
	c_wait_box(7);
	c_sel(fl);
	c_facing("l");
	c_sel(su);
	c_sprite(spr_susie_exasperated);
	c_shakeobj();
	c_sndplay(snd_wing);
	c_wait_box(8);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_look_down);
	c_wait_box(10);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_wait_box(11);
	c_sel(su);
	c_facing("r");
	c_sel(fl);
	c_autowalk(false);
	c_customfunc(function() {
		with (obj_actor) {
			if (name == "flowery") {
				sprite_index = spr_flowery_pose_point_cooler_right;
				scr_afterimager(30, 2, true);
				hspeed = 8;
			}
		}
	});
	c_wait_talk();
	c_wait(15);
	c_sel(su);
	c_facing("u");
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* .../%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_429_0");
	c_talk_wait();
	c_panobj_fancy(1559, max(suwait2, rawait2) + 1);
	c_sel(su);
	c_walkto(su2, suwait2, "r");
	c_wait(round(suwait2 / 2));
	c_sel(ra);
	c_walkto(ra2, rawait2, "r");
	c_wait(max(suwait2, rawait2) + 1);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		global.facing = 0;
	});
	c_wait(1);
	c_actortokris();
	c_pannable(0);
	c_customfunc(function() {
		maketreasure = 1;
	});
	c_wait(15);
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (cutscene == 2 && !instance_exists(obj_cutscene_master)) {
	global.facing = 0;
	makepurpflowernpc();
	global.interact = 0;
	cutscene = -1;
	global.flag[1301] = 2;
}

if (cutscene == 20) {
	cutscene = 21;
	global.interact = 1;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var pos = findspriteinfo(spr_flowery_walk_downright, "CUT_SusieAdvice");
	scr_floweryactor("flowery_left", pos);
	var xleft = findspriteinfo(spr_pxwhite, "ASSETS_HIDEFLOWERY");
	fl_actor.x = xleft.x;
	fl_actor.auto_depth = false;
	fl_actor.depth = layer_get_depth("ASSETS_HIDEFLOWERY") + 1;
	c_pannable(1);
	var camx = camerax();
	var camy = cameray();
	var lay = "CUT_SusieAdvice";
	var camstart = {
		x: camx,
		y: camy
	};
	var campos = findspriteinfo(spr_debug_cameraregionpreview, lay);
	var krstart = {
		x: kr_actor.x,
		y: kr_actor.y
	};
	var rastart = {
		x: ra_actor.x,
		y: ra_actor.y
	};
	var sustart = {
		x: su_actor.x,
		y: su_actor.y
	};
	var walkspeed = 4;
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;
	var kr2 = findspriteinfo(spr_krisl_dark, "cut_susiealt", undefined, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_right, "cut_susiealt", undefined, undefined);
	var su2 = findspriteinfo(spr_susieu_dark, "cut_susiealt", undefined, undefined);
	kr1startstore = kr2;
	ra2save = ra2;
	su2save = su2;
	c_sel(kr);
	var krwait1 = c_walkto_straight(kr1, kr2, 4, 0, "u");
	c_sel(su);
	var suwait1 = c_walkto_straight(su1, su2, 4, 0, "u");
	c_sel(ra);
	var rawait1 = c_walkto_straight(ra1, ra2, 4, 0, "u");
	var dawait = max(krwait1, suwait1, rawait1) + 1;
	c_pannable(1);
	var cam1 = findspriteinfo(spr_debug_cameraregionpreview, "CUT_SusieAdvice", c_lime, undefined);
	c_pan_fancy(cam1.x, cam1.y, dawait);
	c_wait(dawait);
	c_wait(15);
	c_speaker("susie");
	c_msgsetloc(0, "\\EN* Hey^1, you guys think Noelle would like..^1. these?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_529_0");
	c_facenext("ralsei", "2");
	c_msgnextloc("\\E2* Of course^1! They're really pretty^1! Just^1, um.../", "obj_dw_garden_flowerygardening_slash_Step_0_gml_531_0");
	c_msgsprite(ra, 6755);
	c_msgsprite(su, 579);
	c_msgsprite(kr, 368);
	c_msgnextloc("\\Ee* Maybe flowers..^1. from the Light World^1, would be better...?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_536_0");
	c_msgsprite(ra, 526);
	c_facenext("susie", "K");
	c_msgnextloc("\\EK* Oh^1, uh..^1. yeah^1, I guess those are cool^1, too./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_539_0");
	c_msgsprite(ra, 526);
	c_facenext("ralsei", "5");
	c_msgnextloc("\\E5* .../", "obj_dw_garden_flowerygardening_slash_Step_0_gml_543_0");
	c_msgsprite(ra, 528);
	c_msgnextloc("\\E1* I'm..^1. happy you feel this way about someone^1, Susie./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_545_0");
	c_msgsprite(ra, 526);
	c_msgsprite(su, 844);
	c_msgnextloc("\\E2* Love..^1. is a wonderful thing./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_549_0");
	c_msgsprite(ra, 6755);
	c_msgsprite(su, 7584);
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* Hey^1, since when were YOU the expert^1, dumbass?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_554_0");
	c_msgsprite(ra, 452);
	c_msgsprite(su, 7604);
	c_msgnextloc("\\E7* Unless you were dating around that empty Castle Town?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_558_0");
	c_msgsprite(ra, 528);
	c_msgsprite(su, 6285, 1);
	var opt1 = stringsetloc("Yeah he was", "obj_dw_garden_flowerygardening_slash_Step_0_gml_561_0");
	var opt2 = stringsetloc("Nah he wasn't", "obj_dw_garden_flowerygardening_slash_Step_0_gml_562_0");
	global.choice = -1;
	scr_readychoicer(opt1, opt2, undefined, undefined, true, false);
	c_talk();
	c_wait_talk();
}

if (cutscene == 21 && global.choice != -1) {
	k_d(4);
	cutscene = 2;

	if (global.choice == 0) {
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* Ummm^1, I don't think you can^1, decide that.../%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_576_0");
		c_msgsprite(ra, 534);
		c_talk_wait();
	}

	if (global.choice == 1) {
		c_speaker("susie");
		c_msgsetloc(0, "\\E2* Dude^1, don't act like Ralsei has no game./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_583_0");
		c_msgsprite(ra, 495);
		c_facenext("ralsei", "H");
		c_msgnextloc("\\EH* C'mon^1, gang^1! Fragrant flowers are awaiting our sniff!/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_587_0");
		c_msgfunc(function() {
			with (ra_actor) {
				sprite_index = spr_ralsei_yeet;
				x -= 16;
			}
		});
		c_facenext("susie", "M");
		c_msgnextloc("\\EM* (Okay^1, look^1. Just don't say it out loud.)/%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_598_0");
		c_msgsprite(su, 3, 1, 0);
		c_sel(su);
		c_msgcmd("flip", "x");
		var off = {
			x: 0,
			y: 0
		};
		c_msgcmd("addxy", off.x, off.y);
		c_talk_wait();
		c_sel(su);
		c_flip("x");
		c_addxy(-off.x, -off.y);
		c_sprite_set(su, 579);
	}

	var kr1 = kr1startstore;
	var su3 = {
		x: kr1.x - 54,
		y: kr1.y - 16
	};
	var ra3 = {
		x: kr1.x - 98,
		y: kr1.y - 12
	};
	var ra2 = ra2save;
	var su2 = su2save;
	var rawait = scr_returnwait_instance(ra2, ra3, 2);
	var suwait = scr_returnwait_instance(su2, su3, 2);
	var dawait = max(rawait, suwait);
	c_panobj_fancy(kr_actor, dawait);
	c_sel(su);
	c_walkto(su3, suwait, "r");
	c_sel(ra);
	c_walkto(ra3, rawait, "r");
	c_customfunc(function() {
		with (obj_dw_garden_flowerygardening) {
			maketreasure1(true);
			maketreasure2();
		}
	});
	c_wait(dawait);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (maketreasure == 1 && madetreasure == 0) {
	maketreasure1();
	maketreasure2();
	treasure.visible = false;
	tossTreasure();
	madetreasure = 1;
}

with (treasure2) {
	marker.image_index = global.flag[1832];

	if (myinteract == 3) {
		global.interact = 1;

		if (global.flag[1832] == 0) {
			global.flag[1411] += 50;
			global.flag[1832] = 1;
			snd_play(snd_locker);
			marker.image_index = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (You got \\cY50 Flowery Dollars\\cW.)/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_667_0");
			scr_anyface_next("ralsei", "l");
			msgnextloc("\\El * We don't need those.", "obj_dw_garden_flowerygardening_slash_Step_0_gml_669_0");
			var paustr = "\\T+^1^1\\f0\\V0/%";

			if (!flvoice())
				paustr = string_replace(paustr, "\\V0", "");

			msgset(global.msgno, global.msg[global.msgno] + paustr);
			var sf = {
				x: 357,
				y: 52
			};

			if (global.lang == "ja") {
				sf = {
					x: 357,
					y: 52
				};
			}

			var smallfacetext = stringsetloc("flowery dollars", "obj_dw_garden_flowerygardening_slash_Step_0_gml_677_0");
			scr_smallface(0, "flowery", 0, sf.x, sf.y, smallfacetext);
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* (The empty chest smells floral.)/%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_683_0");
		}

		d_make();
		myinteract = 4;
	}

	if (myinteract == 4 && !d_ex()) {
		global.interact = 0;
		myinteract = 0;
	}
}

with (purpflowernpc) {
	if (!ralseiHatState())
		myinteract = 0;

	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("susie");
		msgsetloc(0, "\\EA* ..^1. you think Flowery's right^1, Ralsei?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_706_0");
		scr_anyface_next("ralsei", "I");
		msgnextloc("\\EI* I..^1. think you just need to be yourself./", "obj_dw_garden_flowerygardening_slash_Step_0_gml_708_0");
		scr_anyface_next("susie", "K");
		msgnextloc("\\EK* So you^1, uh^1, agree with him?/", "obj_dw_garden_flowerygardening_slash_Step_0_gml_710_0");
		scr_anyface_next("ralsei", "J");
		var sf = {
			x: 240,
			y: 50
		};

		if (global.lang == "ja") {
			sf = {
				x: 326,
				y: 50
			};
		}

		var smallfacetext = stringsetloc("So do you agree with him?", "obj_dw_garden_flowerygardening_slash_Step_0_gml_715_0");
		scr_smallface(0, "susie", 12, sf.x, sf.y, smallfacetext);
		msgnextloc("\\EJ* Just be yourself!\\f0/%", "obj_dw_garden_flowerygardening_slash_Step_0_gml_717_0");
		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}
