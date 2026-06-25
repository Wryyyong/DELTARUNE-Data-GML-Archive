if (y < (cameray() - 20)) {
	vspeed = 16;

	if (target_enemy == "orange")
		x = obj_orange_enemy.x + 16;

	if (target_enemy == "green")
		x = obj_green_egg_heal.x + 24;

	con = 1;
}

if (con == 1) {
	timer++;

	if ((timer == 11 && target_enemy == "orange") || (timer == 18 && target_enemy == "green")) {
		if (target_enemy == "orange") {
			with (obj_orange_enemy)
				sprite_index = spr_enemy_orange_idle_base;

			instance_create(obj_orange_enemy.x, obj_orange_enemy.y + 0, obj_dmgwriter);
			healanim = instance_create(obj_orange_enemy.x, obj_orange_enemy.y, obj_healanim);
			healanim.target = obj_orange_enemy.id;
		}

		if (target_enemy == "green") {
			instance_create_depth(obj_green_egg_heal.x, obj_green_egg_heal.y + 30, depth - 100, obj_dmgwriter);
			healanim = instance_create(obj_green_egg_heal.x, obj_green_egg_heal.y, obj_healanim);
			healanim.target = obj_green_egg_heal.id;
		}

		scr_battletext_default();

		with (obj_dmgwriter) {
			delay = 4;
			specialmessage = 99;
			image_blend = c_lime;
			image_index = 2;
			image_speed = 0;
		}

		if (target_enemy == "orange") {
			with (obj_orange_enemy)
				global.monsterhp[myself] = global.monstermaxhp[myself];
		}

		if (target_enemy == "green") {
			with (obj_green_enemy)
				global.monsterhp[myself] = global.monstermaxhp[myself];
		}

		snd_play(snd_power);
		heal_lerp = 0;
		image_alpha = 0;
		instance_destroy();
	}
}

draw_self();
