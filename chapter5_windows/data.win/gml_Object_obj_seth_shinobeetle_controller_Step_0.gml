if (con == 0) {
	global.typer = 50;
	msgsetloc(0, "I'll show you&how much my&tactics&have grown!/%", "obj_seth_shinobeetle_controller_slash_Step_0_gml_5_0");
	scr_enemyblcon(x + 29, y - 16, 13);
	con = 0.1;
	global.charturn = 3;
}

if (con == 0.1 && !i_ex(obj_writer)) {
	global.typer = 50;
	msgsetloc(0, "If their&weakness is&being alone,&I'll stick by&their side!/%", "obj_seth_shinobeetle_controller_slash_Step_0_gml_13_0");
	scr_enemyblcon(x + 29, y - 6, 13);
	con = 0.2;
}

if (con == 0.2 && !i_ex(obj_writer)) {
	con = 1;
	global.charturn = 0;
}

if (i_ex(obj_battlecontroller) && obj_battlecontroller.victory == 1 && con != 5) {
	con = 5;
	scr_shakeobj();
	sprite_index = spr_seth_panic;
	snd_play(snd_wing);
}

if (con == 5) {
	timer++;

	if (timer == 31) {
		sprite_index = spr_seth_walk_right;
		hspeed = 14;
		snd_play(snd_escaped);
	}

	if (timer == 90)
		instance_destroy();
}

if (scon == 1)
	scon = 1.5;

if (scon == 1.5) {
	global.typer = 50;
	global.turntimer = 999;

	with (obj_writer)
		instance_destroy();

	msgsetloc(0, "Drink this!&Powderful jelly!/%", "obj_seth_shinobeetle_controller_slash_Step_0_gml_51_0");
	scr_enemyblcon(x + 29, y - 16, 13);
	scon = 1.6;
}

if (scon == 1.6) {
	milktimer++;

	if (milktimer >= 60) {
		scon = 1.7;
		milktimer = 0;
	}
}

if (scon == 1.7) {
	with (obj_writer)
		instance_destroy();

	snd_play(snd_magicsprinkle);
	milk = scr_dark_marker(x - 300, cameray() + 140, spr_checkers_milk);

	with (milk) {
		image_speed = 0;
		image_xscale = 4;
		image_yscale = 4;
		image_alpha = 0;
	}

	milk.depth = depth - 1;
	milktimer = 0;
	scon = 2;
}

if (scon == 2) {
	with (milk) {
		image_xscale -= 0.2;
		image_yscale -= 0.2;
		image_alpha += 0.1;
	}

	milktimer += 1;

	if (milktimer >= 10) {
		scon = 3;
		milktimer = 0;

		with (milk)
			image_alpha = 1.4;
	}
}

if (scon == 3) {
	milktimer += 1;

	if (milktimer >= 25) {
		scon = 4;
		milktimer = 0;
	}
}

if (scon == 4) {
	with (milk) {
		hspeed += 2;
		image_alpha -= 0.1;
	}

	milktimer += 1;

	if (milktimer == 10) {
		with (obj_shinobeetle_enemy) {
			snd_play(snd_power);
			global.monsterhp[myself] = global.monstermaxhp[myself];
			healamt = instance_create(global.monsterx[myself], global.monstery[myself], obj_dmgwriter);

			with (healamt) {
				delay = 8;
				type = 3;
				damage = global.monstermaxhp[obj_shinobeetle_enemy.myself];
				specialmessage = 3;
			}

			hanim = instance_create(x, y, obj_healanim);
			hanim.target = id;
		}
	}

	if (milktimer >= 15) {
		with (milk)
			instance_destroy();

		scon = 5;
		milktimer = 0;
	}
}

if (scon == 5) {
	milktimer += 1;

	if (milktimer >= 30) {
		with (obj_writer)
			instance_destroy();

		scon = 6;
		msgsetloc(0, "* Shinobeetle's HP went up!/%", "obj_seth_shinobeetle_controller_slash_Step_0_gml_149_0");
		scr_battletext_default();
	}
}

if (scon == 6) {
	global.turntimer = 999;

	if (!instance_exists(obj_writer)) {
		global.fc = 0;
		scon = 7;
		milktimer = 0;
		global.turntimer = 5;
	}
}

if (scon == 7)
	scon = 0;
