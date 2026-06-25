if (action == 0) {
	if (new_x == 0) {
		if (ind == 7)
			new_x = obj_heart.x + 250;
		else
			new_x = obj_heart.x + 250;
	}

	x += spd;
	var rainbow = flrainbow();
	var col = rainbow[scr_wrap(current_time / 60, 0, array_length(rainbow) - 1)];

	with (scr_afterimage_fog(undefined, col, 8)) {
		depth = other.depth + 1;
		image_speed = 0;
		x = (other.x + other.x_offset) - 8;
	}

	if (x >= new_x || x > (obj_heart.x + 30)) {
		if (ind == 6) {
			action = 5;
			sprite_index = spr_flowery_pose;
			gravity = 0.5;
			gravity_direction = 180;
			var o = instance_create_depth(obj_heart.x - 800, 208, obj_battlecontroller.depth + 1, obj_flowery_runner);
			o.image_yscale = 2;
			o.ind = 7;
			o.attack = 1;
			o = instance_create_depth(obj_heart.x - 800, 120, obj_battlecontroller.depth + 1, obj_flowery_runner);
			o.image_yscale = -2;
			o.ind = 7;
			o.attack = 1;

			with (obj_attack_jarona)
				act = 10;
		} else {
			sprite_index = spr_flowery_crouch;
			action = 1;

			with (obj_attack_jarona) {
				if (current != 7)
					alarm[0] = choose(1, 5);
			}
		}
	}
}

if (action == 0.5) {
	x += spd2;
	spd2 += ((-spd - spd2) * 0.1);

	if (x <= (obj_heart.x + 160)) {
		if (ind == 6) {
			action = 5;
			sprite_index = spr_flowery_pose;
			gravity = 0.5;
			gravity_direction = 180;
			var _n = 450;
			var _n2 = _n + choose(250, -250);
			var o = instance_create_depth(obj_heart.x + _n, 208, obj_battlecontroller.depth + 1, obj_flowery_runner);
			o.image_yscale = 2;
			o.ind = 7;
			o.action = 0.5;
			o.number = 4;
			o = instance_create_depth(obj_heart.x + _n, 120, obj_battlecontroller.depth + 1, obj_flowery_runner);
			o.image_yscale = -2;
			o.ind = 7;
			o.action = 0.5;

			with (obj_attack_jarona)
				act = 10;
		} else {
			sprite_index = spr_flowery_crouch;
			action = 1;

			with (obj_attack_jarona) {
				if (current != 7)
					alarm[0] = choose(1, 5);
			}
		}
	}
}

if (action == 1) {
	x -= (spd * 0.5);
	timer += 1;

	if ((timer > 25 && ind == 7) || (obj_heart.dash_h == 0 && x < (obj_heart.x + 80))) {
		action = 2;
		timer = 0;

		if (ind < 6)
			snd_play_flowery(jarona[ind]);

		alarm[0] = 4;

		with (obj_attack_jarona) {
			if (act == 1) {
				if (current == 7)
					act = 10;
			}
		}
	}
}

if (action == 2) {
	with (obj_attack_jarona) {
		if (!bullets) {
			bullets = true;
			alarm[1] = 40;
		}
	}

	x -= (spd * 0.5);
	timer += 1;

	if (timer == 14) {
		friction = 1;
		y = ystart - (image_yscale * 10);
		vspeed = -6 * image_yscale;
		sprite_index = spr_flowery_kick_crescent;
		timer = 0;
		action = 3;
		alarm[0] = -1;
		flash = 0;

		with (instance_create(x, y, obj_flowery_crescent)) {
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale * 3;
			vspeed = other.vspeed;
			hspeed = 4;
		}

		with (instance_create(x, obj_pathbox.y + (36 * image_yscale), obj_flowery_shockwave)) {
			hspeed = 28;
			side = other.image_yscale / 2;

			if (other.ind == 7)
				ys = other.image_yscale;
			else
				ys = other.image_yscale * 1.5;
		}
	}
}

if (action == 3) {
	timer += 1;

	if (timer == 2) {
		with (obj_flowery_crescent)
			instance_destroy();

		sprite_index = spr_flowery_kick;
		timer = 0;
		action = 4;
	}
}

if (action == 4) {
	image_alpha -= 0.05;
	gravity = 1;
	friction = 0;
	gravity_direction = 180;
}

if (action == 5) {
	timer += 1;

	if (timer > 10) {
		action = 4;
		timer = 0;
		snd_play_flowery(jarona[ind]);
	}
}

if (image_alpha <= 0)
	instance_destroy();
