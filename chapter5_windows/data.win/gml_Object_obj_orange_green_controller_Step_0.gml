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

if (i_ex(obj_green_enemy) && i_ex(obj_orange_enemy)) {
	var _progress = global.mercymod[obj_green_enemy.myself];

	if ((_progress == global.mercymod[obj_green_enemy.myself]) < global.mercymod[obj_orange_enemy.myself])
		_progress = global.mercymod[obj_orange_enemy.myself];

	if (_progress >= 0 && _progress < 20)
		powerup = 0;

	if (_progress >= 20 && _progress < 40)
		powerup = 1;

	if (_progress >= 40 && _progress < 60)
		powerup = 2;

	if (_progress >= 60 && _progress < 80)
		powerup = 3;

	if (_progress >= 80 && _progress < 100)
		powerup = 5;
}

if (i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 131 && i_ex(obj_heart)) {
	if (endcon == 0) {
		if (powerup >= 1) {
			with (obj_heart)
				wspeed = 7;
		}

		if (powerup >= 2) {
			with (obj_heart)
				wspeed = 7;
		}

		if (powerup >= 3) {
			with (obj_heart)
				wspeed = 7;
		}

		if (powerup >= 5) {
			with (obj_heart)
				wspeed = 10;
		}
	}
}

if (i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 314 && i_ex(obj_heart)) {
	if (endcon == 0) {
		if (powerup >= 1) {
			with (obj_heart)
				wspeed = 5;
		}

		if (powerup >= 3) {
			with (obj_heart)
				wspeed = 6;
		}

		if (powerup >= 4) {
			with (obj_heart)
				wspeed = 6;
		}

		if (powerup >= 5) {
			with (obj_heart)
				wspeed = 7;
		}
	}
}

if (!i_ex(obj_herosusie) || !i_ex(obj_heroralsei)) {
	if (debugvar == false && scr_debug()) {
		scr_debug_print("You need Susie and Ralsei for this battle");
		debugvar = true;
	}

	exit;
}

