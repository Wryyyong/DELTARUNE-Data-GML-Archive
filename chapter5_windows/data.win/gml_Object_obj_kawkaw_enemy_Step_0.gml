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

if (slowsoul == true) {
	if (i_ex(obj_heart)) {
		obj_heart.wspeed = 2;

		if (!i_ex(obj_heart_slime))
			instance_create(obj_heart.x, obj_heart.y, obj_heart_slime);
	}
}

if (global.monster[myself] == 1) {
	if (scr_isphase("enemytalk") && talked == 0) {
		scr_randomtarget();
		setbattlemsg = false;
		myattackchoice = choose(0, 1);
		myattackpriority = 1;

		if (myattackchoice == 2)
			myattackpriority = 50;

		scr_attackpriority(myattackpriority - 1);

		if (!instance_exists(obj_darkener))
			instance_create(0, 0, obj_darkener);

		talkanimtimer = 0;

		if (i_ex(obj_scarecrow_enemy))
			talkanimcon = 0.5;
		else
			talkanimcon = choose(3, 4);

		talked = 1;
		talktimer = 0;
		rtimer = 0;
	}

	if (talked == 1 && scr_isphase("enemytalk") && talkanimcon == 0)
		scr_blconskip(15);

	if (global.mnfight == 1.5) {
		if (scr_attackpriority(myattackpriority)) {
			if (!instance_exists(obj_growtangle))
				instance_create(__view_get(e__VW.XView, 0) + 320, __view_get(e__VW.YView, 0) + 170, obj_growtangle);

			if (!instance_exists(obj_moveheart))
				scr_moveheart();

			global.mnfight = 2;
			scr_turntimer(90);
		}
	}

	if (scr_isphase("bullets") && attacked == 0) {
		rtimer += 1;

		if (rtimer == 12) {
			if (myattackchoice == 0) {
				global.monsterattackname[myself] = "Falling Feathers";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 147;
			}

			if (myattackchoice == 1) {
				global.monsterattackname[myself] = "Pchoo";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 148;
			}

			scr_turntimer(240);
			turns += 1;
			attacked = 1;
		}
	}

	if (global.mnfight == 2 && global.turntimer <= 1) {
		if (setbattlemsg == false) {
			global.typer = 6;
			global.fc = 0;
			rr = choose(0, 1, 2, 3);

			if (scr_messagepriority(random(2))) {
				var substring = string(myself);

				if (rr == 0)
					global.battlemsg[0] = stringsetloc("* Kawkaw makes ueueueueue noises.", "obj_kawkaw_enemy_slash_Step_0_gml_104_0");

				if (rr == 1)
					global.battlemsg[0] = stringsetloc("* Kawkaw wants to play with a throwing toy.", "obj_kawkaw_enemy_slash_Step_0_gml_105_0");

				if (rr == 2)
					global.battlemsg[0] = stringsetloc("* Kawkaw pecks the ground looking for treats.", "obj_kawkaw_enemy_slash_Step_0_gml_106_0");

				if (rr == 3)
					global.battlemsg[0] = stringsetloc("* Kawkaw gathers sticks for nest and fetch.", "obj_kawkaw_enemy_slash_Step_0_gml_107_0");
			}

			if (global.monsterstatus[myself] == 1) {
				if (scr_messagepriority(100))
					global.battlemsg[0] = stringsetloc("* Kawkaw is ready to sleep in a nest.", "obj_kawkaw_enemy_slash_Step_0_gml_123_0");
			}

			if (global.monsterhp[myself] <= (global.monstermaxhp[myself] / 4)) {
				if (scr_messagepriority(101))
					global.battlemsg[0] = stringsetloc("* Kawkaw is licking its wounds.", "obj_kawkaw_enemy_slash_Step_0_gml_113_0");
			}

			if (global.mercymod[myself] >= 100) {
				if (scr_messagepriority(102))
					global.battlemsg[0] = stringsetloc("* Kawkaw looks peaceful.", "obj_kawkaw_enemy_slash_Step_0_gml_118_0");
			}

			if (i_ex(obj_scarecrow_enemy)) {
				if (scr_messagepriority(103))
					global.battlemsg[0] = stringsetloc("* Shi wants Kawkaw to go!&* Kawkaw wants to play with Shi!", "obj_kawkaw_enemy_slash_Step_0_gml_128_0");
			}

			setbattlemsg = true;
			slowsoul = false;
		}
	}
}

