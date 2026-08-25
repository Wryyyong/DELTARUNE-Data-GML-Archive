if (acting == 101 || acting == 103 || acting == 103.11 || acting == 103.21 || acting == 103.31) {
	d_rectangle_color(camerax() + 240, cameray() + 290, (camerax() + 240 + 204) - (acttimer * 1), cameray() + 300, 16776960, 16776960, 16776960, 16776960, 0);
	draw_sprite_ext(spr_poppup_hourglass, 0, camerax() + 240, cameray() + 295, 2, 2, 0, c_white, image_alpha);
}

if (talkanimcon == 0.5) {
	talkanimtimer++;

	if (talkanimtimer == 1)
		instance_create(x + 40, y - 4, obj_kawkaw_heart);

	if (talkanimtimer == 2) {
		for (var i = 0; i < instance_number(obj_kawkaw_enemy); i++) {
			enemy[i] = instance_find(obj_kawkaw_enemy, i);

			if (enemy[i].talkanimcon == 1)
				talkanimcon = 2;
		}

		talkanimtimer = 0;

		if (talkanimcon != 2)
			talkanimcon = 1;
	}
}

if (talkanimcon == 1 || talkanimcon == 2) {
	talkanimtimer++;

	if (talkanimtimer == 1) {
		snd_stop(leaf_dodge);
		snd_play(leaf_dodge, 2, 0.7);
		snd_play(leaf_dodge, 2, 0.7);
	}

	if (talkanimtimer < 10)
		draw_monster_body_part(spr_kakaw_dig, talkanimtimer / 2, x, y);

	if (talkanimtimer == 10) {
		image_xscale = -2;
		x = obj_scarecrow_enemy.x + 18 + 15;
		y = obj_scarecrow_enemy.y + 56;

		if (talkanimcon == 2) {
			image_xscale = 2;
			x = (obj_scarecrow_enemy.x + 108) - 32;
			y = obj_scarecrow_enemy.y + 56;
		}
	}

	if (talkanimtimer > 10 && talkanimtimer < 20)
		draw_monster_body_part(spr_kakaw_dig, 5 - ((talkanimtimer - 10) / 2), x, y);

	if (talkanimtimer == 20) {
		snd_stop(snd_bird_happy_1);
		snd_play(snd_bird_happy_1);

		if (image_xscale == -2)
			instance_create(x - 40, y - 4, obj_kawkaw_heart);

		if (image_xscale == 2)
			instance_create(x + 40, y - 4, obj_kawkaw_heart);
	}

	if (talkanimtimer >= 20)
		draw_monster_body_part(spr_kakaw_bobhead, talkanimtimer / 3, x, y);

	if (talkanimtimer >= 50 && talkanimcon == 1) {
		talkanimcon = 2.5;
		talkanimtimer = 0;
	}

	exit;
}

if (talkanimcon == 2.5) {
	talkanimtimer++;
	draw_monster_body_part(spr_kakaw_bobhead, talkanimtimer / 3, x, y);

	with (obj_scarecrow_enemy) {
		msgsetloc(0, "Ack^1! Get away you&stupid dog!/%", "obj_kawkaw_enemy_slash_Draw_0_gml_74_0");
		scr_enemyblcon(x + 6, y + 20, 10);
		state = 10;
		state10timer = 0;
	}

	talkanimcon = 2.6;
	exit;
}

if (talkanimcon == 2.6) {
	talkanimtimer++;
	draw_monster_body_part(spr_kakaw_bobhead, talkanimtimer / 3, x, y);

	if (button1_p()) {
	}

	if (talkanimtimer >= 50) {
		with (obj_kawkaw_enemy) {
			image_xscale = 2;
			x = xstart;
			y = ystart;
			talkanimtimer = 0;
			talkanimcon = 0;

			with (obj_scarecrow_enemy)
				state = 0;

			with (obj_writer)
				instance_destroy();

			with (obj_battleblcon)
				instance_destroy();

			global.mnfight = 1.5;
		}
	}

	exit;
}

if (talkanimcon == 3) {
	talkanimtimer++;
	draw_monster_body_part(spr_kawakaw_happy, 1, x, y);

	if (talkanimtimer == 1)
		snd_play(choose(snd_bird_happy_1, snd_bird_happy_2));

	if (talkanimtimer == 1 || talkanimtimer == 26)
		instance_create(x + 38, y - 4, obj_kawkaw_heart);

	if (talkanimtimer == 45) {
		talkanimtimer = 0;
		talkanimcon = 0;
		global.mnfight = 1.5;
	}

	exit;
}