if (scr_isphase("enemytalk") && talked == 0 && endcon == 0) {
	scr_randomtarget();

	if (!instance_exists(obj_darkener))
		instance_create(0, 0, obj_darkener);

	talked = 1;
	attacked = 0;
	ballooncon = 0;
	balloonsubcon = 0;
	balloonend = 1;
	talkedcon = 0;
	setbattlemsg = false;
	turns++;

	with (obj_orange_enemy) {
		punchomeletcon = 0;
		punchomelettimer = 0;
	}

	if (global.mercymod[obj_orange_enemy.myself] >= 100) {
		condescendending = true;
		endcon = 1;

		with (obj_orange_enemy)
			uppercut_life = 5;

		exit;
	}

	if (global.mercymod[obj_green_enemy.myself] >= 100) {
		admireending = true;
		endcon = 1;

		with (obj_orange_enemy)
			uppercut_life = 5;

		exit;
	}

	if ((i_ex(obj_green_enemy) && global.monsterhp[obj_green_enemy.myself] < (global.monstermaxhp[obj_green_enemy.myself] * 0.7)) || (i_ex(obj_orange_enemy) && global.monsterhp[obj_orange_enemy.myself] < (global.monstermaxhp[obj_orange_enemy.myself] * 0.7))) {
		global.mnfight = 1.5;
		exit;
	}

	if (turns == 0) {
	} else if (obj_orange_enemy.uppercut_life == uppercut_life_previous) {
		if (orange_failed_getting_food_count == 0)
			orange_failed_getting_food_count = 1;

		if (orange_failed_getting_food_count == 1.5)
			orange_failed_getting_food_count = 2;

		if (orange_failed_getting_food_count == 2.5)
			orange_failed_getting_food_count = 3;

		if (orange_failed_getting_food_count == 3.5)
			orange_failed_getting_food_count = 4;
	} else {
		if (orange_succeeded_getting_food_count == 0)
			orange_succeeded_getting_food_count = 1;

		if (orange_succeeded_getting_food_count == 1.5)
			orange_succeeded_getting_food_count = 2;

		if (orange_succeeded_getting_food_count == 2.5)
			orange_succeeded_getting_food_count = 3;

		if (orange_succeeded_getting_food_count == 3.5)
			orange_succeeded_getting_food_count = 4;

		if (orange_succeeded_getting_food_count >= 4)
			orange_succeeded_getting_food_count = 4;
	}

	uppercut_life_previous = obj_orange_enemy.uppercut_life;

	if (turns == 1) {
		msgsetloc(0, "GREEN^1! Rev up&those fryers!&It's time for&BREAK FIST!!/%", "obj_orange_green_controller_slash_Step_0_gml_97_0");
		ballooncon = 1;
		balloonend = 0;
	} else if (orange_succeeded_getting_food_count == 1 && obj_orange_enemy.uppercut_life < 1) {
		msgsetloc(0, "Finally^1, foods!&Heheh^1, these nuttrons&will have you rustling&in your jimmies!/%", "obj_orange_green_controller_slash_Step_0_gml_98_0");
		ballooncon = 2;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_proud_left2;
			sparedsprite = spr_orange_proud_left2;
		}

		orange_succeeded_getting_food_count = 1.5;
	} else if (orange_succeeded_getting_food_count == 2 && obj_orange_enemy.uppercut_life < 1) {
		msgsetloc(0, "Now that GREEN's&FAST FOOD made you&FAST^1, you can't&keep up^1, can you!?/%", "obj_orange_green_controller_slash_Step_0_gml_99_0");
		ballooncon = 3;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_proud_left2;
			sparedsprite = spr_orange_proud_left2;
		}

		orange_succeeded_getting_food_count = 2.5;
	} else if (orange_succeeded_getting_food_count == 3 && obj_orange_enemy.uppercut_life < 1) {
		msgsetloc(0, "Ooooooh^1, look who's&losing^1! Guess you&wanted to taste&my Omega-3, huh!?!/%", "obj_orange_green_controller_slash_Step_0_gml_100_0");
		orange_succeeded_getting_food_count++;
		ballooncon = 5;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_stick_tongue_out;
			sparedsprite = spr_orange_stick_tongue_out;
		}

		orange_succeeded_getting_food_count = 3.5;
	} else if (orange_succeeded_getting_food_count == 4 && obj_orange_enemy.uppercut_life < 1) {
		msgsetloc(0, "Nuttrons^1, lend&me your power!&OMEGA-3!!!/%", "obj_orange_green_controller_slash_Step_0_gml_101_0");
		ballooncon = 0;
		balloonend = 1;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_proud_left2;
			sparedsprite = spr_orange_proud_left2;
		}

		orange_succeeded_getting_food_count = 4.5;
	} else if (orange_failed_getting_food_count == 1) {
		msgsetloc(0, "WHAT? You hatless&chibbies think&you can block&my flavors!?/%", "obj_orange_green_controller_slash_Step_0_gml_103_0");
		ballooncon = 20;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_mad;
			sparedsprite = spr_orange_mad;
			angryjumpcon = 1;
		}

		orange_failed_getting_food_count = 1.5;
	} else if (orange_failed_getting_food_count == 2) {
		msgsetloc(0, "Noticed it yet!?&The addictive power&of Green's FAST&FOOD.../%", "obj_orange_green_controller_slash_Step_0_gml_104_0");
		ballooncon = 21;
		balloonend = 0;
		orange_failed_getting_food_count = 2.5;
	} else if (orange_failed_getting_food_count == 3) {
		msgsetloc(0, "N..^1. no way!^1! How&can you control&your FAST...!?/%", "obj_orange_green_controller_slash_Step_0_gml_105_0");
		ballooncon = 22;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_mad;
			sparedsprite = spr_orange_mad;
			angryjumpcon = 1;
		}

		orange_failed_getting_food_count = 3.5;
	} else if (orange_failed_getting_food_count == 4) {
		msgsetloc(0, "Wh..^1. what...!?&How did you get&the food fast!?/%", "obj_orange_green_controller_slash_Step_0_gml_106_0");
		ballooncon = 23;
		balloonend = 0;

		with (obj_orange_enemy) {
			idlesprite = spr_orange_cry;
			sparedsprite = spr_orange_cry;
		}

		orange_failed_getting_food_count = 4.5;
	} else {
		var rand = choose(0, 1, 2);

		if (rand == 0)
			msgsetloc(0, "This candy is&the glue that&keeps us close!/%", "obj_orange_green_controller_slash_Step_0_gml_110_0");

		if (rand == 1)
			msgsetloc(0, "Green^1! FAST&FOOD^1, now!/%", "obj_orange_green_controller_slash_Step_0_gml_111_0");

		if (rand == 2)
			msgsetloc(0, "If you chibbies&keep BULLYing me,&I'm gonna TELL!!!/%", "obj_orange_green_controller_slash_Step_0_gml_112_0");
	}

	if (ralseitalks == 1 && instance_exists(obj_heroralsei)) {
		global.typer = 74;
		scr_enemyblcon(obj_heroralsei.x + 75, obj_heroralsei.y + 15, 7);
		scr_guardpeek(obj_heroralsei);
	} else if (susietalks == 1 && instance_exists(obj_herosusie)) {
		global.typer = 75;
		scr_enemyblcon(obj_herosusie.x + 75, obj_herosusie.y + 15, 7);
		scr_guardpeek(obj_herosusie);
	} else {
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 44, obj_orange_enemy.y + 15, 10);
	}

	ralseitalks = 0;
	susietalks = 0;

	if (balloonend == 1) {
		talked = 0.5;
		talktimer = 0;
		alarm[6] = 1;
	} else {
		talked = 0.6;
		talktimer = 0;
	}
}

