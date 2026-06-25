draw_sprite(spr_debug_battleDemo, 0, 0, 0);

if (keyboard_check_pressed(ord("1"))) {
	mode = 0;
	siner = 0;
	con = 0;
	safe_delete(obj_attack_knifechain_manager);
}

if (keyboard_check_pressed(ord("2"))) {
	mode = 1;
	siner = 0;
	con = 0;
	safe_delete(obj_attack_knifechain_manager);
}

if (keyboard_check_pressed(ord("3"))) {
	mode = 2;
	siner = 0;
	con = 0;
	x = xstart;
	y = ystart;
	vspeed = 0;
	gravity = 0;
	safe_delete(obj_attack_knifechain_manager);
}

if (keyboard_check_pressed(ord("4"))) {
	mode = 3;
	siner = 0;
	con = 0;
	modeinit = 0;
	x = xstart;
	y = ystart;
	vspeed = 0;
	hspeed = 0;
	gravity = 0;
	safe_delete(obj_attack_knifechain_manager);
}

if (keyboard_check(ord("F")))
	scr_afterimage();

if (keyboard_check_released(ord("F")))
	safe_delete(obj_afterimage);

if (keyboard_check_pressed(ord("R")))
	room_restart();

if (mode == 0) {
	if (modeinit == 0) {
		image_speed = 0;
		image_index = 0;

		if (x != xstart && y != ystart) {
			x = lerp(x, xstart, 0.25);
			y = lerp(y, ystart, 0.5);
			gravity = 0;
			hspeed = 0;
			vspeed = 0;
			hopcount = 0;
		} else {
			image_index = 0;
			image_speed = 0.25;
			modeinit = 1;
		}
	}

	if (modeinit == 1) {
		sprite_index = spr_enemy_aqua_idle;
		gravity = 0.9;

		if (y >= ystart)
			y = ystart;

		var hop = 0;

		if (image_index == 4) {
			vspeed = -7;
			hop = 1;
		}

		if (image_index == 0) {
			vspeed = -5;
			hop = 1;
		}

		if (hop == 1) {
			hopcount++;

			if (hopcount >= 3)
				hopcount = 0;

			if (hopcount == 0 || hopcount == 1)
				hspeed = 1;
			else
				hspeed = -2;
		}
	}

	draw_self();
}

if (mode == 1) {
	sprite_index = spr_enemy_aqua_pose;
	x = lerp(x, xstart, 0.25);
	y = lerp(y, ystart, 0.5);
	gravity = 0;
	hspeed = 0;
	vspeed = 0;
	draw_self();
}

if (mode == 2) {
	sprite_index = spr_enemy_aqua_blur;
	draw_self();
}

if (mode == 3) {
	var __xx = x;
	var __yy = y;
	var ___x = x + 30;
	var ___y = y + 20;

	if (modeinit == 0) {
		modeinit = 1;
		knifechain1 = instance_create(___x, ___y, obj_attack_knifechain_manager);
		knifechain1.side = 0;
		knifechain1.rotatespeed = 16 + irandom(3);
		knifechain2 = instance_create(___x, ___y, obj_attack_knifechain_manager);
		knifechain2.side = 1;
		knifechain2.rotatespeed = 16 + irandom(3);
	} else {
		if (i_ex(knifechain1)) {
			if (knifechain1.init)
				knifeangle1 = knifechain1.knifeangle[0];
		}

		if (i_ex(knifechain2)) {
			if (knifechain2.init)
				knifeangle2 = knifechain2.knifeangle[0];
		}
	}

	animindex1 = 0;
	animindex2 = 0;
	var angledif1 = knifeangle1 - prevknifeangle1;
	var angledif2 = knifeangle2 - prevknifeangle2;

	if (angledif1 > 1.7)
		animindex1 = 3;

	if (angledif1 > 2)
		animindex1 = 4;

	if (angledif1 < -1.7)
		animindex1 = 1;

	if (angledif1 < -2)
		animindex1 = 2;

	if (angledif2 > 1.7)
		animindex2 = 3;

	if (angledif2 > 2)
		animindex2 = 4;

	if (angledif2 < -1.7)
		animindex2 = 1;

	if (angledif2 < -2)
		animindex2 = 2;

	if (knifechain1.timer > 30)
		siner++;

	bodyangle = 4 + (sin(siner / 8) * 2);
	draw_sprite_ext(spr_enemy_aqua_arm, animindex2, __xx + 44 + bodyangle, (__yy + 40) - 8, 2, 2, knifeangle2 + 180, image_blend, image_alpha * 0.5);
	draw_sprite_ext(spr_enemy_aqua_chainswing_body, 0, __xx + 44 + bodyangle, (__yy + 40) - 8, 2, 2, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_enemy_aqua_arm, animindex1, __xx + 44 + bodyangle, (__yy + 40) - 8, 2, 2, knifeangle1 + 180, image_blend, image_alpha);
	prevknifeangle1 = knifeangle1;
	prevknifeangle2 = knifeangle2;
}

if (scr_debug()) {
	showval(camerax() + 5, cameray() + 5 + 0, "con");
	showval(camerax() + 55, cameray() + 5 + 0, "mode");
}
