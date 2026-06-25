with (obj_orange_enemy) {
	var collective_health_percent = ((global.hp[1] / global.maxhp[1]) + (global.hp[2] / global.maxhp[2]) + (global.hp[3] / global.maxhp[3])) / 3;
	damage = 35;

	if (collective_health_percent >= 0.5)
		damage = 55;

	if (collective_health_percent >= 0.8)
		damage = 70;

	if (global.inv < 0) {
		remdamage = damage;
		_temptarget = target;

		for (ti = 0; ti < 3; ti += 1) {
			global.inv = -1;
			target = ti;

			if (global.hp[global.char[ti]] > 0 && global.char[ti] != 0)
				scr_damage();
		}

		global.inv = global.invc * 40;
		target = _temptarget;
	}
}
