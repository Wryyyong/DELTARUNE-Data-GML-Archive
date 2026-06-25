event_inherited();

if (hit || hp <= 0 || hp >= 900) {
	var __healAmount = 999;
	scr_healall(__healAmount);

	with (obj_plat_player) {
		tu = 0;
		myheight = 0;
		ha = instance_create(x, y, obj_healanim);
		ha.target = id;
		dmgwr = scr_dmgwriter_selfchar();

		with (dmgwr) {
			delay = 8;
			type = 3;
			damage = __healAmount;
		}

		if (global.hp[global.char[0]] >= global.maxhp[global.char[0]]) {
			with (dmgwr)
				specialmessage = 3;
		}

		tu += 1;
	}

	with (obj_plat_follower) {
		tu = 0;
		myheight = 0;
		ha = instance_create(x, y, obj_healanim);
		ha.target = id;
		dmgwr = scr_dmgwriter_selfchar();

		with (dmgwr) {
			delay = 8;
			type = 3;
			damage = __healAmount;
		}

		var char = (name == "susie") ? 1 : 2;

		if (global.hp[global.char[char]] >= global.maxhp[global.char[char]]) {
			with (dmgwr)
				specialmessage = 3;
		}

		tu += 1;
	}
}
