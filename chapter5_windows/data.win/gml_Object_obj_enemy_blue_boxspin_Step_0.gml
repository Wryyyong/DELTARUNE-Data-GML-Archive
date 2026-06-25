timer++;
dancer_speed_counter += 0.5;

if (timer == 1) {
	scr_lerpvar("x", x, obj_growtangle.x - 50, 25);
	scr_lerpvar("y", y, scr_get_box(1) - 240, 12, 1, "out");
	scr_script_delayed(scr_lerpvar, 16, "y", scr_get_box(1) - 240, scr_get_box(1) - 132, 12, 1, "in");

	with (obj_growtangle) {
		switch (other.mode) {
			case 0:
				scr_script_delayed(scr_lerpvar, 24, "image_xscale", image_xscale, 2.25, 8, 2, "out");
				scr_script_delayed(scr_lerpvar, 24, "image_yscale", image_yscale, 1.75, 8, 2, "out");
				break;

			case 1:
				scr_script_delayed(scr_lerpvar, 24, "image_xscale", 3.5, 3.6, 8, 2, "out");
				scr_script_delayed(scr_lerpvar, 24, "image_yscale", 2, 1.85, 8, 2, "out");
				break;
		}
	}
}

if (timer == 24) {
	grow_y = obj_growtangle.y;
	image_speed = 0.25;
}

if (mode == 0) {
	if (timer == 32)
		alarm[0] = 96;
}

if (mode == 1) {
	if (timer == 1) {
		for (a = 0; a < 8; a++) {
			with (scr_fire_bullet((obj_growtangle.x - (150 * bul_dir)) + (75 * a * bul_dir), (scr_get_box(3) - 6) + 9, obj_attack_blue_dancer_bullet, 180, 1.875 * bul_dir, spr_enemy_blue_bullet_dancer, 0, true)) {
				image_xscale = 2;
				image_yscale = 2;
				type = 0;
				image_alpha = 0;
				r = 0;
				g = 0;
				b = 0;
			}
		}

		for (a = 0; a < 8; a++) {
			with (scr_fire_bullet((obj_growtangle.x - (150 * bul_dir)) + 37.5 + (75 * a * bul_dir), (scr_get_box(3) - 6) + 9, obj_attack_blue_dancer_bullet, 180, 1.875 * bul_dir, spr_enemy_blue_bullet_dancer, 0, true)) {
				image_xscale = 2;
				image_yscale = 2;
				type = 1;
				image_alpha = 0;
				r = 0;
				g = 0;
				b = 0;
			}
		}

		alarm[3] = 40;
	}

	if (timer == 48) {
		snd_play(snd_jump);
		scr_lerpvar("x", x, choose((scr_get_box(2) - 30) + irandom(40), scr_get_box(0) - 70 - irandom(40)), 16);
		scr_lerpvar("y", y, scr_get_box(1) - 242, 16, 2, "out");
		scr_script_delayed(scr_lerpvar, 20, "y", scr_get_box(1) - 242, scr_get_box(1) - 132, 4);
		scr_script_delayed(scr_script_repeat, 20, scr_afterimagefast, 4, 1);
	}

	if (timer == 72) {
		snd_play(snd_bomb);
		wobble_speed = 12;
		grow_y = obj_growtangle.y;
		sin_counter = 0;
		sin_multiplier = 1;
		var pick_type = choose(0, 1);

		with (obj_attack_blue_dancer_bullet) {
			if (type == pick_type)
				alarm[0] = 1 + (8 * (abs(x - (other.x + 50)) / 150));
		}
	}

	if (timer == 106 && dancer_counter < 2) {
		dancer_counter++;
		timer = 42;
	}

	if (global.turntimer <= 30 && !ending) {
		ending = true;
		snd_play(snd_jump);
		scr_lerpvar("x", x, obj_blue_enemy.x, 25);
		scr_lerpvar("y", y, scr_get_box(1) - 240, 12, 1, "out");
		scr_script_delayed(scr_lerpvar, 16, "y", scr_get_box(1) - 240, obj_blue_enemy.y, 12, 1, "in");
	}

	with (obj_attack_blue_dancer_bullet)
		image_index = other.dancer_speed_counter + ((40 - alarm[1]) * 0.4);
}

if (alarm[0] == 64) {
	image_speed = 1;
	alarm[1] = 24;
	alarm[2] = 13;
	snd_play(snd_jump);
	spin_counter++;
	goal_xsign *= -1;

	if ((spin_counter % 2) == 0)
		goal_ysign *= -1;

	box_goal_x = x_anchor + ((80 + irandom(20)) * goal_xsign);
	box_goal_y = (y_anchor - 12) + ((12 + irandom(8)) * goal_ysign);
	xspeed = (box_goal_x - obj_growtangle.x) / 24;
	yspeed = (box_goal_y - obj_growtangle.y) / 24;
}

if (alarm[1] != -1) {
	obj_growtangle.x += xspeed;
	obj_growtangle.y += (yspeed + (cos(0.1308996938995747 * (24 - alarm[1])) * 6));

	with (obj_growtangle)
		scr_afterimagefast();

	obj_growtangle.image_xscale = 2.25 * cos(0.2617993877991494 * (24 - alarm[1]));

	if (abs(obj_growtangle.image_xscale < 0.15))
		obj_heart.visible = false;
	else
		obj_heart.visible = true;

	with (obj_heart) {
		x += other.xspeed;
		y += (other.yspeed + (cos(0.1308996938995747 * (24 - other.alarm[1])) * 8));
		x = clamp(x, scr_get_box(2) + 10, scr_get_box(0) - 30);
	}

	with (obj_attack_blue_revolver_bullet) {
		x += other.xspeed;
		y += (other.yspeed + (cos(0.1308996938995747 * (24 - other.alarm[1])) * 8));
	}
}
