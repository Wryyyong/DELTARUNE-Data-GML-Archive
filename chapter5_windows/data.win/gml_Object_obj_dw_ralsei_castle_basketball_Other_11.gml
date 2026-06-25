with (lancer) {
	if (myinteract == 3) {
		global.interact = 1;
		var option1 = stringsetloc("#Hear More", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_9_0");
		var option2 = stringsetloc("#Don't Hear More", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_10_0");

		if (talked == 0) {
			scr_speaker("lancer");
			msgsetloc(0, "\\E2* Susie^1! Go enjoy your sweet snowcone Festival!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_15_0");
			msgnextloc("\\E1* We've got our own Festival going on in our rooms!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_16_0");
			msgnextloc("\\E2* \"The Lancerlympics!\"/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_17_0");
			scr_readychoicer(option1, option2);
			myinteract = 4;
		} else {
			scr_speaker("lancer");
			msgsetloc(0, "\\E3* Look^1, Susie^1! I'm our national pride and shame!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_24_0");
			scr_readychoicer(option1, option2);
			myinteract = 10;
		}

		d_make();
	}

	if (myinteract == 4 && global.choice != -1) {
		if (global.choice == 0) {
			talked++;
			k_d(1);
			scr_speaker("susie");
			msgsetloc(0, "\\E2* Awesome^1, what games are you guys doing?/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_38_0");
			scr_anyface_next("lancer", "3");
			msgnextloc("\\E3* Basketball^1! (I'm the ball)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_40_0");
			msgnextloc("\\E3* Discus^1! (I'm the ball)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_41_0");
			msgnextloc("\\E3* Evil laughs contest^1! (I'm the ball)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_42_0");
			msgnextloc("\\E3* Poorly received mascot tie-in game^1! (I'm the mascot)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_43_0");
			msgnextloc("\\E1* And^1, Lancerball!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_44_0");
			scr_anyface_next("susie", "6");
			msgnextloc("\\E6* ..^1. are you the ball?/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_46_0");
			scr_anyface_next("lancer", "6");
			msgnextloc("\\E6* Nope^1! Too dangerous^1. That's Lesser Dad./%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_48_0");
			d_make();
			myinteract = 999;
		}

		if (global.choice == 1) {
			k_d();
			myinteract = 999;
		}
	}

	if (myinteract == 10 && global.choice != -1) {
		if (global.choice == 0) {
			talked++;
			k_d(1);
			scr_speaker("lancer");
			msgsetloc(0, "\\E3* I'm also the winning medal./", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_67_0");
			scr_anyface_next("susie", "A");
			var lancer_string = stringsetloc("Sweet!", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_70_0");
			var l = {
				x: 400,
				y: 64
			};
			scr_smallface(0, "lancer", 1, l.x, l.y, lancer_string);
			msgnextloc("\\EA* Cool^1, I'll swing you around my neck later.\\f0/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_75_0");
			d_make();
			myinteract = 999;
		}

		if (global.choice == 1) {
			k_d();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (queen) {
	if (myinteract != 5 && myinteract != 6) {
		marker.image_speed = 0;
		marker.image_index += 1/3;
	}

	if (myinteract == 3) {
		global.interact = 1;

		if (obj_dw_ralsei_castle_basketball.sawqueencutscene == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* (She looks busy with the game.)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_109_0");
			var option1 = stringsetloc("#Talk", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_110_0");
			var option2 = stringsetloc("#Leave alone", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_111_0");
			scr_readychoicer(option1, option2);
			myinteract = 4;
		} else {
			scr_speaker("queen");
			msgsetloc(0, "\\EK* Me Busy/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_118_0");
			myinteract = 999;
		}

		d_make();
	}

	if (myinteract == 4 && global.choice != -1) {
		k_d();

		if (global.choice == 0)
			myinteract = 5;

		if (global.choice == 1)
			myinteract = 999;
	}

	if (myinteract == 5) {
		myinteract = 6;
		scr_cutscene_make();
		scr_maincharacters_actors();
		var camx = camerax();
		var camy = cameray();
		var lay = "CUT_QueenCutscene";
		var camstart = {
			x: camx,
			y: camy
		};
		var campos = findspriteinfo(spr_debug_cameraregionpreview, lay, #FFB2B2);
		var cam2 = findspriteinfo(spr_debug_cameraregionpreview, lay, #51FF60);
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
		queen = marker;
		queen.image_speed = 1/3;
		var walkspeed = 4;
		var kr1 = findspriteinfo(spr_krisu_dark, lay);
		var ra1 = findspriteinfo(spr_ralsei_walk_up, lay);
		var su1 = findspriteinfo(spr_susie_walk_up_dw, lay);

		with (obj_mainchara)
			setxy(kr1.x, kr1.y);

		var wait1 = [];
		c_sel(kr);
		array_push(wait1, c_walkto_straight(krstart, kr1, 4, 0, 2));
		c_sel(ra);
		array_push(wait1, c_walkto_straight(rastart, ra1, 6, 0, "U"));
		c_sel(su);
		array_push(wait1, c_walkto_straight(sustart, su1, 6, 0, "u"));
		c_pannable(1);
		c_pan(campos.x, campos.y, array_biggest(wait1));
		c_wait(array_biggest(wait1));
		c_msgside("bottom");
		c_speaker("queen");
		c_msgsetloc(0, "\\ED* Kris Darling Honey Not Now Mommy Is Dunking The Court/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_174_0");
		c_msgnextloc("\\E9* Dot Com (Dot Net)/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_175_0");
		c_facenext("ralsei", "K");
		c_msgnextloc("\\EK* Please don't refer to yourself as mommy./", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_177_0");
		c_facenext("queen", "E");
		c_msgnextloc("\\EE*/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_179_0");
		c_msgfunc(function() {
			queen.sprite_index = spr_queen_down_headband;
			snd_stop(snd_txtq_2);
			snd_play(snd_queen_hoot_0);
		});
		c_msgnextloc("\\EH*/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_185_0");
		c_msgfunc(function() {
			queen.sprite_index = spr_queen_down_grumpy_headband;
			snd_stop(snd_txtq_2);
			snd_stop(snd_queen_hoot_0);
			snd_play(snd_queen_hoot_1);
		});
		c_msgnextloc("\\ER* Why Not/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_193_0");
		c_msgfunc(function() {
			queen.sprite_index = spr_queen_down_headband;
		});
		c_msgnextloc("\\EH* I Can Give Birth/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_195_0");
		c_msgnextloc("\\ED* To Delirious Slams/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_196_0");
		c_facenext("ralsei", "K");
		c_msgnextloc("\\EK* I think..^1. you can be a mother..^1. without^1, birth?/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_198_0");
		c_facenext("queen", "0");
		c_msgnextloc("\\E0* Prove It/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_200_0");
		c_facenext("ralsei", "L");
		c_msgnextloc("\\EL* H-huh?/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_202_0");
		c_facenext("queen", "1");
		c_msgnextloc("\\E1* On The Court Right Now/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_204_0");
		c_msgfunc(function() {
			queen.sprite_index = spr_queen_shimmying;
			queen.image_speed = 1/3;
		});
		c_facenext("ralsei", "U");
		c_msgnextloc("\\EU* N..^1. no?/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_207_0");
		c_talk();
		c_wait_box(3);
		c_customfunc(function() {
			with (queen)
				scr_lerpvar("image_speed", image_speed, 0, 30);
		});
		c_wait_box(15);
		c_sel(ra);
		c_autofacing(false);
		c_walk("d", 4, 4);
		c_wait_talk();
		c_customfunc(function() {
			with (obj_dw_ralsei_castle_basketball.rouxls.marker)
				open();

			with (queen) {
				var mommy = id;

				with (obj_lerpvar) {
					if (target == mommy)
						instance_destroy();
				}

				sprite_index = spr_queen_right_headband;
			}
		});
		c_sel(kr);
		c_facing("r");
		c_sel(ra);
		c_facing("r");
		c_sel(su);
		c_facing("r");
		c_pan(cam2.x, cam2.y, 10);
		c_wait(30);
		c_speaker("rouxls");
		c_msgsetloc(0, "\\E5* Ha ha!!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_240_0");
		c_msgnextloc("\\E3* Not so \"Mommy\" now that thou art in the \"Big Leaguese\"^1, eh!?/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_241_0");
		c_msgfunc(function() {
			with (obj_dw_ralsei_castle_basketball.rouxls.marker)
				scr_shakeobj(rouxls);
		});
		c_talk();
		c_wait_talk();
		c_customfunc(function() {
			with (obj_dw_ralsei_castle_basketball.rouxls.marker)
				close();
		});
		c_wait(15);
		c_panobj(kr_actor, 15);
		c_wait(15);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\EL* .../", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_256_0");
		c_facenext("queen", "D");
		c_msgnextloc("\\ED* I Don't Know Who He Is But He's Right/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_258_0");
		c_talk();
		c_wait_box(2);
		c_customfunc(function() {
			with (queen) {
				sprite_index = spr_queen_shimmying;
				image_speed = 1/3;
			}
		});
		c_sel(kr);
		c_facing("u");
		c_sel(ra);
		c_facing("u");
		c_sel(su);
		c_facing("u");
		c_wait_talk();
		c_wait(15);
		c_sel(su);
		c_facing("susieunhappy");
		c_facing("r");
		c_sel(kr);
		c_facing("l");
		c_sel(ra);
		c_facing("l");
		c_speaker("susie");
		c_msgsetloc(0, "\\E0* .../", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_283_0");
		c_msgnextloc("\\E1* Dude^1, I think we should like^1, go see Noelle./%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_284_0");
		c_talk();
		c_wait_talk();
		c_actortokris();
		c_actortocaterpillar();
		c_customfunc(function() {
			global.facing = 0;
		});
		c_pannable(0);
		c_terminatekillactors();
	}

	if ((myinteract == 6 && !instance_exists(obj_cutscene_master)) || (myinteract == 999 && !d_ex())) {
		if (myinteract == 6) {
			with (obj_dw_ralsei_castle_basketball) {
				sawqueencutscene = true;
				updateflags();
			}
		}

		myinteract = 0;
		global.interact = 0;
	}
}

with (tenna) {
	with (int) {
		if (myinteract == 3) {
			global.interact = 1;

			if (talked)
				myinteract = 90;
			else
				myinteract = 10;

			talked++;
		}

		if (myinteract == 10) {
			scr_cutscene_make();
			scr_maincharacters_actors();
			jumbotron = obj_dw_ralsei_castle_basketball.jumbotron;
			var lay = "CUT_TennaCutscene";
			var camstart = {
				x: camerax(),
				y: cameray()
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
			var kr1 = findspriteinfo(spr_krisu_dark, lay);
			var ra1 = findspriteinfo(spr_ralsei_walk_up, lay);
			var su1 = findspriteinfo(spr_susie_walk_up_dw, lay);
			c_customfunc(function() {
				with (tenna) {
					sprite_index = spr_tenna_hooray_armsup;
					drawtype = 0;
					wobblestate = 1;
					wobbletime = 4;
					wobbleamt = 8;
					bounce = 1;
				}
			});
			c_msgside("bottom");
			c_speaker("tenna");
			c_msgsetloc(0, "* Woah^1, MIKE!^1! MIKE!^1! Look who's on the Funbotron!!/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_363_0");
			c_talk_wait();
			var wait1 = [];
			c_sel(kr);
			array_push(wait1, c_walkto_straight(krstart, kr1, 4, 0, 2));
			c_sel(ra);
			array_push(wait1, c_walkto_straight(rastart, ra1, 6, 0, "U"));
			c_sel(su);
			array_push(wait1, c_walkto_straight(sustart, su1, 6, 0, "u"));
			c_pannable(1);
			c_pan(campos.x, campos.y, array_biggest(wait1));
			c_wait(array_biggest(wait1));
			c_wait(15);
			c_customfunc(function() {
				jumbotron.draw = "pushing";

				with (jumbotron)
					dochange(6);
			});
			c_wait(6);
			c_snd_play(snd_coin);
			c_wait(15);
			c_msgside("bottom");
			c_speaker("tenna");
			c_customfunc(function() {
				with (tenna) {
					drawtype = 0;
					sprite_index = spr_tenna_pose;
					wobblestate = 2;
					wobbletime = 6;
					wobbleamt = 20;
					siner = 120;
				}
			});
			c_msgsetloc(0, "* Aww^1, it's the Pushing Buddies Cam!^1! Do a lil push for the camera!^1! Haha!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_402_0");
			c_msgnextloc("* And HEY^1, wait^1, who's that!!!/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_403_0");
			c_msgfunc(function() {
				with (tenna) {
					drawtype = 0;
					bounce = 1;
					wobblestate = 1;
					wobbletime = 4;
					wobbleamt = 10;
					sprite_index = spr_tenna_point_up;
				}
			});
			c_talk_wait();
			c_wait(15);
			c_customfunc(function() {
				jumbotron.draw = "tenna";

				with (jumbotron)
					dochange(6);
			});
			c_wait(6);
			c_snd_play(snd_coin);
			c_wait(15);
			c_speaker("tenna");
			c_msgsetloc(0, "* It's the \"Guy you really need to find a new house for\" cam!!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_428_0");
			c_msgfunc(function() {
				with (tenna) {
					bounce = 1;
					preset = 1;
					sprite_index = spr_tenna_hooray_armsup;
				}
			});
			c_msgnextloc("* Haha^1! He looks so lonely^1! Haha!/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_437_0");
			c_msgfunc(function() {
				with (jumbotron)
					scr_lerpvar("dancespeed", 1, 0, 120);

				with (tenna) {
					with (scr_lerpvar("wobbleamt", wobbleamt, 0, 60))
						dewobble = true;
				}
			});
			c_talk_wait();
			c_customfunc(function() {
				with (tenna)
					wobbleamt = 0;

				with (obj_lerpvar) {
					if (variable_instance_exists(id, "dewobble"))
						instance_destroy();
				}
			});
			c_wait(15);
			c_speaker("tenna");
			c_msgsetloc(0, "* Mike^1, turn it off^1. Turn it off./%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_454_0");
			c_msgfunc(function() {
				with (tenna) {
					wobblestate = 7;
					wobbleamt = 4;
					wobbletime = 4.5;
					drawtype = 0;
					sprite_index = spr_tenna_sad_turned_a;
				}
			});
			c_talk_wait();
			c_customfunc(function() {
				with (jumbotron)
					dochange(15);

				jumbotron.draw = "none";
			});
			c_panobj(kr1, 15);
			c_wait(15);
			c_actortokris();
			c_actortocaterpillar();
			c_customfunc(function() {
				global.facing = 0;
			});
			c_pannable(0);
			c_terminatekillactors();
			myinteract = 998;
		}

		if (myinteract == 90) {
			scr_cutscene_make();
			c_customfunc(function() {
				with (jumbotron) {
					dochange(6);
					draw = "q";
				}
			});
			c_wait(6);
			c_msgside("bottom");
			c_speaker("tenna");
			c_msgsetloc(0, "* WHAT!^1? MIKE!^1? You're..^1. gonna put US on the Funbotron!?/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_499_0");
			c_msgfunc(function() {
				with (tenna) {
					bounce = 1;
					preset = 0;
					adjustTie = 1;
					sprite_index = spr_tenna_tie_adjust_b;
				}
			});
			c_msgnextloc("* B-but what will the VIEWERS think!^1? Oh^1, Mike-kun.../%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_509_0");
			c_msgfunc(function() {
				with (tenna) {
					drawtype = 0;
					bounce = 1;
					wobblestate = 1;
					wobbletime = 6;
					wobbleamt = 8;
					adjustTie = 1;
					sprite_index = spr_tenna_tie_adjust_b;
				}
			});
			c_talk_wait();
			c_customfunc(function() {
				tenna.adjustTie = 0;
			});
			c_customfunc(function() {
				with (jumbotron) {
					dochange(6);
					draw = "none";
				}
			});
			c_terminatekillactors();
			myinteract = 998;
		}

		if (myinteract == 998 && !instance_exists(obj_cutscene_master))
			myinteract = 999;

		if (myinteract == 999 && !d_ex()) {
			bounce = 1;
			tenna.drawtype = 2;
			myinteract = 0;
			global.interact = 0;
		}
	}
}

with (addison2) {
	if (myinteract == 3) {
		global.interact = 1;

		if (!talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* Tenna says he's got a new COLLAB for us...!/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_556_0");
			msgnextloc("* We just need to get into this papier-mache thing^1, and...?/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_557_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Whatever it is^1, I'm sure it's safe./%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_562_0");
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!i_ex(obj_writer))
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

with (addison1) {
	if (myinteract == 3) {
		global.interact = 1;

		if (!talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* Get your refreshmen^1! It's our new^1, ORIGINAL soft drink^1! \"PIPSI!\"/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_596_0");
			msgnextloc("* Featuring the classic SMOOTH taste of -/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_597_0");
			msgnextloc("* (Cough^1, cough) Hey^1, the hell's in this stuff!?/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_598_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* It's just a little poison^1. It's fine^1. It's within government limits./%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_603_0");
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!i_ex(obj_writer))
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

with (sadqueen) {
	timer++;

	if (timer == 1)
		marker.image_index = 0;

	if (timer >= thresh) {
		marker.image_index = 1;
		timer = -4;
		thresh = irandom(15) + 15;
	}

	if (myinteract == 3) {
		global.interact = 1;

		if (!talked) {
			scr_speaker("queen");
			msgsetloc(0, "\\E3* Oh Hoop And Stick You Are My Only Ally Now/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_648_0");
			msgnextloc("\\EF* That And My Ex Husband Or Whatever He Is/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_649_0");
			msgnextloc("\\EB* And My Son Or Whatever He Is/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_650_0");
		} else {
			scr_speaker("queen");
			msgsetloc(0, "\\EA* All I Can Do Is Put My All Into The Game/", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_655_0");
			msgnextloc("\\EB* I Have No One Else/%", "obj_dw_ralsei_castle_basketball_slash_Other_11_gml_656_0");
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}
