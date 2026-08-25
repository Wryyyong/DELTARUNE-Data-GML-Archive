function scr_endturn() {
	for (i = 0; i < 12; i += 1)
		global.item[i] = tempitem[i][global.charturn];

	for (i = 0; i < 12; i += 1) {
		for (j = 0; j < 3; j += 1)
			tempitem[i][j] = global.item[i];
	}

	moveswapped = 0;

	with (obj_writer)
		instance_destroy();

	with (obj_face)
		instance_destroy();

	with (obj_smallface)
		instance_destroy();

	for (i = 0; i < 3; i += 1) {
		if ((i == 0 && (global.chararmor1[1] == 38 || global.chararmor2[1] == 38) && global.faceaction[0] == 4) || (i == 1 && (global.chararmor1[2] == 38 || global.chararmor2[2] == 38) && global.faceaction[1] == 4) || (i == 2 && (global.chararmor1[3] == 38 || global.chararmor2[3] == 38) && global.faceaction[2] == 4)) {
			var healnum = round(global.maxhp[i + 1] * 0.16);
			global.charinstance[i].healnum = healnum;
			scr_heal(i, healnum);

			with (global.charinstance[i]) {
				ha = instance_create(x, y, obj_healanim);
				ha.target = id;
				dmgwr = scr_dmgwriter_selfchar();

				with (dmgwr) {
					delay = 8;
					type = 3;
				}

				if (global.hp[global.char[myself]] >= global.maxhp[global.char[myself]]) {
					with (dmgwr)
						specialmessage = 3;
				}

				dmgwr.damage = healnum;
				tu += 1;
			}
		}

		for (iii = 0; iii < 3; iii++) {
			with (global.charinstance[i])
				tu--;
		}
	}

	global.attacking = 0;

	for (i = 0; i < 3; i += 1) {
		global.monsterattackname[i] = " ";

		if (global.charauto[global.char[i]] == 1 && global.hp[global.char[i]] > 0) {
			if (global.monster[2] == 1)
				global.chartarget[i] = 2;

			if (global.monster[1] == 1)
				global.chartarget[i] = 1;

			if (global.monster[0] == 1)
				global.chartarget[i] = 0;
		}

		if (global.charaction[i] == 1)
			global.attacking = 1;
	}

	__noactors = 1;

	if (global.acting[0] == 1)
		__noactors = 0;

	for (__noactorsi = 0; __noactorsi < 3; __noactorsi++) {
		if (global.actingsingle[__noactorsi] == 1)
			__noactors = 0;
	}

	if (__noactors == 1) {
		scr_attackphase();
	} else {
		global.charturn = 3;
		global.myfight = 3;
		global.currentactingchar = 0;

		if (global.acting[0] == 0)
			scr_nextact();

		if (global.acting[0] == 1 && global.actingsimul[0] == 1)
			scr_act_simul();
	}

	with (obj_battlecontroller) {
		messagepriority = -1;
		attackpriority = -1;
	}
}