if (global.myfight == 3) {
	xx = __view_get(e__VW.XView, 0);
	yy = __view_get(e__VW.YView, 0);

	if (acting == 1 && actcon == 0) {
		actcon = 1;
		msgsetloc(0, "* KAWKAW - It thinks battle is play^1. Loves scarecrows./%", "obj_kawkaw_enemy_slash_Step_0_gml_149_0");
		scr_battletext_default();
	}

	if (acting == 2 && actcon == 0) {
		with (obj_herokris) {
			acttimer = 0;
			state = 0;
			global.faceaction[myself] = 0;
		}

		msgsetloc(0, "* You put your arms into a hoop!&* Kawkaw takes it as affection!", "obj_kawkaw_enemy_slash_Step_0_gml_162_0");
		scr_battletext_default();
		acting = 2.1;
		obj_herokris.x += 10;
		obj_herokris.y += 6;
		hoop_act_con = 1;
		hoop_act_timer = 0;
	}

	if (acting == 2.1 && actcon == 0 && hoop_act_con == 4) {
		snd_play(snd_bird_happy_1);
		scr_mercyadd(myself, 60);

		with (obj_dmgwriter)
			x = other.x + 20;

		with (obj_dmgwriter)
			y = other.y + 5;

		with (obj_dmgwriter)
			ystart = other.ystart + 5;

		acting = 2.2;

		with (obj_dmgwriter) {
			x = obj_herokris.xstart + 80;
			y = obj_herokris.ystart + 20;
			xstart = obj_herokris.x;
			ystart = obj_herokris.y;
		}

		hoop_act_con = 5;
		hoop_act_timer = 0;
	}

	if (acting == 2.2 && hoop_act_con == 5) {
		if ((button3_p() || button1_p()) && i_ex(obj_writer) && obj_writer.reachedend) {
			with (obj_writer)
				instance_destroy();
		}
	}

	if (acting == 2.2 && actcon == 0 && (hoop_act_con == 5 || hoop_act_con == 6) && !i_ex(obj_writer)) {
		actcon = 1;
		hoop_act_timer = 0;
	}

	if (acting == 3 && actcon == 0) {
		msgsetsubloc(0, "* ~1 repeatedly to Call Over!&* ~2 repeatedly to Shoo!", scr_get_input_name(4), scr_get_input_name(6), "obj_kawkaw_enemy_slash_Step_0_gml_211_0");
		scr_battletext_default();

		with (obj_writer) {
			rate = 33;
			pos = 60;
		}

		acting = 101;
	}

	if (acting == 101) {
		if (button1_p() == 1)
			presscount_1++;

		if (button1_p() == 1 && presscount_1 < 5 && shoo_act_con != 0.1 && shoo_act_con != 0.3) {
			snd_stop(snd_bird_happy_1);
			snd_play_x(snd_bird_happy_1, 1, 1);
			progress += 8;
			starttimer = true;

			if (progress < 0)
				progress = 0;

			tearsize = 2;

			if (shoospeed < shoomaxspeed)
				shoospeed += 0.02;

			shoo_act_con = 0.1;
			shoo_act_timer = 0;
			snd_play_x(snd_whip_crack_only, 0.7, 1.5);
			scr_battle_sprite_set("kris", spr_kris_summoncat, 1/3, -1);
			scr_battle_sprite_set("susie", spr_susie_kneeslap, 1/3, -1);
			scr_battle_sprite_set("ralsei", spr_ralsei_maneki, 1/3, -1);
		}

		if (button3_p() == 1)
			presscount_3++;

		if (button3_p() == 1 && shoo_act_con != 0.2 && shoo_act_con != 0.3) {
			snd_stop(snd_bird_sad_1);
			snd_play_x(snd_bird_sad_1, 1, 1 + (progress / 300));
			progress -= 5;
			starttimer = true;

			if (callspeed < callmaxspeed)
				callspeed += 2;

			shoo_act_con = 0.3;
			shoo_act_timer = 0;

			if (tearsize < 7)
				tearsize += shoospeed;

			scr_battle_sprite_set("kris", spr_kris_shoo, 1/3, -1);
			scr_battle_sprite_set("susie", spr_susie_akanbe_battle, 1/3, -1);
			scr_battle_sprite_set("ralsei", spr_ralsei_maneki_goodbye, 1/3, -1);
		}

		presstimer++;

		if (presstimer == 30) {
			presstimer = 0;
			presscount_1 = 0;
			presscount_3 = 0;
		}

		if (starttimer == true)
			acttimer++;

		if (acttimer >= acttimermax || x < (camerax() + 200) || tearsize >= 7) {
			starttimer = false;
			acting = 103;

			with (obj_writer)
				instance_destroy();
		}
	}

	if (acting == 103) {
		scr_battle_sprite_reset("kris");
		scr_battle_sprite_reset("susie");
		scr_battle_sprite_reset("ralsei");

		if (x < (camerax() + 200)) {
			scr_mercyadd(myself, 100);

			with (obj_dmgwriter)
				x = other.x + 20;

			with (obj_dmgwriter)
				y = other.y + 5;

			with (obj_dmgwriter)
				ystart = other.ystart + 5;

			acting = 103.11;
			acttimer = 0;
			progress = 0;
			extimer = 0;
			tearsize = 2;
		} else if (tearsize >= 7) {
			msgsetloc(0, "* It was utterly rejected!/%", "obj_kawkaw_enemy_slash_Step_0_gml_319_0");
			scr_battletext_default();
			acting = 103.21;
			progress = 0;
			extimer = 0;
		} else if (acttimer >= acttimermax) {
			var __mercy1 = round(lerp(99, 0, distance_to_point(camerax() + 200, y) / 280));
			var __mercy2 = tearsize * 14;

			if (__mercy1 > __mercy2)
				scr_mercyadd(myself, __mercy1);
			else
				scr_mercyadd(myself, __mercy2);

			if (shoospeed != 0.2 && callspeed != 3.5)
				acting = 103.31;
			else
				acting = 103.32;

			shoo_act_con = 0;
			x = xstart;
			y = ystart;
			acttimer = 0;
			progress = 0;
			extimer = 0;
			tearsize = 2;
		}

		shoospeed = 0.2;
		callspeed = 3.5;
	}

	if (acting == 103.11 && !i_ex(obj_writer)) {
		acting = 103.12;
		acttimer = -20;
	}

	if (acting == 103.12) {
		acttimer++;

		if (shoo_type == 1) {
			if (acttimer == 5) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
				sparedsprite = spr_kakaw_idle;
			}

			if (acttimer == 10) {
				x = obj_herokris.x + 30;
				y = obj_herokris.y + 30;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 15) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 23) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 28) {
				x = obj_herosusie.x + 50;
				y = obj_herosusie.y + 40;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 33) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 41) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 46) {
				x = obj_heroralsei.x + 48;
				y = obj_heroralsei.y + 44;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 51) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 59) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 64) {
				x = xstart;
				y = ystart;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 69) {
				acttimer = 0;
				acting = 103.13;
			}
		}

		if (shoo_type == 0) {
			if (acttimer == 20) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
				sparedsprite = spr_kakaw_idle;
			}

			if (acttimer == 40) {
				x = obj_herokris.x + 30;
				y = obj_herokris.y + 30;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 60) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 90) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 110) {
				x = obj_herosusie.x + 50;
				y = obj_herosusie.y + 40;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 130) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 160) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 180) {
				x = obj_heroralsei.x + 48;
				y = obj_heroralsei.y + 44;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 200) {
				shoo_act_con = 5;
				shoo_act_timer = 0;
			}

			if (acttimer == 230) {
				shoo_act_con = 1;
				shoo_act_timer = 0;
			}

			if (acttimer == 270) {
				x = xstart;
				y = ystart;
				shoo_act_con = 3;
				shoo_act_timer = 0;
			}

			if (acttimer == 285) {
				acttimer = 0;
				acting = 103.13;
			}
		}
	}

	if (acting == 103.13 && !i_ex(obj_writer)) {
		var str1 = "";

		if (i_ex(obj_scarecrow_enemy))
			str1 = stringsetloc("&* Shi was not!", "obj_kawkaw_enemy_slash_Step_0_gml_528_0");

		var str2 = stringsetloc("&* Sticky saliva made SOUL slower!", "obj_kawkaw_enemy_slash_Step_0_gml_529_0");
		msgsetsubloc(0, "* It's overjoyed!~1~2/%", str1, str2, "obj_kawkaw_enemy_slash_Step_0_gml_531_0");
		scr_battletext_default();
		sparedsprite = spr_kakaw_bobhead;
		shoo_act_con = 0;
		siner = 0;

		with (obj_scarecrow_enemy) {
			idlesprite = spr_scarecrow_sad;
			sparedsprite = spr_scarecrow_sad;
		}

		with (obj_scarecrow_enemy)
			scr_monster_make_tired(myself);

		slowsoul = true;
		acting = 0;
		actcon = 1;
	}

	if (acting == 103.21 && !i_ex(obj_writer)) {
		acting = 103.22;
		acttimer = 0;
	}

	if (acting == 103.22 && !i_ex(obj_writer)) {
		acttimer++;

		if (acttimer == 1)
			snd_play(snd_slidewhistle, 0, 0.75);

		x += 4;

		if (x > (camerax() + camerawidth())) {
			acting = 103.23;
			acttimer = 0;

			if (scr_monsterpop() == 1) {
				acting = 0;
				scr_wincombat();
			}
		}
	}

	if (acting == 103.23) {
		with (obj_scarecrow_enemy) {
			msgsetloc(0, "* Shi seemed happy...?/%", "obj_kawkaw_enemy_slash_Step_0_gml_577_0");
			scr_battletext_default();
			scr_mercyadd(myself, 60);
		}

		acting = 103.24;
	}

	if (acting == 103.24 && !i_ex(obj_writer)) {
		acting = 0;
		actcon = 1;
	}

	if (acting == 103.31 && !i_ex(obj_writer)) {
		msgsetloc(0, "* Everyone got mixed messages!/%", "obj_kawkaw_enemy_slash_Step_0_gml_600_0");
		scr_battletext_default();

		with (obj_monsterparent)
			scr_monster_make_tired(myself);

		acting = 0;
		actcon = 1;
	}

	if (acting == 103.32 && !i_ex(obj_writer)) {
		msgsetloc(0, "* Ran out of time!/%", "obj_kawkaw_enemy_slash_Step_0_gml_610_0");
		scr_battletext_default();

		with (obj_monsterparent)
			scr_monster_make_tired(myself);

		with (obj_kawkaw_enemy) {
			marker = instance_create(x + 28, y - 20, obj_marker);
			marker.sprite_index = spr_emote_questionmark;
			marker.image_xscale = 2;
			marker.image_yscale = 2;

			with (marker)
				scr_script_delayed(instance_destroy, 44);

			snd_play(snd_b);
		}

		acting = 0;
		actcon = 1;
	}

	if (actingsus == 1 && actconsus == 1) {
		var rand = choose(0, 1, 2);

		if (rand == 0)
			msgsetloc(0, "* Susie cawed like a bird!", "obj_kawkaw_enemy_slash_Step_0_gml_636_0");

		if (rand == 1)
			msgsetloc(0, "* Susie pets aggressively!", "obj_kawkaw_enemy_slash_Step_0_gml_637_0");

		if (rand == 2)
			msgsetloc(0, "* Susie rides on Kawkaw's back!", "obj_kawkaw_enemy_slash_Step_0_gml_638_0");

		scr_simultext("susie");
		scr_mercyadd(myself, 25);
		global.flag[1888] = 1;

		if (simulordersus == 0)
			actconsus = 20;
		else
			actconsus = 0;
	}

	if (actingral == 1 && actconral == 1) {
		var rand = choose(0, 1, 2);

		if (rand == 0)
			msgsetloc(0, "* Ralsei offers shiny trinkets!", "obj_kawkaw_enemy_slash_Step_0_gml_651_0");

		if (rand == 1)
			msgsetloc(0, "* Ralsei pats on the head!", "obj_kawkaw_enemy_slash_Step_0_gml_652_0");

		if (rand == 2)
			msgsetloc(0, "* Ralsei sings in crow song!", "obj_kawkaw_enemy_slash_Step_0_gml_653_0");

		scr_simultext("ralsei");
		scr_mercyadd(myself, 40);
		global.flag[1888] = 1;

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
		scr_battle_sprite_reset("kris");
		obj_herokris.x = obj_herokris.xstart;
		obj_herokris.y = obj_herokris.ystart;
		hoop_act_con = 0;
		scr_nextact();

		if (x > (camerax() + camerawidth())) {
			scr_monsterdefeat();
			instance_destroy();
		}
	}
}

if (state == 3) {
	scr_enemyhurt_tired_after_damage(0.5);
	scr_enemy_hurt();
}
