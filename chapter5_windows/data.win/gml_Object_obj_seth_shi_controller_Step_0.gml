if (i_ex(obj_growtangle)) {
	scr_battle_sprite_reset("kris");
	scr_battle_sprite_reset("susie");
	scr_battle_sprite_reset("ralsei");
}

if (con == 0) {
	global.typer = 50;
	msgsetloc(0, "It doesn't matter&if you can't&move.../%", "obj_seth_shi_controller_slash_Step_0_gml_11_0");
	scr_enemyblcon(x - 21, y + 38, 10);
	con = 0.1;
	global.charturn = 3;
}

if (con == 0.1 && !i_ex(obj_writer)) {
	global.typer = 50;
	msgsetloc(0, "It's all about&formation!/%", "obj_seth_shi_controller_slash_Step_0_gml_19_0");
	scr_enemyblcon(x - 21, y + 38, 10);
	con = 0.2;
}

if (con == 0.2 && !i_ex(obj_writer)) {
	global.typer = 50;
	msgsetloc(0, "We just&need to make&something...&you can't avoid!/%", "obj_seth_shi_controller_slash_Step_0_gml_26_0");
	scr_enemyblcon(x - 21, y + 38, 10);
	con = 0.3;
}

if (con == 0.3 && !i_ex(obj_writer)) {
	global.charturn = 0;
	con = 1;
}

if (con == 2) {
}

if (con == 3) {
	global.typer = 50;
	msgsetloc(0, "I... I.../%", "obj_seth_shi_controller_slash_Step_0_gml_54_0");
	scr_enemyblcon(x - 21, y + 38, 10);
	con = 3.05;
}

if (con == 3.05 && !i_ex(obj_writer)) {
	con = 3.1;

	with (aqua_marker) {
		snd_play(snd_jump, 1, 1);
		scr_jump_to_point((other.x + 80) - 147, other.y + 96, 10, 10);
	}
}

if (con == 3.1) {
	timer++;

	if (timer == 14) {
		timer = 0;
		con = 3.2;
		global.typer = 50;

		with (aqua_marker) {
			msgsetloc(0, "Seth! How about a&chaos, for luck./%", "obj_seth_shi_controller_slash_Step_0_gml_78_0");
			scr_enemyblcon(x - 21, y + 38, 10);
		}
	}
}

if (con == 3.2 && !i_ex(obj_writer)) {
	sprite_index = spr_seth_blush;
	image_speed = 0;
	scr_shakeobj();
	snd_play(snd_wing);
	global.typer = 50;
	msgsetloc(0, "Th... thanks,&Aqua!/%", "obj_seth_shi_controller_slash_Step_0_gml_90_0");
	scr_enemyblcon(x - 21, y + 38, 10);
	con = 3.3;
}

if (con == 3.3 && !i_ex(obj_writer)) {
	sprite_index = spr_seth_idle;
	image_index = 0;
	image_speed = 0.16666666666666666;
	con = 4;
	global.mnfight = 1.5;

	with (obj_scarecrow_enemy) {
		talked = 1;
		talktimer = 0;
		rtimer = 0;
	}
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
		with (aqua_marker) {
			sprite_index = spr_enemy_aqua_spin;
			hspeed = 14;
			image_speed = 1/3;
		}

		sprite_index = spr_seth_walk_right;
		hspeed = 14;
		snd_play(snd_escaped);
	}

	if (timer == 60) {
		with (aqua_marker)
			instance_destroy();

		instance_destroy();
	}
}

if (!i_ex(obj_attack_knifefan_manager)) {
	with (aqua_marker)
		visible = true;
}

if (myattackchoice == 0) {
	myattackchoice = 1;

	with (obj_scarecrow_enemy) {
		if (myself == 0)
			depth += 2;

		if (myself == 1)
			depth += 1;

		if (myself == 2)
			depth += 0;
	}
}

with (aqua_marker) {
	if (i_ex(obj_scarecrow_enemy) && obj_scarecrow_enemy.myself >= 1)
		depth = obj_scarecrow_enemy.depth + 1;
}
