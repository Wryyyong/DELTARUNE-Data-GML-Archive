if (global.pause_plat)
	exit;

if (con == 0) {
	if (!use_image_speed)
		image_speed = 0;

	image_start_speed = image_speed;

	if (wall_smash)
		con = 2;
	else
		con = 1;
}

if (con == 1) {
	if ((timer % 2) == 0 && timer <= 22)
		instance_create_depth(random_range(bbox_left, bbox_right), random_range(bbox_top, bbox_bottom), depth - 5, obj_flowerdie_mini);

	if (timer <= 22) {
		repeat (1) {
			petals_particle_system.x = x;
			petals_particle_system.y = y;
			petals_particle_system.depth = depth + 10;
			var lifetime = irandom_range(30, 60);
			var spd = (8 + (random_range(3, 8) * 2)) / 2;
			var _dir = dir + random_range(-60, 60);
			petals_particle_struct.fadeout_speed = 2 / lifetime;
			petals_particle_struct.hspeed = lengthdir_x(spd, _dir);
			petals_particle_struct.vspeed = lengthdir_y(spd, _dir);
			petals_particle_struct.image_speed = random_range(0.2, 0.3);
			petals_particle_struct.image_index = random_range(0, 10);
			petals_particle_system.emit(petals_particle_struct);

			if ((timer % 4) == 0) {
				if (timer % 8) {
					snd_stop(mini_soundB);
					mini_soundB = snd_play(snd_enemy_defeat_quick, 1, 0.8);
				} else {
					if (timer > 0)
						snd_stop(mini_soundA);

					if (timer < 22)
						mini_soundA = snd_play(snd_enemy_defeat_quick, 1, 0.8);
				}
			}

			if (coindrops != 0 && (timer % 4) == 0 && timer != 0) {
				scr_plat_makecoins(x, y, -1, 90, 90, 8, 4, depth, undefined, undefined, 38 - timer);
				coindrops = scr_movetowards(coindrops, 0, 1);
			}

			dir += random_range(100, 140);
		}
	}

	timer++;

	if (use_image_speed) {
		if (image_speed < 1)
			image_speed = scr_movetowards(image_speed, 1, 0.1);
	}

	if (timer == 24) {
		timer = 0;
		con = 2;
	}
}

if (con == 2) {
	snd_stop(other.mini_soundA);
	timer++;

	if (timer == 4) {
		timer = 0;
		con = 3;
	}
}

if (con == 3) {
	snd_stop(other.mini_soundB);
	snd_play(snd_enemy_defeat_big);
	scr_make_ripple(x, y, 16, 16777215, 200, 4, 20, depth - 1, undefined, undefined, undefined, undefined, undefined, undefined, 2, false);
	var _wall = round((image_angle + 180) / 90) * 90;

	if (coindrops != 0) {
		if (wall_smash) {
			var _angle = clamp(image_angle + 180, _wall + 30, _wall - 30);
			scr_plat_makecoins(x, y, -coindrops, _angle, 30, 8, 4, depth, undefined, undefined, 10);
		} else {
			scr_plat_makecoins(x, y, -coindrops, 90, 90, 8, 4, depth);
		}

		coindrops = 0;
	}

	var _count = 24;
	var _step = 360 / _count;

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		speed = 10;
		sprite_index = spr_falling_petal;
		amount = _count;
		dir = other.dir;
		flower_pattern = true;

		if (other.wall_smash) {
			dir = image_angle + 180;
			wall_smash = true;
			spread = 180;
			direction = _wall;
		}

		on_spawn = function(arg0) {
			var doomtime = irandom_range(30, 60);

			with (arg0) {
				friction = 0.1;
				image_blend = c_gray;
				speed = 8 + random_range(3, 8);
				image_speed = random_range(0.2, 0.3);
				image_index = random_range(0, 10);
				image_alpha = 2;
				image_xscale = 2;
				image_yscale = 2;
				fadeout_speed = 2 / doomtime;
			}
		};
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		speed = 8;
		amount = 8;

		if (other.wall_smash) {
			wall_smash = true;
			spread = 180;
			direction = _wall;
		}
	}

	with (instance_create_depth(x, y, depth, obj_flowerdie)) {
		speed = 16;
		amount = 32;
		flower_pattern = true;

		if (other.wall_smash) {
			wall_smash = true;
			spread = 180;
			direction = _wall;
		}
	}

	instance_destroy();
}

if (!use_image_speed) {
	image_speed = 0;
	image_index = 0;
}
