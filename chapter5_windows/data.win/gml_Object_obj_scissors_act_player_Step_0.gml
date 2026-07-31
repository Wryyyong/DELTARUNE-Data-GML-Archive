if (init == 0) {
	init = 1;

	if (valuecut)
		spd = 3;

	if (hypercut)
		spd = 4;
}

if (up_h()) {
	x += lengthdir_x(spd, direction);
	y += lengthdir_y(spd, direction);
	cuttimer++;

	if (cuttimer == 2)
		image_index = 0;

	if (cuttimer == 5) {
		linex2 = x;
		liney2 = y;
		inst = instance_create(linex1, liney1, obj_scissors_line);
		inst.image_xscale = spd * 5;
		inst.image_yscale = 2;
		inst.image_angle = point_direction(linex1, liney1, linex2, liney2);
		inst.image_blend = c_red;
		inst.count = linecount;
		inst.x2 = linex2;
		inst.y2 = liney2;
		line_array[linecount] = inst;
		linecount++;
		linex1 = x;
		liney1 = y;
		cuttimer = 0;
		image_index = 1;
		snd_play_x(snd_break1, 0.8, 1.1);
	}

	with (obj_scissors_act_controller)
		acttimerstart = true;
}

if (valuecut) {
	if (left_h())
		image_angle += 6;

	if (right_h())
		image_angle -= 6;
} else if (hypercut) {
	if (left_h())
		image_angle += 8;

	if (right_h())
		image_angle -= 8;
} else {
	if (left_h())
		image_angle += 4;

	if (right_h())
		image_angle -= 4;
}

direction = image_angle;

if (x < camerax() || x > (camerax() + camerawidth()) || y < cameray() || y > (cameray() + cameraheight())) {
	with (obj_scissors_act_controller)
		instance_destroy();

	with (obj_sheary_enemy)
		truancy = true;

	snd_play(snd_crowd_gasp);
}

if (haircutkris == false && i_ex(obj_herokris) && global.hp[1] > 0 && x > (obj_herokris.x + 0) && x < (obj_herokris.x + 40) && y > (obj_herokris.y + 5) && y < (obj_herokris.y + 70)) {
	haircutkris = true;
	snd_play(snd_bump);

	with (obj_herokris)
		hurt = 1;

	with (obj_marker) {
		if (sprite_index == spr_kris_papersnow)
			visible = false;
	}

	with (obj_herokris) {
		if (image_alpha == 0) {
			image_alpha = 1;
			acttimer = 0;
			state = 0;
			global.faceaction[myself] = 0;
		}
	}
}

if (haircutsusie == false && i_ex(obj_herosusie) && global.hp[2] > 0 && x > (obj_herosusie.x + 22) && x < (obj_herosusie.x + 62) && y > (obj_herosusie.y + 5) && y < (obj_herosusie.y + 60)) {
	for (var i = 0; i < 8; i++) {
		with (instance_create_depth(obj_herosusie.x + 35, obj_herosusie.y + 30, depth - 1, obj_shinobeetle_smokecloud)) {
			image_xscale = 1;
			image_yscale = 1;
			image_index = i;
			image_speed = 0;
			direction = 45 + (i * 90);
			speed = 2 + random(1);
			image_alpha -= random(0.07);
		}
	}

	with (obj_herosusie)
		y -= 2;

	haircutsusie = true;
	snd_play(snd_magicsprinkle);

	with (obj_marker) {
		if (sprite_index == spr_susie_papersnow)
			visible = false;
	}

	with (obj_herosusie) {
		if (image_alpha == 0) {
			image_alpha = 1;
			acttimer = 0;
			state = 0;
			global.faceaction[myself] = 0;
		}
	}

	var rand = choose(0, 1, 2);

	if (rand == 0)
		scr_battle_sprite_set("susie", spr_susie_hairs, 0, 1);

	if (rand == 1)
		scr_battle_sprite_set("susie", spr_susie_hairs2, 0, 1);

	if (rand == 2)
		scr_battle_sprite_set("susie", spr_susie_hairs3, 0, 1);
}

if (haircutralsei == false && i_ex(obj_heroralsei) && global.hp[3] > 0 && x > (obj_heroralsei.x + 22) && x < (obj_heroralsei.x + 62) && y > (obj_heroralsei.y + 5) && y < (obj_heroralsei.y + 60)) {
	for (var i = 0; i < 8; i++) {
		with (instance_create_depth(obj_heroralsei.x + 30, obj_heroralsei.y + 30, depth - 1, obj_shinobeetle_smokecloud)) {
			image_xscale = 1;
			image_yscale = 1;
			image_index = i;
			image_speed = 0;
			direction = 45 + (i * 90);
			speed = 2 + random(1);
			image_alpha -= random(0.07);
		}
	}

	haircutralsei = true;
	snd_play(snd_magicsprinkle);

	with (obj_marker) {
		if (sprite_index == spr_ralsei_papersnow)
			visible = false;
	}

	with (obj_heroralsei) {
		if (image_alpha == 0) {
			image_alpha = 1;
			acttimer = 0;
			state = 0;
			global.faceaction[myself] = 0;
		}
	}

	if (global.flag[1311] == 1) {
		with (obj_heroralsei)
			x -= 2;

		with (obj_heroralsei)
			y -= 6;

		var rand = choose(0, 1, 2);

		if (rand == 0)
			scr_battle_sprite_set("ralsei", spr_ralsei_hat_hairs, 0, 1);

		if (rand == 1)
			scr_battle_sprite_set("ralsei", spr_ralsei_hat_hairs2, 0, 1);

		if (rand == 2)
			scr_battle_sprite_set("ralsei", spr_ralsei_hat_hairs3, 0, 1);
	} else {
		with (obj_heroralsei)
			y -= 2;

		var rand = choose(0, 1, 2, 3);

		if (rand == 0)
			scr_battle_sprite_set("ralsei", spr_ralsei_hatless_hairs, 0, 1);

		if (rand == 1)
			scr_battle_sprite_set("ralsei", spr_ralsei_hatless_hairs2, 0, 1);

		if (rand == 2)
			scr_battle_sprite_set("ralsei", spr_ralsei_hatless_hairs3, 0, 1);

		if (rand == 3)
			scr_battle_sprite_set("ralsei", spr_ralsei_hatless_hairs4, 0, 1);
	}
}
