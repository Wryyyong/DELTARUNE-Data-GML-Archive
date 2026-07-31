image_index = t / 2;

if (t >= 28) {
	with (obj_herosusie)
		visible = 1;

	instance_destroy();
}

if (i_ex(target)) {
	if (t == 10) {
		snd_play(snd_rudebuster_swing);
		blast = instance_create(x + 40, y + 30, obj_rudebuster_bolt);
		blast.caster = caster;
		blast.target = target;
		blast.damage = damage;
		blast.star = star;

		if (red == 1)
			blast.red = 1;

		if (i_ex(obj_yellow_enemy) && i_ex(obj_blue_enemy)) {
			if (global.chartarget[obj_herosusie.myself] == obj_blue_enemy.myself) {
				with (obj_yellow_enemy) {
					blockcon = 1;
					blocktimer = 0;
					hurtsprite = spr_yellow_block;
					x = obj_blue_enemy.x - 60;
					y = obj_blue_enemy.y;
					global.monsterx[myself] = x + 20;
					global.monstery[myself] = y + 70;
				}

				blast.target = 171;
				blast.star = obj_yellow_enemy.myself;
				global.chartarget[obj_herosusie.myself] = obj_yellow_enemy.myself;
			} else {
				with (obj_rudebuster_bolt)
					yellowbluecon = 1;
			}
		}
	}
}

t += 1;