if (talked == 0.5 && endcon == 0) {
	talktimer++;
	scr_enemyblcon(obj_orange_enemy.x - 44, obj_orange_enemy.y + 15, 10);

	if ((button3_p() && talktimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		alarm[6] = 1;
	}
}

if (talked == 0.6 && endcon == 0) {
	talktimer++;

	if ((button3_p() && talktimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		if (ballooncon == 1) {
			msgsetloc(0, "I just need&FIVE FOODS^1, then&I can show them&my OMEGA-3!/%", "obj_orange_green_controller_slash_Step_0_gml_152_0");
			ballooncon = 0;
			balloonend = 1;

			with (obj_orange_enemy) {
				sparedsprite = spr_orange_mad;
				sparedsprite = spr_orange_mad;
			}
		} else if (ballooncon == 2) {
			msgsetloc(0, "Flavor-blasted,&Flavor-blessed&OMEGA-3!!!/%", "obj_orange_green_controller_slash_Step_0_gml_153_0");
			ballooncon = 0;
			balloonend = 1;
		} else if (ballooncon == 3) {
			msgsetloc(0, "Heh^1, obviously&you're not as&precise or&microscopic as&a real human!/%", "obj_orange_green_controller_slash_Step_0_gml_154_0");
			ballooncon = 4;
			balloonend = 0;
		} else if (ballooncon == 4) {
			msgsetloc(0, "Nice knowing you,&BULLIES!/%", "obj_orange_green_controller_slash_Step_0_gml_155_0");
			ballooncon = 0;
			balloonend = 1;
		} else if (ballooncon == 5) {
			msgsetloc(0, "Eat up^1, bullies!!/%", "obj_orange_green_controller_slash_Step_0_gml_157_0");
			ballooncon = 0;
			balloonend = 1;

			with (obj_orange_enemy) {
				idlesprite = spr_orange_mad;
				sparedsprite = spr_orange_mad;
			}
		} else if (ballooncon == 20) {
			msgsetloc(0, "..^1. heheh^1! Well,&go ahead and&try to keep up!&Green^1, FAST FOOD!/%", "obj_orange_green_controller_slash_Step_0_gml_159_0");
			ballooncon = 0;
			balloonend = 1;

			with (obj_orange_enemy) {
				sparedsprite = spr_orange_proud;
				sparedsprite = spr_orange_proud;
			}
		} else if (ballooncon == 21) {
			msgsetloc(0, "..^1. The more you eat,&the FASTER you get!&Haha^1! Try and keep up&NOW!/%", "obj_orange_green_controller_slash_Step_0_gml_160_0");
			ballooncon = 0;
			balloonend = 1;
		} else if (ballooncon == 22) {
			msgsetloc(0, "Green^1! Show them!&A sandwich has no&speed limit!!!/%", "obj_orange_green_controller_slash_Step_0_gml_161_0");
			ballooncon = 0;
			balloonend = 1;
		} else if (ballooncon == 23) {
			msgsetloc(0, "It's because you guys&aren't REAL humans!&Y..^1. you gave yourself&maximum stats and stuff!/%", "obj_orange_green_controller_slash_Step_0_gml_162_0");
			ballooncon = 24;
			balloonend = 0;

			with (obj_orange_enemy) {
				sparedsprite = spr_enemy_orange_idle_base;
				sparedsprite = spr_enemy_orange_idle_base;
			}
		} else if (ballooncon == 24) {
			msgsetloc(0, "Green^1, tell them&they're cheating!!!/%", "obj_orange_green_controller_slash_Step_0_gml_163_0");
			ballooncon = 25;
			balloonend = 0;
		} else if (ballooncon == 25) {
			msgsetloc(0, "GREEN!!!/%", "obj_orange_green_controller_slash_Step_0_gml_164_0");
			ballooncon = 0;
			balloonend = 1;

			with (obj_green_enemy) {
				idlesprite = spr_green_guilty;
				sparedsprite = spr_green_guilty;
			}

			with (obj_orange_enemy) {
				sparedsprite = spr_orange_mad;
				sparedsprite = spr_orange_mad;
			}
		}

		talked = 0.7;

		if (ralseitalks == 1 && instance_exists(obj_heroralsei)) {
			global.typer = 74;
			scr_heroblcon("ralsei");
			scr_guardpeek(obj_heroralsei);
		} else if (susietalks == 1 && instance_exists(obj_herosusie)) {
			global.typer = 75;
			scr_heroblcon("susie");
			scr_guardpeek(obj_herosusie);
		} else {
			global.typer = 50;
			scr_enemyblcon(obj_orange_enemy.x - 44, obj_orange_enemy.y + 15, 10);
		}

		myblcon.depth = depth - 100;
		ralseitalks = 0;
		susietalks = 0;
		alarm[6] = 1;
	}
}

if (talked == 1 && scr_isphase("enemytalk") && !i_ex(obj_writer) && endcon == 0) {
	with (obj_green_enemy) {
		idlesprite = spr_green_together;
		sparedsprite = spr_green_together;
	}

	with (obj_orange_enemy) {
		idlesprite = spr_enemy_orange_idle_base;
		sparedsprite = spr_enemy_orange_idle_base;
	}

	global.mnfight = 1.5;
}

if (global.mnfight == 1.5 && endcon == 0) {
	if (i_ex(obj_green_enemy) && global.monsterhp[obj_green_enemy.myself] < (global.monstermaxhp[obj_green_enemy.myself] * 0.7) && healing_egg_con == 0)
		healing_egg_con = 1;
	else if (i_ex(obj_orange_enemy) && global.monsterhp[obj_orange_enemy.myself] < (global.monstermaxhp[obj_orange_enemy.myself] * 0.7) && healing_egg_con == 0 && global.monsterhp[obj_orange_enemy.myself] < global.monsterhp[obj_green_enemy.myself])
		healing_egg_con = 2;
	else if (!instance_exists(obj_growtangle) && healing_egg_con == 0)
		instance_create(__view_get(e__VW.XView, 0) + 320, __view_get(e__VW.YView, 0) + 170, obj_growtangle);

	with (obj_growtangle)
		maxxscale = 1.5;

	if (powerup == 4) {
		with (obj_growtangle)
			maxxscale = 2;
	}

	if (!instance_exists(obj_moveheart) && healing_egg_con == 0)
		scr_moveheart();

	scr_turntimer(90);
	global.mnfight = 2;
	ballooncon = -1;
}

if (scr_isphase("bullets") && attacked == 0 && endcon == 0) {
	rtimer++;

	if (rtimer == 7) {
		attackturn++;

		if (attackturn == 2)
			attackturn = 0;

		with (obj_orange_enemy)
			show_omelet_ring = false;

		if ((i_ex(obj_orange_enemy) && obj_orange_enemy.uppercut_life < 1) || healing_egg_con != 0) {
		} else {
			with (obj_orange_enemy) {
				x -= 74;
				y -= 64;
				scr_move_to_point_over_time(obj_growtangle.x - 66, obj_growtangle.y + 28, 5);
				image_alpha = 1;
				sprite_index = spr_orange_punch_omelet;
				image_index = 0;
				image_speed = 0;
				state = 8;
			}
		}
	}

	if (rtimer == 12) {
		visible = false;

		with (obj_orange_enemy)
			punchomeletcount = 0;

		if (healing_egg_con == 0) {
			if (i_ex(obj_orange_enemy) && obj_orange_enemy.uppercut_life < 1) {
				__dc = instance_create(obj_orange_enemy.x, obj_orange_enemy.y, obj_dbulletcontroller);
				__dc.creator = obj_orange_enemy.myself;
				__dc.creatorid = obj_orange_enemy.id;
				__dc.target = obj_orange_enemy.mytarget;
				__dc.damage = global.monsterat[obj_orange_enemy.myself] * 5;
				__dc.type = 314;
				__dc.difficulty = 8;

				with (obj_orange_enemy)
					uppercut_life = 5;

				scr_turntimer(360);
			} else {
				__dc = instance_create(x, y, obj_dbulletcontroller);
				__dc.creator = obj_green_enemy.myself;
				__dc.creatorid = obj_green_enemy.id;
				__dc.target = obj_green_enemy.mytarget;
				__dc.damage = global.monsterat[obj_green_enemy.myself] * 5;
				__dc.type = 131;
				scr_turntimer(270);
			}
		}

		attacked = 1;
		talked = 0;
		balloonend = 0;
		ballooncon = -1;
		rtimer = 0;
	}
}

if (global.mnfight == 2 && global.turntimer <= 1 && endcon == 0) {
	if (setbattlemsg == false) {
		with (obj_dmgwriter) {
			if (typeb == 1) {
				killamount = 1;
				killtimer = 35;
			}
		}

		global.typer = 6;
		global.fc = 0;

		if (obj_orange_enemy.uppercut_life == uppercut_life_previous)
			have_catched_all_food_each_turn++;
		else
			have_catched_all_food_each_turn = 0;

		if (have_catched_all_food_each_turn == 1)
			heroes_shake = 1;
		else if (have_catched_all_food_each_turn == 2)
			heroes_shake = 2;
		else if (have_catched_all_food_each_turn >= 3)
			heroes_shake = 3;
		else
			heroes_shake = 0;

		rr = choose(0, 1, 2);

		if (heroes_shake > 0) {
			if (still_battlemsg == 0) {
				global.battlemsg[0] = stringsetloc("* It's getting very hard to stay still!", "obj_orange_green_controller_slash_Step_0_gml_295_0");
				still_battlemsg = 1;
			}
		} else if (i_ex(obj_orange_enemy) && obj_orange_enemy.uppercut_life <= 0) {
			if (rr == 0)
				global.battlemsg[0] = stringsetloc("* ORANGE has acquired all yummies!", "obj_orange_green_controller_slash_Step_0_gml_301_0");

			if (rr == 1)
				global.battlemsg[0] = stringsetloc("* ORANGE's power has gone from OMEGA-1 to OMEGA-3! ", "obj_orange_green_controller_slash_Step_0_gml_302_0");

			if (rr == 2)
				global.battlemsg[0] = stringsetloc("* ORANGE's gloves are bursting with limited time flavors!", "obj_orange_green_controller_slash_Step_0_gml_303_0");
		} else if (irandom(100) < 3) {
			global.battlemsg[0] = stringsetloc("* Smells like flowers.", "obj_orange_green_controller_slash_Step_0_gml_307_0");
		} else {
			if (rr == 0)
				global.battlemsg[0] = stringsetloc("* Green waves at Susie^1. Susie waves back^1. Green waves again^1. Ralsei waves back.", "obj_orange_green_controller_slash_Step_0_gml_310_0");

			if (rr == 1)
				global.battlemsg[0] = stringsetloc("* Ralsei makes heart hands at Green!&* Green gives a thumbs up!&* Ralsei changes to a thumbs up!", "obj_orange_green_controller_slash_Step_0_gml_311_0");

			if (rr == 2)
				global.battlemsg[0] = stringsetloc("* Susie shows off her apron from the cooking game!&* Green claps pleasantly!", "obj_orange_green_controller_slash_Step_0_gml_312_0");
		}

		setbattlemsg = true;

		with (obj_orange_enemy) {
			obj_orange_enemy.x = xstart;
			obj_orange_enemy.y = ystart;
			state = 0;
			show_uppercut_life = false;
		}

		with (obj_omelet_marker)
			instance_destroy();

		with (obj_regularbullet)
			instance_destroy();

		with (obj_bullet_healing)
			instance_destroy();

		with (obj_orange_enemy)
			show_omelet_ring = true;

		if (global.mercymod[obj_orange_enemy.myself] >= 100 || global.mercymod[obj_green_enemy.myself] >= 100) {
			endcon = 1;

			with (obj_orange_enemy)
				show_omelet_ring = false;

			with (obj_dmgwriter) {
				if (delaytimer >= 1)
					killactive = 1;
			}

			for (i = 0; i < 3; i++) {
				if (global.hp[i + 1] <= 0) {
					var _hltarget = global.char[i];
					var _curhp = global.hp[_hltarget];
					var _healpower;

					if (_curhp <= 0)
						_healpower = -_curhp + 5;
					else
						_healpower = 1;

					scr_heal(i, _healpower);

					with (global.charinstance[i]) {
						ha = instance_create(x, y, obj_healanim);
						ha.target = id;
						dmgwr = scr_dmgwriter_selfchar();

						with (dmgwr) {
							delay = 8;
							type = 3;
							damage = _healpower;
						}

						if (global.hp[global.char[myself]] >= global.maxhp[global.char[myself]]) {
							with (dmgwr)
								specialmessage = 3;
						}

						tu += 1;
					}
				}
			}

			for (i = 0; i < 3; i++) {
				with (global.charinstance[i])
					tu--;
			}
		}

		if (obj_orange_enemy.uppercut_life < uppercut_life_previous) {
		}
	}
}

if (endcon == 1) {
	endtimer++;

	if (endtimer == 1) {
		with (obj_orange_enemy) {
			state = 8;
			sprite_index = spr_orange_mad;
			image_index = 0;
			image_speed = 0;
			mus_volume(global.batmusic[1], 1, 60);
		}

		with (obj_orange_enemy)
			show_omelet_ring = false;

		if (condescendending)
			msgsetloc(0, "That's IT!!&Enough SINGLING&ME OUT!!!/%", "obj_orange_green_controller_slash_Step_0_gml_398_0");

		if (admireending)
			msgsetloc(0, "Alright^1, ALRIGHT!!&If chu think&Green's cooking's&so HOT.../%", "obj_orange_green_controller_slash_Step_0_gml_399_0");

		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
	}

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		if (condescendending)
			msgsetloc(0, "Chu wanna catch&THESE HANDS!?&Then catch...&MY OMEGA!!!/%", "obj_orange_green_controller_slash_Step_0_gml_409_0");

		if (admireending)
			msgsetloc(0, "Why don't you&taste their&OMEGA!?!?/%", "obj_orange_green_controller_slash_Step_0_gml_410_0");

		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 2;
		endtimer = 0;
	}
}

if (endcon == 2) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 2.5;
		endtimer = 0;
	}
}

