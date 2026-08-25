if (mode != remmode) {
	con = 0;
	image_speed = 0;
	image_index = 0;
	mode2siner = 0;
	timer = 0;
}

if (scr_debug()) {
	showval(camerax() + 5 + 150, cameray() + 5 + 0, "con");
	showval(camerax() + 5 + 150, cameray() + 5 + 10, "timer");
	showval(camerax() + 5 + 150, cameray() + 5 + 20, "mode");
	showval(camerax() + 5 + 150, cameray() + 5 + 30, "image_index");
}

if (mode == 0) {
	wavesiner++;
	sprite_index = spr_enemy_green_wave;
	image_speed = 0;
	image_index = 4 - (sin(wavesiner / 8) * 4);
}

if (mode == 1) {
	sprite_index = spr_enemy_green_walk;
	image_index = 0;
}

if (mode == 2) {
	sprite_index = spr_enemy_green_witharmandpan;
	mode2siner++;

	if ((mode2siner % 14) == 0) {
		mode2count++;
		image_index = 1;
		scr_script_delayed(scr_var, 5, "image_index", 0);

		if ((mode2count % 3) == 0) {
			candy = instance_create(x - 48, (y + 46) - 10, obj_regularbullet);
			candy.sprite_index = spr_bullet_green_flame;
			candy.image_speed = 0.25;
		} else {
			candy = instance_create(x - 48, (y + 46) - 10, obj_bullet_healing);
			candy.depth = depth - 100;
			candy.sprite_index = spr_bullet_green_egg;
			candy.image_speed = 0.25;
			candy.image_blend = hexcolor(#00D600);
		}

		candyRandX = random_range((obj_growtangle.x - (obj_growtangle.sprite_width / 2)) + 10, (obj_growtangle.x + (obj_growtangle.sprite_width / 2)) - 10);

		with (candy)
			scr_lerpvar("x", x, other.candyRandX, 15, 2, "out");

		with (candy)
			scr_lerpvar("y", y, cameray() + 30 + random_range(-10, 10), 10, 2, "out");

		candy.gravity = 0.35;

		if (i_ex(obj_orange_green_controller) && obj_orange_green_controller.powerup >= 1)
			candy.gravity = choose(0.35, 0.35, 0.35, 0.7, 0.15);

		scr_doom(candy, 80);
	}
}

draw_self();
remmode = mode;
