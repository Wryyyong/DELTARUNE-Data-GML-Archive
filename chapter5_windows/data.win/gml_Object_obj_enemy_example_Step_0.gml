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

if (global.monster[myself] == 1) {
	if (global.mnfight == 2 && global.turntimer <= -15 && do_postturn) {
		msgset_add("Hello, i am&an example&text!", x, y);
		msgset_add("You can use&msgset_add&to add more!", x, y);
		msgset_add("It also accepts&complex functions.", x, y);
		trashy_balloon();
		talked = 1;
		talktimer = 0;
		rtimer = 0;
		global.mnfight = 1.25;
	}

	if (global.mnfight == 1.25) {
		if (talked == 1 && cantalk)
			scr_blconskip_boss(15);

		exit;
	}

	if (scr_isphase("enemytalk") && talked == 0) {
		scr_randomtarget();
		setbattlemsg = false;
		event_user(1);
		myattackpriority = 0;
		scr_attackpriority(myattackpriority - 1);

		if (!instance_exists(obj_darkener))
			instance_create(0, 0, obj_darkener);

		var message_balloon = "I'm a message.&I have been made&an example of./%";
		msgset_add(message_balloon, x - 20, y + 25, 10, 50);
		trashy_balloon();
	}

	if (talked == 1 && scr_isphase("enemytalk"))
		scr_blconskip_boss(15);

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
		rtimer++;

		if (rtimer == 12) {
			if (myattackchoice == 0) {
				global.monsterattackname[myself] = "SupportFire";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 313;
				scr_turntimer(300);
			}

			if (myattackchoice == 1) {
				global.monsterattackname[myself] = "OmegaBook";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 306;
				scr_turntimer(300);
			}

			if (myattackchoice == 2) {
				global.monsterattackname[myself] = "OmegaBookEx";
				dc = scr_bulletspawner(x, y, obj_dbulletcontroller);
				dc.type = 306;
				dc.omega_ex_mode = true;
				scr_turntimer(480);
			}

			turns++;
			attacked = 1;
		}
	}
}

if (global.myfight == 3) {
	xx = __view_get(e__VW.XView, 0);
	yy = __view_get(e__VW.YView, 0);

	if (acting == 1 && actcon == 0) {
		acting = 1.1;
		msgset(0, "* EXAMPLE - AT 0 DF 0&Tells you all sorts of things./%");
		scr_battletext_default();
	}

	if (acting == 1.1 && actcon == 0 && !i_ex(obj_writer)) {
		msgset_add_func(function() {
			actcon = 1;
			talked = 0;
		});
	}

	if (acting == 2 && actcon == 0) {
		acting = 2.2;
		scr_battle_sprite_actflash("kris");
		scr_battle_sprite_actflash("susie");
		scr_battle_sprite_actflash("ralsei");
		var seth_flattery1 = "Thank you,&very flattering./%";
		msgset_add(seth_flattery1, x, y);
		snd_play_x(snd_mercyadd, 0.8, 1.2);
		trashy_balloon();
	}

	if ((acting == 2.2 || acting == 1.1) && actcon == 0) {
		if (talked != -1)
			trashy_balloon_control();
	}

	if (actingsus == 1 && actconsus == 1) {
		scr_mercyadd(myself, 5);

		if (simultotal == 1) {
			var susiesim1 = stringset("* Susie swaps Ralsei and Seth's glasses...!^2 ... no real effect.");
			var susiesim2 = stringset("* Susie calls Seth a Berdly knockoff.^2 It was taken with pride!");
			var susiesim3 = stringset("* Susie calls Seth a bookworm.^2 It was taken with pride!");
			msgset(0, choose(susiesim1, susiesim2, susiesim3));
			scr_battletext_default();
			actconsus = 20;
		} else {
			var susiesim1 = stringset("* Susie calls Seth budget Berdly!");
			var susiesim2 = stringset("* Susie calls Seth purple! (nice)");
			var susiesim3 = stringset("* Susie calls Seth budget Ralsei!");
			msgset(0, choose(susiesim1, susiesim2, susiesim3));
			scr_simultext("susie");

			if (simulordersus == 0)
				actconsus = 20;
			else
				actconsus = 0;
		}
	}

	if (actingral == 1 && actconral == 1) {
		scr_mercyadd(myself, 5);

		if (simultotal == 1) {
			var ralseisim1 = stringset("* Ralsei listens to Seth's explanations with patience!");
			var ralseisim2 = stringset("* Ralsei shares his Manual with Seth!");
			var ralseisim3 = stringset("* Ralsei sniff's Seth's scent!");
			msgset(0, choose(ralseisim1, ralseisim2, ralseisim3));
			scr_battletext_default();
			actconral = 20;
		} else {
			var ralseisim1 = stringset("* Ralsei listens politely!");
			var ralseisim2 = stringset("* Ralsei shows his Manual!");
			var ralseisim3 = stringset("* Ralsei admires Seth's scent! (?)");
			msgset(0, choose(ralseisim1, ralseisim2, ralseisim3));
			scr_simultext("ralsei");

			if (simulorderral == 0)
				actconral = 20;
			else
				actconral = 0;
		}
	}

	if (actcon == 20 || actconsus == 20 || actconral == 20) {
		if (scr_terminate_writer()) {
			actconsus = -1;
			actconral = -1;
			actcon = 1;
		}
	}

	if (actcon == 1 && !instance_exists(obj_writer))
		scr_nextact();
}

if (state == 3)
	scr_enemy_hurt();