if (endcon == 2.5) {
	endtimer++;

	if (endtimer == 1) {
		if (!instance_exists(obj_growtangle))
			instance_create(__view_get(e__VW.XView, 0) + 320, __view_get(e__VW.YView, 0) + 170, obj_growtangle);

		if (!instance_exists(obj_moveheart))
			scr_moveheart();

		scr_turntimer(90);
		global.mnfight = 2;
	}

	if (endtimer == 12) {
		with (obj_orange_enemy)
			state = 0;

		if (condescendending && i_ex(obj_orange_enemy)) {
			__dc = instance_create(obj_orange_enemy.x, obj_orange_enemy.y, obj_dbulletcontroller);
			__dc.creator = obj_orange_enemy.myself;
			__dc.creatorid = obj_orange_enemy.id;
			__dc.target = obj_orange_enemy.mytarget;
			__dc.type = 132;
			scr_turntimer(300);
		}

		if (admireending && i_ex(obj_green_enemy)) {
			__dc = instance_create(x, y, obj_dbulletcontroller);
			__dc.creator = obj_green_enemy.myself;
			__dc.creatorid = obj_green_enemy.id;
			__dc.target = obj_green_enemy.mytarget;
			__dc.damage = global.monsterat[obj_green_enemy.myself] * 5;
			__dc.type = 307;
			__dc.damage = 92;
			__dc.target = 4;
			scr_turntimer(500);
		}

		endcon = 3;
		endtimer = 0;
	}
}

