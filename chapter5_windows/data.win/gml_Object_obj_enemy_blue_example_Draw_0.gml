draw_sprite(spr_debug_battleDemo, 0, 0, 0);
footoffsetx = 54;
footoffsety = 126;

if (keyboard_check_pressed(ord("B"))) {
	instance_create(obj_growtangle.x - 50, obj_growtangle.y - 50, obj_enemy_blue_attack);
	scr_script_delayed(instance_create, 5, obj_growtangle.x - 50, obj_growtangle.y + 50, 697);
	scr_script_delayed(instance_create, 10, obj_growtangle.x + 50, obj_growtangle.y - 50, 697);
	scr_script_delayed(instance_create, 15, obj_growtangle.x + 50, obj_growtangle.y + 50, 697);

	if (i_ex(obj_enemy_yellow_example))
		scr_script_delayed(instance_create, 40, obj_enemy_yellow_example.x + 2, obj_enemy_yellow_example.y + 50, 262);
}

if (keyboard_check_pressed(ord("1"))) {
	mode = 0;
	siner = 0;
	con = 0;
}

if (keyboard_check_pressed(ord("2"))) {
	mode = 1;
	siner = 0;
	con = 0;
}

if (keyboard_check_pressed(ord("R")))
	room_restart();

if (mode == 0) {
	image_speed = 0.25;
	draw_self();
}

if (mode == 1) {
	var floatheight = 40;

	if (con == 0) {
		if (image_yscale > 0) {
			scr_lerpvar("image_alpha", 0.5, 0, 10, 2, "in");
			scr_lerpvar("y", y, y - floatheight, 10, 2, "out");
			scr_script_delayed(scr_var, 15, "con", 1);
		} else {
			scr_lerpvar("image_alpha", 0.5, 0, 10, 2, "in");
			scr_lerpvar("y", y, y + floatheight, 10, 2, "out");
			scr_script_delayed(scr_var, 15, "con", 1);
		}

		con = -1;
	}

	if (con == 1) {
		var boxrandx = round(irandom_range(obj_growtangle.x - (obj_growtangle.sprite_width / 2), obj_growtangle.x + (obj_growtangle.sprite_width / 2)) / 2) * 2;
		var boxrandy = round(irandom_range(obj_growtangle.y - (obj_growtangle.sprite_height / 2), obj_growtangle.y + (obj_growtangle.sprite_height / 2)) / 2) * 2;

		if (boxrandy > obj_growtangle.y) {
			setxy(boxrandx - footoffsetx, boxrandy + footoffsety + floatheight);
			scr_lerpvar("y", y, y - floatheight, 10, 2, "in");
			image_yscale = -2;
		} else {
			setxy(boxrandx - footoffsetx, boxrandy - footoffsety - floatheight);
			scr_lerpvar("y", y, y + floatheight, 10, 2, "in");
			image_yscale = 2;
		}

		scr_script_delayed(scr_var, 20, "createbullet", 1);
		scr_lerpvar("image_alpha", 0, 0.5, 10, 2, "in");
		scr_script_delayed(scr_var, 16, "con", 0);
		con = 2;
	}

	if (createbullet == 1) {
		var ycreate = y + footoffsety;

		if (image_yscale < 0)
			ycreate = y - footoffsety;

		var bulletCount = 7;
		var angleoffset = irandom(360);

		for (var i = 0; i < bulletCount; i++) {
			bullet = instance_create(x + footoffsetx, ycreate, obj_marker);
			bullet.direction = ((i / bulletCount) * 360) + angleoffset;

			with (bullet)
				scr_script_delayed(scr_var, 20, "speed", 0.5);

			bullet.friction = -0.05;
			bullet.sprite_index = spr_bullet_werewire_spark;
			bullet.image_speed = 0;
			bullet.image_alpha = 0;

			with (bullet)
				scr_lerpvar("image_alpha", 0, 1 / bulletCount, 19);

			with (bullet)
				scr_script_delayed(scr_var, 20, "image_alpha", 1);

			scr_doom(bullet, 120);
			bullet.image_xscale = 0;
			bullet.image_yscale = 0;

			with (bullet)
				scr_lerpvar("image_xscale", 0, 2, 20, 2, "out");

			with (bullet)
				scr_lerpvar("image_yscale", 0, 2, 20, 2, "in");
		}

		bullet = instance_create(x + footoffsetx, ycreate, obj_effect_ripple);
		createbullet = 0;
	}

	draw_self();
}

draw_set_color(c_yellow);

if (image_yscale > 0)
	draw_circle(x + footoffsetx, y + footoffsety, 2, 1);
else
	draw_circle(x + footoffsetx, y - footoffsety, 2, 1);

draw_set_color(c_white);

if (scr_debug()) {
	showval(camerax() + 5, cameray() + 5 + 0, "con");
	showval(camerax() + 55, cameray() + 5 + 0, "mode");
}
