enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

if (global.monsterhp[myself] < (global.monstermaxhp[myself] * 0.5))
	global.monsterhp[myself] = global.monstermaxhp[myself] * 0.5;

if (global.monster[myself] == 1) {
	if (scr_isphase("enemytalk") && talked == 0) {
		scr_randomtarget();
		talked = 1;
		talktimer = 0;
		rtimer = 0;
	}
}

if (global.myfight == 3) {
	xx = __view_get(e__VW.XView, 0);
	yy = __view_get(e__VW.YView, 0);

	if (acting == 1 && actcon == 0) {
		actcon = 1;
		global.writerimg[0] = spr_orange_check1;
		global.writerimg[1] = spr_orange_check2;
		msgsetloc(0, "* ORANGE - AT \\I0 DF \\I1 A fighter^1. She tries to put on a brave face^1, but is rather sensitive./%", "obj_orange_enemy_slash_Step_0_gml_24_0");
		scr_battletext_default();
	}

	if (acting == 2 && actcon == 0) {
		msgsetloc(0, "* Everyone tried to get along with Orange!/%", "obj_orange_enemy_slash_Step_0_gml_30_0");
		scr_battletext();
		acting = 3.01;
	}

	if (acting == 3.01 && actcon == 0 && !i_ex(obj_writer)) {
		idlesprite = spr_orange_notsmile;
		sparedsprite = spr_orange_notsmile;
		getalongcount++;

		if (global.mercymod[obj_orange_enemy.myself] >= 75 || global.mercymod[obj_green_enemy.myself] >= 80)
			getalongcount = 4;

		if (getalongcount == 1)
			scr_battle_sprite_set("ralsei", spr_ralsei_offer_cheese, 0.16666666666666666, true);

		if (getalongcount == 2)
			scr_battle_sprite_set("ralsei", spr_ralsei_offer_cheese_no_ears, 0.16666666666666666, true);

		if (getalongcount == 3)
			scr_battle_sprite_set("ralsei", spr_ralsei_smile_up_right, 0.16666666666666666, true);

		if (getalongcount == 4)
			scr_battle_sprite_set("ralsei", spr_ralsei_walk_right_sad_subtle, 0, true);

		scr_move_to_point_over_time(camerax() + 340, cameray() + 176, 10);

		if (getalongcount != 4) {
			with (obj_heroralsei)
				scr_move_to_point_over_time(camerax() + 223, cameray() + 131, 10);
		}

		if (getalongcount == 1)
			acting = 3.1;

		if (getalongcount == 2)
			acting = 3.2;

		if (getalongcount == 3)
			acting = 3.3;

		if (getalongcount == 4)
			acting = 3.4;

		if (getalongcount > 4)
			acting = 3.4;
	}

	if (acting == 3.1 && actcon == 0 && !i_ex(obj_move_to_point)) {
		scr_speaker("ralsei");
		scr_anyface_next("ralsei", 2);
		msgsetloc(0, "\\E2* Look^1, Orange^1! If you're hungry^1, it's your favorite!/", "obj_orange_enemy_slash_Step_0_gml_62_0");
		msgnextloc("\\EH* Here comes the airplane^1! Mmm^1, yum yum yum!/%", "obj_orange_enemy_slash_Step_0_gml_63_0");
		scr_battletext();
		acting = 3.11;
	}

	if (acting == 3.11 && actcon == 0 && !i_ex(obj_writer)) {
		msgsetloc(0, "(Are you trying&to make me feel&stupid!?)/%", "obj_orange_enemy_slash_Step_0_gml_69_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x + 36, obj_orange_enemy.y - 30, 13);
		timerc = 0;
		acting = 3.12;
	}

	if (acting == 3.12 && actcon == 0) {
		timerc++;

		if (timerc >= 15 && !i_ex(obj_writer)) {
			with (obj_writer)
				instance_destroy();

			timerc = 0;
			acting = 3.99;
		}
	}

	if (acting == 3.2 && actcon == 0 && !i_ex(obj_move_to_point)) {
		scr_speaker("ralsei");
		var str = stringsetloc("Can you just say it normal, man?", "obj_orange_enemy_slash_Step_0_gml_88_0");
		var sf = {
			x: 320,
			y: "bottom",
			face: "susie"
		};

		if (global.lang == "ja") {
			sf = {
				x: 422,
				y: "bottom",
				face: spr_face_susie_alt_43only
			};
		}

		scr_smallface(0, sf.face, 43, sf.x, sf.y, str);
		msgsetloc(0, "\\EH* Keep it up and you'll be right on our human \"tails\"!\\f0/%", "obj_orange_enemy_slash_Step_0_gml_89_0");
		scr_battletext();
		timerc = 0;
		acting = 3.99;
	}

	if (acting == 3.3 && actcon == 0 && !i_ex(obj_move_to_point)) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\EQ* Still hungry^1, Orange?/%", "obj_orange_enemy_slash_Step_0_gml_98_0");
		scr_battletext();
		acting = 3.31;
	}

	if (acting == 3.31 && actcon == 0) {
		timerc++;

		if (timerc >= 15 && !i_ex(obj_writer)) {
			msgsetloc(0, "Not if it's&cheddar.../%", "obj_orange_enemy_slash_Step_0_gml_107_0");
			global.typer = 50;
			scr_enemyblcon(obj_orange_enemy.x + 16, obj_orange_enemy.y - 30, 13);
			timerc = 0;
			acting = 3.32;
			idlesprite = spr_orange_lookup;
			sparedsprite = spr_orange_lookup;
		}
	}

	if (acting == 3.32 && actcon == 0) {
		timerc++;

		if (timerc >= 15 && !i_ex(obj_writer)) {
			scr_speaker("ralsei");
			msgsetloc(0, "\\EUHaha^1, right^1! Err^1, I noticed cheese might not be your thing^1, so.../%", "obj_orange_enemy_slash_Step_0_gml_123_0");
			scr_battletext();
			timerc = 0;
			acting = 3.33;
			idlesprite = spr_orange_lookup;
			sparedsprite = spr_orange_lookup;
		}
	}

	if (acting == 3.33 && actcon == 0) {
		timerc++;

		if (timerc >= 15 && !i_ex(obj_writer)) {
			snd_play(snd_awkward);
			scr_speaker("ralsei");
			var _string = stringsetloc("Dude...", "obj_orange_enemy_slash_Step_0_gml_140_0");
			var sf = {
				x: "right",
				y: "bottom"
			};
			scr_smallface(0, "susie", 12, sf.x, sf.y, _string);
			msgsetloc(0, "\\EU* How about some ratatouille?\\f0/%", "obj_orange_enemy_slash_Step_0_gml_142_0");
			scr_battletext();

			if (global.lang != "ja")
				scr_battle_sprite_set("ralsei", spr_ralsei_offer_rata, 0.16666666666666666, true);

			if (global.lang == "ja")
				scr_battle_sprite_set("ralsei", spr_ralsei_offer_tawara_v02, 0.16666666666666666, true);

			timerc = 0;
			acting = 3.34;

			with (obj_herosusie)
				hurt = 1;

			scr_battle_sprite_reset("susie");
			idlesprite = spr_orange_cry;
			sparedsprite = spr_orange_cry;
		}
	}

	if (acting == 3.34 && actcon == 0) {
		timerc++;

		if (timerc >= 15 && !i_ex(obj_writer)) {
			with (obj_writer)
				instance_destroy();

			timerc = 0;
			acting = 3.99;
		}
	}

	if (acting == 3.4 && actcon == 0 && !i_ex(obj_writer)) {
		mus_volume(global.batmusic[1], 0, 60);
		scr_speaker("ralsei");
		scr_anyface_next("ralsei", 2);
		msgsetloc(0, "\\EM* Orange..^1. I'm afraid this hasn't come across right^1, but.../", "obj_orange_enemy_slash_Step_0_gml_170_0");
		msgnextloc("\\E2* Umm^1, if you're friends with Green^1, we should get along!/%", "obj_orange_enemy_slash_Step_0_gml_171_0");
		scr_battletext();
		timerc = 0;
		acting = 3.401;
	}

	if (acting == 3.401 && actcon == 0 && !i_ex(obj_writer)) {
		timerc++;

		with (obj_green_enemy) {
			idlesprite = spr_green_nods_left;
			sparesprite = spr_green_nods_left;
		}

		if (timerc == 30) {
			timerc = 0;
			acting = 3.402;
		}
	}

	if (acting == 3.402 && actcon == 0 && !i_ex(obj_writer)) {
		idlesprite = spr_enemy_orange_down_sad;
		sparesprite = spr_enemy_orange_down_sad;
		msgsetloc(0, "..^1. well..^1. um...&I guess if Green&wants us to.../%", "obj_orange_enemy_slash_Step_0_gml_195_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x + 36, obj_orange_enemy.y - 30, 13);
		timerc = 0;
		acting = 3.403;
	}

	if (acting == 3.403 && actcon == 0 && !i_ex(obj_writer)) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\E2* Right?/", "obj_orange_enemy_slash_Step_0_gml_205_0");
		msgnextloc("\\E2* And..^1. I have an idea how we can understand each other better!/%", "obj_orange_enemy_slash_Step_0_gml_206_0");
		scr_battletext();

		with (obj_green_enemy) {
			idlesprite = spr_green_together;
			sparesprite = spr_green_together;
		}

		timerc = 0;
		acting = 3.404;
	}

	if (acting == 3.404 && actcon == 0 && !i_ex(obj_writer)) {
		snd_play(snd_item);
		scr_shakeobj();
		idlesprite = spr_orange_surprised;
		sparesprite = spr_orange_surprised;
		scr_battle_sprite_set("kris", spr_kris_offer_cheese, 0.16666666666666666, true);

		with (obj_herosusie)
			x -= 36;

		with (obj_herosusie)
			y -= 2;

		scr_battle_sprite_set("susie", spr_susie_facepalm, 0.16666666666666666, true);
		scr_battle_sprite_set("ralsei", spr_ralsei_mouse_ears, 0.16666666666666666, true);
		scr_speaker("ralsei");
		msgsetloc(0, "\\E9 * First^1, we'll wear these cute costumes!/", "obj_orange_enemy_slash_Step_0_gml_229_0");
		msgnextloc("\\EU * That way^1, you don't have to be a mouse all by yourself!/", "obj_orange_enemy_slash_Step_0_gml_230_0");
		msgnextloc("\\EN * Come on^1, everyone^1! Let's chu and make up!/%", "obj_orange_enemy_slash_Step_0_gml_231_0");
		scr_battletext();
		timerc = 0;
		acting = 3.41;
	}

	if (acting == 3.41 && actcon == 0 && !i_ex(obj_writer)) {
		timerc++;

		if (timerc == 1) {
			with (obj_herosusie)
				y -= 4;

			scr_battle_sprite_set("susie", spr_susie_throw_ears_noear, 0.5, false);

			with (obj_herosusie)
				scr_shakeobj();

			snd_play(snd_grab);
		}

		if (timerc == 15) {
			inst = instance_create(obj_herosusie.x + 136, obj_herosusie.y + 92, obj_marker);
			inst.sprite_index = spr_mouseears;
			inst.image_xscale = 2.7;
			inst.image_yscale = 1.4;
			inst.image_index = 0;

			with (obj_heroralsei)
				hurt = 1;

			snd_play(snd_squeaky);
		}

		if (timerc == 17) {
			inst.image_xscale = 2;
			inst.image_yscale = 2;
		}

		if (timerc == 25) {
			scr_battle_sprite_set("susie", spr_susieb_idle_serious, 0.16666666666666666, true);

			with (obj_herosusie) {
				x = xstart;
				y = ystart;
			}
		}

		if (timerc == 60) {
			scr_battle_sprite_set("ralsei", spr_ralsei_shocked_right_mouseears, 0.5, true);

			with (obj_heroralsei)
				scr_shakeobj();

			scr_speaker("ralsei");
			msgsetloc(0, "\\EU* S..^1. Susie?/", "obj_orange_enemy_slash_Step_0_gml_279_0");
			scr_anyface_next("susie", 31);
			msgnextloc("\\EV* Guys^1, can we..^1. do this different?/", "obj_orange_enemy_slash_Step_0_gml_281_0");
			msgnextloc("\\EC* Like^1, just..^1. beat them up or something?/%", "obj_orange_enemy_slash_Step_0_gml_282_0");
			scr_battletext();
			timerc = 0;
			acting = 3.42;
		}
	}

	if (acting == 3.42 && actcon == 0 && !i_ex(obj_writer)) {
		idlesprite = spr_orange_cry;
		sparedsprite = spr_orange_cry;
		msgsetloc(0, "A-Are you implying&that you can&beat me up!?/%", "obj_orange_enemy_slash_Step_0_gml_293_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x + 16, obj_orange_enemy.y - 30, 13);
		timerb = 0;
		acting = 3.43;
	}

	if (acting == 3.43 && actcon == 0) {
		timerb++;

		if ((button3_p() && timerb > 15) || !i_ex(obj_writer)) {
			with (obj_writer)
				instance_destroy();

			scr_speaker("susie");
			msgsetloc(0, "\\EK* I mean^1, yeah^1. 's&just obvious though./%", "obj_orange_enemy_slash_Step_0_gml_309_0");
			scr_battletext();
			timerb = 0;
			acting = 3.44;
		}
	}

	if (acting == 3.44 && actcon == 0) {
		timerb++;

		if ((button3_p() && timerb > 15) || !i_ex(obj_writer)) {
			with (obj_writer)
				instance_destroy();

			msgsetloc(0, "THAT'S BULLYING!!!/%", "obj_orange_enemy_slash_Step_0_gml_321_0");
			global.typer = 50;
			scr_enemyblcon(obj_orange_enemy.x + 16, obj_orange_enemy.y - 30, 13);
			timerb = 0;
			acting = 3.99;
		}
	}

	if (acting == 3.99 && actcon == 0 && !i_ex(obj_writer) && !i_ex(obj_move_to_point)) {
		snd_resume(global.batmusic[0]);

		with (obj_heroralsei) {
			x = xstart;
			y = ystart;
		}

		scr_battle_sprite_reset("ralsei");
		scr_battle_sprite_reset("kris");
		scr_battle_sprite_reset("susie");
		x = xstart;
		y = ystart;
		krisonly = false;
		timerb = 0;
		actcon = 1;
		acting = 0;
		idlesprite = spr_enemy_orange_idle_base;
		sparedsprite = spr_enemy_orange_idle_base;
		scr_mercyadd(myself, 25);

		with (obj_green_enemy)
			scr_mercyadd(myself, 20);

		with (obj_marker) {
			if (sprite_index == spr_mouseears)
				instance_destroy();
		}
	}

	if (actingsus == 1 && actconsus == 1) {
		snd_stop(snd_boost);
		snd_play(snd_boost);
		msgsetloc(0, "* Susie cooked up some TP!", "obj_orange_enemy_slash_Step_0_gml_357_0");
		scr_simultext("susie");
		scr_tensionheal(30);
		global.flag[1888] = 1;

		if (global.lang == "ja")
			scr_act_charsprite_scale("susie", 8352, 1, 1);
		else
			scr_act_charsprite_scale("susie", 3965, 1, 1);

		if (simulordersus == 0)
			actconsus = 20;
		else
			actconsus = 0;
	}

	if (actingral == 1 && actconral == 1) {
		snd_stop(snd_boost);
		snd_play(snd_boost);
		msgsetloc(0, "* Ralsei cooked up some TP!", "obj_orange_enemy_slash_Step_0_gml_373_0");
		scr_simultext("ralsei");
		scr_tensionheal(30);
		global.flag[1888] = 1;
		scr_act_charsprite("ralsei", spr_ralsei_cook, 1, 1);

		if (simulorderral == 0)
			actconral = 20;
		else
			actconral = 0;
	}

	if (actcon == 20 || actconsus == 20 || actconral == 20) {
		if (scr_terminate_writer()) {
			actconsus = -1;
			actconral = -1;
			actcon = 1;
		}
	}

	if (actcon == 1 && !instance_exists(obj_writer)) {
		scr_act_charsprite_end();

		with (obj_green_enemy)
			scr_act_charsprite_end();

		scr_nextact();
	}
}

if (state == 3) {
	hurttimer -= 1;

	if (hurttimer < 0) {
		state = 0;
	} else {
		hurtshake += 1;

		if (hurtshake > 1) {
			if (shakex > 0)
				shakex -= 1;

			if (shakex < 0)
				shakex += 1;

			shakex = -shakex;
			hurtshake = 0;
		}
	}
}

if (punchomeletcon != 2) {
	with (obj_bullet_healing) {
		if ((y > (obj_growtangle.y + 100) && i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 131 && sprite_index != spr_donut_bullet && image_alpha > 0) || (y > (obj_growtangle.y + 100) && i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 131 && sprite_index == spr_donut_bullet && image_alpha > 0)) {
			with (obj_orange_enemy) {
				punchomeletcon = 1;
				punchomelettimer = 0;
				punchomeletcount++;
				show_uppercut_life = true;
				uppercut_life--;

				if (uppercut_life < -3)
					uppercut_life = -3;

				state = 8;

				if (sprite_index != spr_donut_bullet)
					other.depth = depth + 10;

				x = other.x - 56;
				y = obj_growtangle.y + 28;
				image_alpha = 1;
				sprite_index = spr_orange_punch_omelet;
				image_speed = 0;
				image_index = 1;
				snd_play_x(choose(snd_punchmed, punch_ish_1), 1, 1 + random(0.3));

				for (var i = 0; i < instance_number(obj_bullet_healing); i++) {
					omelet[i] = instance_find(obj_bullet_healing, i);

					if (omelet[i].y > (obj_growtangle.y + 70)) {
						punchedomelete = instance_create(omelet[i].x, omelet[i].y, obj_omelet_marker);
						punchedomelete.sprite_index = omelet[i].sprite_index;
						punchedomelete.image_index = omelet[i].image_index == 0;
						punchedomelete.image_xscale = omelet[i].image_xscale;
						punchedomelete.image_yscale = omelet[i].image_yscale;
						punchedomelete.image_blend = omelet[i].image_blend;
						punchedomelete.image_speed = 0;
						punchedomelete.depth = depth - 200 - punchomeletcount;
						punchedomelete.flash = 1;

						with (omelet[i])
							instance_destroy();
					}
				}
			}
		}
	}
}

if (punchomeletcon == 1) {
	punchomelettimer++;

	if (punchomelettimer == 2)
		x -= 5;

	if (punchomelettimer == 3)
		x += 8;

	if (punchomelettimer == 4)
		x -= 4;

	if (punchomelettimer == 5)
		x += 1;

	if (punchomelettimer == 6)
		image_index = 2;

	if (punchomelettimer == 8) {
		image_index = 0;
		punchomeletcon = 0;
		punchomelettimer = 0;
	}
}

if (i_ex(obj_attack_green_cookingtime) && !i_ex(obj_bullet_healing) && !i_ex(obj_regularbullet) && obj_attack_green_cookingtime.mode2count > 0 && punchomeletcon == 0 && global.turntimer > 3)
	global.turntimer = 2;

if (global.turntimer > 1 && global.turntimer < 3 && i_ex(obj_attack_green_cookingtime) && punchomeletcon != 2 && punchomeletcount != 0) {
	with (obj_attack_green_cookingtime)
		timer = -999;

	with (obj_attack_green_cookingtime)
		sprite_index = spr_green_together;

	global.turntimer = 170;
	punchomeletcon = 2;
	punchomelettimer = -6;
}

if (punchomeletcon == 2) {
	with (obj_bullet_healing) {
		image_alpha -= 0.2;

		if (image_alpha < 0)
			instance_destroy();
	}

	with (obj_regularbullet) {
		active = 0;
		image_alpha -= 0.2;

		if (image_alpha < 0)
			instance_destroy();
	}

	punchomelettimer++;

	if (punchomelettimer == -5 && i_ex(obj_growtangle)) {
		snd_play_x(snd_wing, 1, 1.3);
		scr_lerpvar("x", x, camerax() + 320, 10, 2, "out");
		scr_lerpvar("y", y, obj_growtangle.y + 10, 10, 2, "out");
		sprite_index = spr_orange_prepare2;
	}

	if (punchomelettimer == 10)
		snd_play_x(snd_shineselect_reverse, 0.7, 1.6);

	if (punchomelettimer == 16) {
		afterimage = instance_create(x - 80, y, obj_marker);
		afterimage.sprite_index = sprite_index;
		afterimage.image_index = image_index;
		afterimage.image_alpha = 0;
		afterimage.speed = 10;
		afterimage.image_xscale = image_xscale;
		afterimage.image_yscale = image_yscale;
		afterimage.direction = 0;
		afterimage.depth = depth + 1;
		afterimage = instance_create(x + 80, y, obj_marker);
		afterimage.sprite_index = sprite_index;
		afterimage.image_index = image_index;
		afterimage.image_alpha = 0;
		afterimage.speed = 10;
		afterimage.image_xscale = image_xscale;
		afterimage.image_yscale = image_yscale;
		afterimage.direction = 180;
		afterimage.depth = depth + 1;
		afterimage = instance_create(x, y - 80, obj_marker);
		afterimage.sprite_index = sprite_index;
		afterimage.image_index = image_index;
		afterimage.image_alpha = 0;
		afterimage.speed = 10;
		afterimage.image_xscale = image_xscale;
		afterimage.image_yscale = image_yscale;
		afterimage.direction = 270;
		afterimage.depth = depth + 1;
		afterimage = instance_create(x, y + 80, obj_marker);
		afterimage.sprite_index = sprite_index;
		afterimage.image_index = image_index;
		afterimage.image_alpha = 0;
		afterimage.speed = 10;
		afterimage.image_xscale = image_xscale;
		afterimage.image_yscale = image_yscale;
		afterimage.direction = 90;
		afterimage.depth = depth + 1;
	}

	if (punchomelettimer > 15 && punchomelettimer < 24) {
		with (obj_marker) {
			if (sprite_index == other.sprite_index)
				image_alpha += 0.125;
		}
	}

	if (punchomelettimer == 24) {
		with (obj_marker) {
			if (sprite_index == other.sprite_index)
				instance_destroy();
		}
	}

	if (punchomelettimer == 28) {
		vspeed = 6;
		friction = 0.9;
		snd_play(snd_wing);
	}

	if (punchomelettimer > 28 && vspeed == -20) {
		scr_afterimage();

		with (obj_afterimage)
			fadeSpeed = 0.2;
	}

	if (punchomelettimer == 38) {
		x += 15;
		sprite_index = spr_orange_prepare3;
		snd_play(snd_wallclaw);
	}

	if (punchomelettimer == 40) {
		sprite_index = spr_enemy_orange_flytowardscandy2;
		friction = 0;
		x += 10;
		y -= 30;
		vspeed = -20;
	}

	with (obj_omelet_marker) {
		if (y > (obj_orange_enemy.y + 80)) {
			with (other) {
				healamount++;
				ha = instance_create(x, y, obj_healanim);
				ha.target = id;
				snd_stop(snd_power);
				snd_play(snd_power);
			}

			instance_destroy();
		}
	}

	with (obj_healanim)
		y = other.y;

	if (y < (cameray() - 100)) {
		sprite_index = spr_enemy_orange_down;
		x = obj_orange_enemy.xstart - 5;
		y = cameray() - 100;
		gravity = 1;
		gravity_direction = 270;
		vspeed = 20;
		depth = obj_orange_enemy.depth - 10;

		with (obj_attack_green_cookingtime)
			instance_destroy();
	}

	if (gravity == 1 && (y + vspeed) >= (obj_orange_enemy.ystart + 4)) {
		y = obj_orange_enemy.ystart;
		vspeed = 0;
		gravity = 0;
		punchomelettimer = -100;
		snd_play(snd_impact);
		dust = instance_create(x + 16, y + 28, obj_animation);
		dust.sprite_index = spr_dust2;
		dust.image_speed = 0.5;
		dust.depth = depth - 5;
		dust.hspeed = -2;
		dust.image_xscale = 2;
		dust.image_yscale = 2;
		dust = instance_create(x + 36, y + 28, obj_animation);
		dust.sprite_index = spr_dust2;
		dust.image_speed = 0.5;
		dust.depth = depth - 5;
		dust.hspeed = 2;
		dust.image_xscale = 2;
		dust.image_yscale = 2;
		scr_shakescreen();
		global.turntimer = 30;
	}

	if (vspeed == 0 && gravity == 0 && global.turntimer == 5) {
		ha = instance_create(x, y, obj_healanim);
		ha.target = id;
		global.monsterhp[myself] += healamount;

		if (global.monsterhp[myself] > global.monstermaxhp[myself])
			global.monsterhp[myself] = global.monstermaxhp[myself];

		instance_create(x, y, obj_dmgwriter);

		with (obj_dmgwriter) {
			delay = 4;
			damage = other.healamount;
			type = 3;
			image_index = 2;
			image_blend = c_lime;
			image_speed = 0;
		}

		snd_stop(snd_power);
		snd_play(snd_power);
		healamount = 0;
		punchomelettimer = 0;
		punchomeletcon = 0;
	}
}

if (angryjumpcon == 1) {
	vspeed = -16;
	gravity = 3;
	angryjumpystart = y;
	angryjumpcon = 2;
}

if (angryjumpcon == 2 && (obj_orange_enemy.y + obj_orange_enemy.vspeed) > angryjumpystart) {
	y = angryjumpystart;
	vspeed = 0;
	gravity = 0;
	angryjumpcon = 0;
}