if (endcon == 3) {
	global.turntimer -= 1;

	if (global.turntimer <= 0) {
		mus_volume(global.batmusic[1], 0, 60);

		with (obj_bulletparent)
			instance_destroy();

		with (obj_bulletgenparent)
			instance_destroy();

		with (obj_darkener)
			darken = 0;

		with (obj_heart) {
			instance_create(x, y, obj_returnheart);
			instance_destroy();
		}

		endcon = 3.5;
		endtimer = 0;

		if (admireending && i_ex(obj_green_enemy)) {
			endcon = 3.1;
			endtimer = 0;
		}
	}
}

if (endcon == 3.1 && !i_ex(obj_growtangle)) {
	endtimer++;

	if (endtimer == 60) {
		star = 1;

		if (global.hp[2] < 1) {
			scr_healitemspell(abs(global.hp[2]) + 1);
			global.hp[2] = 1;
		}

		scr_battle_sprite_set("susie", spr_susie_walk_back_arm, 0, false);
		msgsetloc(0, "Damn, awesome&attack, Green./%", "obj_orange_green_controller_slash_Step_0_gml_532_0");
		global.typer = 75;
		scr_heroblcon("susie");
		myblcon.depth = depth - 100;
		endcon = 3.2;
		endtimer = 0;
	}
}