if (talkanimcon == 4) {
	talkanimtimer++;

	if (talkanimtimer == 1) {
		x -= 3;
		snd_play_x(motor_upper_quick, 0.7, 1.5);
	}

	if (talkanimtimer == 2)
		x += 5;

	if (talkanimtimer == 3)
		x -= 4;

	if (talkanimtimer == 4)
		x += 3;

	if (talkanimtimer == 5)
		x -= 2;

	if (talkanimtimer == 6)
		x += 1;

	if (talkanimtimer == 7)
		x = xstart;

	if (talkanimtimer < 7)
		draw_monster_body_part(spr_kawkaw_hurt2, talkanimtimer / 2, x, y);

	if (talkanimtimer == 7) {
		snd_stop(snd_bird_licking_1);
		snd_stop(snd_bird_licking_2);
		snd_stop(snd_bird_licking_3);
		var a = choose(0, 1, 2);

		if (a == 0)
			snd_play(snd_bird_licking_1);

		if (a == 1)
			snd_play(snd_bird_licking_2);

		if (a == 2)
			snd_play(snd_bird_licking_3);
	}

	if (talkanimtimer >= 7 && talkanimtimer <= 45)
		draw_monster_body_part(spr_kakaw_tongue, talkanimtimer / 2, x, y);

	if (talkanimtimer == 45) {
		talkanimtimer = 0;
		talkanimcon = 0;
		global.mnfight = 1.5;
	}

	exit;
}

if (hoop_act_con == 1) {
	if (hoop_act_timer < 14)
		hoop_act_timer++;

	if (hoop_act_timer == 1) {
		snd_play(leaf_dodge, 2, 0.7);
		snd_play(leaf_dodge, 2, 0.7);
	}

	if (hoop_act_timer >= 14) {
		hoop_act_con = 2;
		hoop_act_timer = 0;
	} else {
		draw_monster_body_part(spr_kakaw_dig, hoop_act_timer / 3, x, y);
	}

	exit;
}

if (hoop_act_con == 2) {
	hoop_act_timer++;

	if (hoop_act_timer == 1) {
		scr_battle_sprite_set("kris", spr_kakaw_circle, 1/3, 1);
		snd_play(snd_bump);

		with (obj_herokris)
			scr_shakeobj();
	}

	if (hoop_act_timer == 27) {
		snd_play(motor_upper_2, 1, 1.4);
		snd_play(motor_upper_2, 1, 1.4);
	}

	if (hoop_act_timer == 48) {
		scr_battle_sprite_set("kris", spr_kakaw_pet, 0.16666666666666666, 1);
		hoop_act_con = 4;
		hoop_act_timer = 0;
	}

	exit;
}

if (hoop_act_con == 3) {
	hoop_act_timer++;

	if (hoop_act_timer == 20)
		instance_create(obj_herokris.x + 60, obj_herokris.y + 30, obj_kawkaw_heart);

	if (hoop_act_timer >= 40)
		hoop_act_con = 4;

	exit;
}

if (hoop_act_con == 4) {
	hoop_act_timer++;

	if (hoop_act_timer == 1)
		scr_battle_sprite_set("kris", spr_kakaw_pet, 0.16666666666666666, 1);

	if (hoop_act_timer > 22) {
		instance_create(obj_herokris.x + 60, obj_herokris.y + 30, obj_kawkaw_heart);
		hoop_act_timer = 2;
	}

	exit;
}

if (hoop_act_con == 5) {
	hoop_act_timer++;

	if (hoop_act_timer > 20) {
		instance_create(obj_herokris.x + 60, obj_herokris.y + 30, obj_kawkaw_heart);
		hoop_act_timer = 0;
	}

	exit;
}

if (shoo_act_con == 0.1) {
	shoo_act_timer++;
	x -= callspeed;
	draw_monster_body_part(spr_kawakaw_happy, 1, x, y);

	if (shoo_act_timer == 4) {
		shoo_act_con = 0;
		shoo_act_timer = 0;
	}

	exit;
}

if (shoo_act_con == 0.2) {
	shoo_act_timer++;

	if (shoo_act_timer < 5)
		draw_monster_body_part(spr_kakaw_dig, shoo_act_timer / 2, x, y);

	if (shoo_act_timer >= 5) {
		x = xstart;
		y = ystart;
		draw_monster_body_part(spr_kakaw_dig, 5 - (shoo_act_timer / 2), x, y);
	}

	if (shoo_act_timer == 10) {
		shoo_act_con = 0.3;
		shoo_act_timer = 0;
	}

	exit;
}

if (shoo_act_con == 0.3) {
	shoo_act_timer++;
	x += (shoospeed * 10);

	if (x > xstart)
		x = xstart;

	siner += 0.16666666666666666;
	draw_monster_body_part(idlesprite, siner, x, y);
	draw_sprite_ext(spr_kakaw_eye, 0, x + 28, y + 28, tearsize, tearsize, image_angle, c_white, 1);

	if (shoo_act_timer == 4) {
		shoo_act_con = 0.35;
		shoo_act_timer = 0;
	}

	exit;
}

if (shoo_act_con == 0.35) {
	siner += 0.16666666666666666;
	draw_monster_body_part(idlesprite, siner, x, y);
	draw_sprite_ext(spr_kakaw_eye, 0, x + 28, y + 28, tearsize, tearsize, image_angle, c_white, 1);
	exit;
}

