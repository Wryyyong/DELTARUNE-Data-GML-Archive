if (encountered == 0) {
	if (global.interact == 0 || global.interact == 4 || washit == 1) {
		encountered = 1;
		global.specialbattle = 0;
		global.flag[9] = 1;

		if (instance_exists(obj_dw_fcastle_ultradash))
			global.flag[9] = 2;

		if (global.encounterno == 230)
			global.flag[9] = 0;

		if (global.flag[9] == 1) {
			if (global.chapter == 5) {
				if (global.encounterno == 224 && (room == room_battletest || room == room_dw_pink_encounter))
					global.batmusic[0] = snd_init("pink.ogg");
				else if (global.encounterno == 225)
					global.batmusic[0] = snd_init("Flowerman_Arrangement.ogg");
				else if (global.encounterno == 221 && (room == room_battletest || room == room_dw_fcastle_green_orange_battle))
					global.batmusic[0] = snd_init("miniboss_new_section_idea_wip.ogg");
				else
					global.batmusic[0] = snd_init("rakuichi_buster_wip.ogg");
			} else if (global.encounterno != 62 && global.encounterno != 84) {
				global.batmusic[0] = snd_init("battle.ogg");
			}
		}

		alarm[5] = -300;
		vspeed = 0;
		global.interact = 1;
		con = 1;
	}
}