if (endcon == 3.2) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		star = 2;

		if (global.hp[3] < 1) {
			scr_healitemspell(abs(global.hp[3]) + 1);
			global.hp[3] = 1;
		}

		with (obj_writer)
			instance_destroy();

		scr_battle_sprite_set("ralsei", spr_ralsei_battle_happy, 0, false);
		msgsetloc(0, "Yeah, that&attack was&so cool!/%", "obj_orange_green_controller_slash_Step_0_gml_554_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 3.3;
		endtimer = 0;
	}
}

if (endcon == 3.3) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 3.4;
		endtimer = 59;
	}
}

if (endcon == 3.4) {
	endtimer++;

	if (endtimer == 60) {
		with (obj_orange_enemy)
			scr_move_to_point_over_time(camerax() + 380, cameray() + 160, 5);

		with (obj_orange_enemy) {
			state = 8;
			sprite_index = spr_orange_mad;
			x -= 15;
			image_index = 0;
			image_speed = 0;
		}
	}

	if (endtimer == 70) {
		with (obj_orange_enemy) {
			vspeed = -16;
			gravity = 3;
		}
	}

	if (i_ex(obj_orange_enemy) && (obj_orange_enemy.y + obj_orange_enemy.vspeed) > (cameray() + 160)) {
		with (obj_orange_enemy) {
			y = cameray() + 160;
			vspeed = 0;
			gravity = 0;
		}
	}

	if (endtimer == 85) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "I guess...&no one thought&MY attacks were&cool?/%", "obj_orange_green_controller_slash_Step_0_gml_592_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 3.41;
		endtimer = 0;
	}
}

if (endcon == 3.41) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 5;
		endtimer = 0;
	}
}

if (endcon == 3.5 && !i_ex(obj_growtangle)) {
	endtimer++;

	if (endtimer == 60) {
		with (obj_orange_enemy)
			scr_move_to_point_over_time(camerax() + 380, cameray() + 160, 5);

		with (obj_orange_enemy) {
			state = 8;
			sprite_index = spr_orange_mad;
			x -= 15;
			image_index = 0;
			image_speed = 0;
		}
	}

	if (endtimer == 70) {
		with (obj_orange_enemy) {
			vspeed = -16;
			gravity = 3;
		}
	}

	if (i_ex(obj_orange_enemy) && (obj_orange_enemy.y + obj_orange_enemy.vspeed) > (cameray() + 160)) {
		with (obj_orange_enemy) {
			y = cameray() + 160;
			vspeed = 0;
			gravity = 0;
		}
	}

	if (endtimer == 85) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "Ha^1? What'd chu&think of that!?/%", "obj_orange_green_controller_slash_Step_0_gml_509_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 4;
		endtimer = 0;
	}
}

if (endcon == 4) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 5;
		endtimer = 0;
	}
}