if (shoo_type == 0) {
	if (shoo_act_con == 1) {
		if (shoo_act_timer < 13)
			shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_play(leaf_dodge, 2, 0.7);
			snd_play(leaf_dodge, 2, 0.7);
		}

		if (shoo_act_timer >= 13 && !i_ex(obj_writer)) {
			shoo_act_con = 2;
			shoo_act_timer = 0;
		} else {
			draw_monster_body_part(spr_kakaw_dig, shoo_act_timer / 3, x, y);
			exit;
		}
	}

	if (shoo_act_con == 2)
		exit;

	if (shoo_act_con == 3) {
		if (shoo_act_timer < 13)
			shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_play(motor_upper_2, 1, 1.4);
			snd_play(motor_upper_2, 1, 1.4);
		}

		if (shoo_act_timer >= 13 && !i_ex(obj_writer)) {
			shoo_act_con = 4;
			shoo_act_timer = 0;
		} else {
			draw_monster_body_part(spr_kakaw_dig, (13 - shoo_act_timer) / 3, x, y);
			exit;
		}
	}

	if (shoo_act_con == 4) {
		scr_enemy_drawidle_generic(0.16666666666666666);
		exit;
	}

	if (shoo_act_con == 5) {
		shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_stop(snd_bird_licking_1);
			snd_stop(snd_bird_licking_2);
			snd_stop(snd_bird_licking_3);

			if (tonguecon == 0)
				snd_play(snd_bird_licking_1, 2, 0.7);

			if (tonguecon == 1)
				snd_play(snd_bird_licking_2, 2, 0.7);

			if (tonguecon == 2)
				snd_play(snd_bird_licking_3, 2, 0.7);

			tonguecon++;

			if (tonguecon == 2)
				tonguecon = 0;
		}

		if (shoo_act_timer >= 30 && !i_ex(obj_writer)) {
			shoo_act_con = 6;
			shoo_act_timer = 0;
		}

		if (shoo_act_timer < 30) {
			draw_monster_body_part(spr_kakaw_tongue, shoo_act_timer / 2, x, y);
			exit;
		}
	}
}

if (shoo_type == 1) {
	if (shoo_act_con == 1) {
		if (shoo_act_timer < 4)
			shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_stop(snd_bird_licking_1);
			snd_stop(snd_bird_licking_2);
			snd_stop(snd_bird_licking_3);
			snd_play(leaf_dodge, 2, 0.7);
			snd_play(leaf_dodge, 2, 0.7);
		}

		if (shoo_act_timer >= 3 && !i_ex(obj_writer)) {
			shoo_act_con = 2;
			shoo_act_timer = 0;
		} else {
			draw_monster_body_part(spr_kakaw_dig, shoo_act_timer, x, y);
			exit;
		}
	}

	if (shoo_act_con == 2)
		exit;

	if (shoo_act_con == 3) {
		if (shoo_act_timer < 4)
			shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_play(motor_upper_2, 1, 1.4);
			snd_play(motor_upper_2, 1, 1.4);
		}

		if (shoo_act_timer >= 4 && !i_ex(obj_writer)) {
			shoo_act_con = 4;
			shoo_act_timer = 0;
		} else {
			draw_monster_body_part(spr_kakaw_dig, 4 - shoo_act_timer, x, y);
			exit;
		}
	}

	if (shoo_act_con == 4) {
		scr_enemy_drawidle_generic(0.16666666666666666);
		exit;
	}

	if (shoo_act_con == 5) {
		shoo_act_timer++;

		if (shoo_act_timer == 1) {
			snd_stop(snd_bird_licking_1);
			snd_stop(snd_bird_licking_2);
			snd_stop(snd_bird_licking_3);

			if (tonguecon == 0)
				snd_play(snd_bird_licking_1, 2, 0.7);

			if (tonguecon == 1)
				snd_play(snd_bird_licking_2, 2, 0.7);

			if (tonguecon == 2)
				snd_play(snd_bird_licking_3, 2, 0.7);

			tonguecon++;

			if (tonguecon == 2)
				tonguecon = 0;
		}

		if (shoo_act_timer >= 8 && !i_ex(obj_writer)) {
			shoo_act_con = 6;
			shoo_act_timer = 0;
		}

		if (shoo_act_timer < 8) {
			draw_monster_body_part(spr_kakaw_tongue, shoo_act_timer, x, y);
			exit;
		}
	}
}

if (state == 3 && hurttimer == 29) {
	snd_stop(snd_bird_damage_1);
	snd_play(snd_bird_damage_1);
}

scr_enemy_drawhurt_generic();

if (custom_draw_example == 0) {
	scr_enemy_drawidle_generic(0.16666666666666666);
} else if (state == 0) {
	if (flash == 1)
		fsiner++;

	siner += 0.16666666666666666;

	if (global.mercymod[myself] >= global.mercymax[myself]) {
		draw_monster_body_part(sparedsprite, siner, x, y);
	} else {
		draw_monster_body_part(spr_diamondm_custom_body_example, 1, x + (sin(siner) * 2), y);
		draw_monster_body_part(spr_diamondm_custom_body_example, 0, x - (sin(siner) * 2), y + cos(siner));
	}
}

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;