if (endcon == 5) {
	endtimer++;

	if (endtimer == 1) {
		with (obj_green_enemy)
			scr_move_to_point_over_time(camerax() + 414, cameray() + 95, 20);

		snd_play(snd_slidewhistle);

		with (obj_green_enemy) {
			state = 8;
			sprite_index = spr_green_laurel;
			image_index = 0;
			image_speed = 0;
		}
	}

	if (endtimer == 60) {
		with (obj_green_enemy) {
			state = 8;
			sprite_index = spr_green_hold;
			image_index = 0;
			image_speed = 0;
			snd_play(snd_item);
		}

		laurel = instance_create(obj_orange_enemy.x + 12, obj_orange_enemy.y - 52, obj_marker);
		laurel.sprite_index = spr_laurel;
		laurel.image_xscale = 2;
		laurel.image_yscale = 2;
	}

	if (endtimer == 90) {
		with (obj_writer)
			instance_destroy();

		if (admireending && i_ex(obj_green_enemy))
			msgsetloc(0, "Green...?&Green^1, you&thought they&were cool!?/%", "obj_orange_green_controller_slash_Step_0_gml_696_0");
		else
			msgsetloc(0, "Green...?&Green^1, you&thought it&was cool?/%", "obj_orange_green_controller_slash_Step_0_gml_565_0");

		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 44, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 6;
		endtimer = 0;
	}
}

if (endcon == 6) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 7;
		endtimer = 0;
	}
}

if (endcon == 7) {
	endtimer++;

	if (endtimer == 1)
		global.currentsong[0] = snd_init("tvromance.ogg");

	if (endtimer == 41) {
		star = 1;

		if (global.hp[2] < 1) {
			scr_healitemspell(abs(global.hp[2]) + 1);
			global.hp[2] = 1;
		}

		scr_battle_sprite_set("susie", spr_susie_walk_back_arm, 0, false);
		msgsetloc(0, "Heh^1. Even I&gotta admit&they were&badass^1, too./%", "obj_orange_green_controller_slash_Step_0_gml_598_0");
		global.typer = 75;
		scr_heroblcon("susie");
		myblcon.depth = depth - 100;
		endcon = 8;
		endtimer = 0;
	}
}

if (endcon == 8) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		star = 2;

		if (global.hp[3] < 1) {
			scr_healitemspell(abs(global.hp[3]) + 1);
			global.hp[3] = 1;
		}

		with (obj_writer)
			instance_destroy();

		scr_battle_sprite_set("ralsei", spr_ralsei_battle_happy, 0, false);
		msgsetloc(0, "Me too^1! I'd also&say it's bad!/%", "obj_orange_green_controller_slash_Step_0_gml_622_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 9;
		endtimer = 0;
	}
}

if (endcon == 9) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "Um^1, in the...&erm^1, \"ass\" way,&of course!/%", "obj_orange_green_controller_slash_Step_0_gml_638_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 10;
		endtimer = 0;
	}
}

if (endcon == 10) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		with (obj_orange_enemy)
			sprite_index = spr_orange_notsmile;

		msgsetloc(0, ".../%", "obj_orange_green_controller_slash_Step_0_gml_656_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 11;
		endtimer = 0;
	}
}

if (endcon == 11) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		with (obj_heroralsei)
			scr_shakeobj();

		scr_battle_sprite_set("ralsei", spr_ralsei_shocked_right_landed, 0, true);
		msgsetloc(0, "Uh^1, no^1, I mean&in the.../%", "obj_orange_green_controller_slash_Step_0_gml_675_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 13;
		endtimer = 0;
	}
}

if (endcon == 13) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		endcon = 14;
		endtimer = 0;
	}
}

if (endcon == 14) {
	endtimer++;

	if (endtimer == 1) {
		if (i_ex(obj_orange_enemy)) {
			trophy1 = instance_create(obj_orange_enemy.x - 30, obj_orange_enemy.y + 20, obj_marker);
			trophy1.sprite_index = spr_orange_trophy;
			trophy1.image_xscale = 2;
			trophy1.image_yscale = 2;
			trophy1.image_index = 0;
			trophy1.image_alpha = 0;

			with (trophy1)
				scr_lerpvar("image_alpha", 0, 1, 10, "in");
		}

		snd_play(snd_ghostappear);
	}

	if (endtimer == 61) {
		audience_sfx[0] = snd_init("berdly_audience.ogg");
		audience_sfx[1] = mus_loop_ext(audience_sfx[0], 1, 1);
		msgsetloc(0, "Really...^1? Y-You're&not condescending&me!^1? You're...&you're admiring ME!?/%", "obj_orange_green_controller_slash_Step_0_gml_717_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 15;
		endtimer = 0;
	}
}

if (endcon == 15) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "Yeah./%", "obj_orange_green_controller_slash_Step_0_gml_733_0");
		global.typer = 75;
		scr_heroblcon("susie");
		myblcon.depth = depth - 100;
		endcon = 16;
		endtimer = 0;
	}
}

if (endcon == 16) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		scr_battle_sprite_reset("ralsei");
		msgsetloc(0, "Orange^1, your&punch packed&a real kick!/%", "obj_orange_green_controller_slash_Step_0_gml_750_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 17;
		endtimer = 0;
	}
}

if (endcon == 17) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "Even if you^1, um,&do lack toes.../%", "obj_orange_green_controller_slash_Step_0_gml_766_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 18;
		endtimer = 0;
	}
}

if (endcon == 18) {
	endtimer++;

	if (i_ex(obj_writer) && obj_writer.reachedend) {
		with (obj_orange_enemy)
			sprite_index = spr_orange_surprised;
	}

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_orange_enemy)
			sprite_index = spr_orange_surprised;

		with (obj_writer)
			instance_destroy();

		endcon = 19;
		endtimer = 0;
	}
}

if (endcon == 19) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		snd_free_all();

		with (trophy1)
			scr_lerpvar("image_alpha", 1, 0, 5, "in");

		msgsetloc(0, "L..^1. lactose!?/%", "obj_orange_green_controller_slash_Step_0_gml_795_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 20;
		endtimer = 0;
	}
}

if (endcon == 20) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "Huh?/%", "obj_orange_green_controller_slash_Step_0_gml_811_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		scr_battle_sprite_set("ralsei", spr_ralsei_hurt, 0, false);

		with (obj_heroralsei)
			instance_create(0, 0, obj_shake);

		endcon = 21;
		endtimer = 0;
	}
}

if (endcon == 21) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "YOU'RE STILL&TALKING ABOUT&CHEESE!?/%", "obj_orange_green_controller_slash_Step_0_gml_830_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;

		with (obj_orange_enemy) {
			sprite_index = spr_orange_cry;
			image_index = 0;
			image_speed = 0.16666666666666666;
		}

		endcon = 22;
		endtimer = 0;
	}
}

if (endcon == 22) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "I mean^1, um.../%", "obj_orange_green_controller_slash_Step_0_gml_853_0");
		global.typer = 74;
		scr_heroblcon("ralsei");
		myblcon.depth = depth - 100;
		endcon = 23;
		endtimer = 0;
	}
}

if (endcon == 23) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		msgsetloc(0, "I THOUGHT YOU WERE&DONE BULLYING ME!!!/%", "obj_orange_green_controller_slash_Step_0_gml_869_0");
		global.typer = 50;
		scr_enemyblcon(obj_orange_enemy.x - 20, obj_orange_enemy.y + 15, 10);
		myblcon.depth = depth - 100;
		endcon = 24;
		endtimer = 0;
	}
}

if (endcon == 24) {
	endtimer++;

	if ((button3_p() && endtimer > 15) || !i_ex(obj_writer)) {
		with (obj_writer)
			instance_destroy();

		with (obj_orange_enemy) {
			snd_play(snd_escaped);
			sprite_index = spr_orange_cry_r;
			hspeed = 10;
			image_speed = 0.5;
			depth = -999998;
		}

		with (laurel) {
			hspeed = 10;
			depth = -999999;
		}

		endcon = 25;
		endtimer = 0;
	}
}

if (endcon == 25) {
	endtimer++;

	if (endtimer == 90) {
		with (obj_green_enemy) {
			state = 8;
			sprite_index = spr_enemy_green_wave_akward;
			image_index = 0;
			image_speed = 0.16666666666666666;
		}
	}

	if (endtimer == 120) {
		with (obj_green_enemy)
			hspeed = 4.5;

		snd_play_x(snd_escaped, 1, 0.7);
	}

	if (endtimer == 180)
		scr_wincombat();
}

if (global.myfight != 3 && endcon == 0) {
	if (heroes_shake == 1) {
		with (obj_heroparent)
			x = (xstart - 1) + irandom(2);
	}

	if (heroes_shake == 2) {
		with (obj_heroparent)
			x = (xstart - 2) + irandom(4);
	}

	if (heroes_shake == 3) {
		with (obj_heroparent)
			x = (xstart - 3) + irandom(6);
	}
}

if (healing_egg_con == 1) {
	with (obj_writer)
		instance_destroy();

	msgsetloc(0, "* GREEN cast HEALING EGG on self!/%", "obj_orange_green_controller_slash_Step_0_gml_966_0");
	healing_egg_con = 10;
	inst = instance_create(obj_green_enemy.x, obj_green_enemy.y, obj_green_egg_heal);
	inst.target_enemy = "green";
}

if (healing_egg_con == 2) {
	with (obj_writer)
		instance_destroy();

	msgsetloc(0, "* GREEN cast HEALING EGG on ORANGE!/%", "obj_orange_green_controller_slash_Step_0_gml_976_0");
	healing_egg_con = 10;
	inst = instance_create(obj_green_enemy.x, obj_green_enemy.y, obj_green_egg_heal);
	inst.target_enemy = "orange";
}

if (healing_egg_con == 10) {
	global.turntimer = 999;
	healing_egg_timer++;

	if (healing_egg_timer > 5 && !instance_exists(obj_writer) && !i_ex(obj_healing_egg)) {
		healing_egg_con = 11;
		healing_egg_timer = 0;
		global.turntimer = -10;
		global.fc = 0;
	}
}

if (healing_egg_con == 11) {
	healing_egg_timer++;

	if (healing_egg_timer > 5) {
		healing_egg_con = 0;
		healing_egg_timer = 0;
	}
}
