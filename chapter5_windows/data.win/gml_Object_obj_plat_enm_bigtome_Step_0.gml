if (!instance_exists(obj_plat_player) && !static_placement) {
	scr_flower_despwn();
	exit;
}

event_inherited();

if (global.pause_plat)
	exit;

if (static_placement)
	su_act.active = false;

sinertimer++;
draw_offset_y = sin(sinertimer * 0.12) * 6;

if ((variant == 1 || variant == 2 || variant == 3 || variant == 4) && state == 0)
	state = 10;

var arrlen = array_length(orbiting_bullets);

if (state == 0) {
	gravity = 0;
	entity_gravity = 0;
	grounded = false;
	timer++;
	var _p = 910;
	var yy = _p.y;

	if (instance_exists(protected_enemy)) {
		var dir = point_direction(_p.x, _p.y, protected_enemy.x, protected_enemy.y);
		var dist = point_distance(_p.x, _p.y, protected_enemy.x, protected_enemy.y) + 80;
		xx = _p.x + lengthdir_x(dist, dir);
		yy = _p.y + lengthdir_y(dist, dir);
		idealspeed = point_distance(x, y, xx, yy) * 0.1;
		speed = idealspeed;
		direction = point_direction(x, y, xx, yy);
	} else {
		if (y > (_p.y - 200))
			yy = lerp(yy, yy - 300, clamp(y - (_p.y - 200), 0, 100) / 100);

		idealspeed = lerp(0, 2, clamp((point_distance(_p.x, yy, x, y) - 200) * 0.035, -3, 1));
		direction = point_direction(x, y, _p.x, yy);
	}

	idealspeed *= ((arrlen + 1) / 3);
	speed = scr_approach(speed, idealspeed, 0.5);

	if (arrlen < floor(letter_count)) {
		if (timer >= 10) {
			var first_free_position = 0;
			var filled_slots = array_create(arrlen, false);
			i = arrlen - 1;

			while (i >= 0) {
				if (instance_exists(orbiting_bullets[i])) {
					while (array_length(filled_slots) <= orbiting_bullets[i].orbit_index)
						array_push(filled_slots, false);

					filled_slots[orbiting_bullets[i].orbit_index] = true;
					orbiting_bullets[i].damage = 0;
					scr_delay_var("damage", 30, 30);
				}

				i--;
			}

			if (array_length(filled_slots) > 0) {
				while (first_free_position < array_length(filled_slots) && filled_slots[first_free_position])
					first_free_position++;
			}

			snd_stop(motor_upper_quick_high);
			snd_play(motor_upper_quick_high);
			nextletter = (nextletter + 7) % 26;
			var bul = instance_create(x, y, obj_plat_tomebullet);
			bul.depth = depth - 1;
			bul.orbit_index = first_free_position;
			bul.orbit_angle_offset = 360 * (bul.orbit_index / max(1, floor(letter_count)));
			bul.orbit_radius_position = 0;
			timer = 0;
			bul.mystring = nextletter;
			array_push(orbiting_bullets, bul);
			arrlen++;
		}
	}

	bullet_target_x = x;
	bullet_target_y = y;

	if (instance_exists(protected_enemy)) {
		orbiting_bullets_lerp = scr_approach(orbiting_bullets_lerp, 1, 0.02);
		bullet_target_x = protected_enemy.x;
		bullet_target_y = protected_enemy.y;
	} else if (orbiting_bullets_lerp > 0) {
		bullets_attack();
		arrlen = 0;
		orbiting_bullets_lerp = 0;
	} else if (arrlen > 0) {
		with (obj_flower_enmparent) {
			if (object_index != other.object_index && !protected) {
				protected = other;
				other.protected_enemy = self;
				break;
			}
		}
	}

	orbit_oscillation_timer++;
	orbit_timer_increment = 2 + (0.2 * sin(orbit_oscillation_timer * 0.1));
	var floored_letter_count = floor(letter_count);
	orbit_timer += (orbit_timer_increment * (2 - ((orbit_radius - 120) * 0.02)));
	orbit_radius = 80 + (30 * sin(orbit_timer * 0.01));
	circle_alpha = scr_approach(circle_alpha, 1, 0.1);
	var xx = lerp(x, bullet_target_x, orbiting_bullets_lerp);
	yy = lerp(y, bullet_target_y, orbiting_bullets_lerp);
	var i = arrlen - 1;

	while (i >= 0) {
		var bul = orbiting_bullets[i];

		if (instance_exists(bul)) {
			bul.orbit_angle_offset = lerp(bul.orbit_angle_offset, 360 * (bul.orbit_index / max(1, floored_letter_count)), 0.1);
			bul.orbit_radius_position = lerp(bul.orbit_radius_position, orbit_radius, 0.1);

			if (bul.con == 0) {
				bul.x = xx + lengthdir_x(bul.orbit_radius_position, bul.orbit_angle_offset + orbit_timer);
				bul.y = yy + lengthdir_y(bul.orbit_radius_position, bul.orbit_angle_offset + orbit_timer);
			} else {
				bul.originposx = xx + lengthdir_x(bul.orbit_radius_position, bul.orbit_angle_offset + orbit_timer);
				bul.originposy = yy + lengthdir_y(bul.orbit_radius_position, bul.orbit_angle_offset + orbit_timer);
			}
		} else {
			array_delete(orbiting_bullets, i, 1);
		}

		i--;
	}

	if ((timer % (190 - (30 * floored_letter_count))) == (185 - (30 * floored_letter_count)) && arrlen > 0 && !instance_exists(protected_enemy)) {
		var idx = irandom(arrlen - 1);
		var success = false;

		while (!success) {
			with (orbiting_bullets[idx]) {
				if (con == 1) {
					idx = irandom(arrlen - 1);
				} else {
					success = true;
					con = 1;
					timer = 0;
					snd_play(motor_upper_quick_high);
				}
			}
		}
	}
} else if (state == 1) {
	image_index = 1;
	physics = true;
	entity_gravity = 1.3;
	hspeed *= 0.99;

	if (wallhitspd != 0) {
		hspeed = -wallhitspd * 0.8;
		snd_play(snd_grab);
		scr_shakeobj();
		state = 0;
		timer = -30;
		image_xscale = 2;
		image_yscale = 2;
		hspeed = 0;
		idealspeed = 0;
		image_index = 0;
		exit;
	}

	if (grounded) {
		snd_play(snd_grab);
		scr_shakeobj();
		state = 0;
		timer = -30;
		image_xscale = 2;
		image_yscale = 2;
		hspeed = 0;
		idealspeed = 0;
		image_index = 0;
		exit;
	}

	if (grounded) {
		hspeed = scr_approach(hspeed, 0, 2);
		vspeed = min((-landspd * 0.9) + 1, 0);

		if (vspeed < -3) {
			image_xscale = -image_xscale;
			snd_play(snd_bombfall, 0.6, 1.5);
		} else {
			timer++;
		}

		if (timer == 5) {
			scr_shakeobj();
			snd_play(snd_grab);
		}

		if (timer >= 10) {
			snd_play(snd_wing, 1, 0.5);
			state = 2;
			timer = 0;
			physics = 0;
			entity_gravity = 0;
			gravity = 0;
			hspeed = 0;
			shake = 4;
			vspeed = -24;
		}
	}
} else if (state == 2) {
	vspeed *= 0.8;
	timer++;

	if (timer >= 20) {
		entity_gravity = 0;
		gravity = 0;
		speed = 0;
		idealspeed = 0;
		timer = 0;
		state = 0;
		image_xscale = 2;
		image_index = 0;
	}
}

if (state == 10) {
	gravity = 0;
	entity_gravity = 0;
	grounded = false;

	if (!is_stunned) {
		sprite_index = spr_enemy_tome;
		image_speed = 0.25;
		orbit_post_stun_speed_multiplier = scr_approach(orbit_post_stun_speed_multiplier, 1, 0.05);
		timer += orbit_post_stun_speed_multiplier;
		movetimer += orbit_post_stun_speed_multiplier;

		if (!static_placement) {
			var px = camerax() + (0.5 * camerawidth()) + (movement_amplitude * sin(movement_frequency * movetimer * 0.05));
			var py = ystart;

			if (variant == 4) {
				px = xstart;
				py = ystart + (movement_amplitude * sin(movement_frequency * movetimer * 0.05));
			}

			speed = point_distance(x, y, px, py) * 0.1;
			direction = point_direction(x, y, px, py);
		}
	} else {
		sprite_index = spr_enemy_tome_stunned;
		image_speed = 0;
		image_index = 0;

		if (stun_timer > (stun_duration - 8))
			image_index = 2;
		else if (stun_timer > (stun_duration - 16))
			image_index = 1;

		orbit_post_stun_speed_multiplier = 0;
	}

	var timermax = 10;

	if (variant == 2)
		timermax = 2;

	if (arrlen < floor(letter_count)) {
		if (timer >= timermax) {
			var first_free_position = 0;
			var filled_slots = array_create(arrlen, false);
			i = arrlen - 1;

			while (i >= 0) {
				if (instance_exists(orbiting_bullets[i])) {
					while (array_length(filled_slots) <= orbiting_bullets[i].orbit_index)
						array_push(filled_slots, false);

					filled_slots[orbiting_bullets[i].orbit_index] = true;
				}

				i--;
			}

			if (array_length(filled_slots) > 0) {
				while (first_free_position < array_length(filled_slots) && filled_slots[first_free_position])
					first_free_position++;
			}

			snd_stop(motor_upper_quick_high);
			snd_play(motor_upper_quick_high);
			orbit_correction_timer = 0;
			nextletter = (nextletter + 7) % 26;
			var bul = instance_create(x, y, obj_plat_tomebullet);
			bul.depth = depth - 1;
			bul.orbit_index = first_free_position;
			flc = floor(letter_count);

			if (variant != 3)
				bul.orbit_angle_offset = 360 * (bul.orbit_index / max(1, flc));
			else if (bul.orbit_index < (flc - 3))
				bul.orbit_angle_offset = 360 * (bul.orbit_index / max(1, flc - 3));
			else
				bul.orbit_angle_offset = 360 * (bul.orbit_index / max(1, 3));

			bul.orbit_radius_position = 0;
			timer = 0;
			bul.mystring = nextletter;
			array_push(orbiting_bullets, bul);
			arrlen++;
		}
	}

	bullet_target_x = x;
	bullet_target_y = y;
	var orbit_radius_base = 140 + orbit_radius_add;
	var orbit_timer_factor = 0.03;
	var floored_letter_count = floor(letter_count);
	orbit_timer_increment = 3 * orbit_speed_factor * orbit_post_stun_speed_multiplier;
	var bullet_scale = 1;

	if (variant == 2) {
		orbit_radius_base = 80;
		orbit_timer_increment = 8 * orbit_speed_factor;
		orbit_timer_factor = 0.002;
		floored_letter_count += 2;

		if (is_stunned) {
			orbit_radius_base = 30;
			bullet_scale = 0.5;
		}
	}

	var orbit_oscillate = 20;

	if (variant == 4) {
		orbit_radius_base = 120;
		orbit_oscillate = 40;
		orbit_timer_increment = 1.5 * sign(movement_amplitude) * orbit_post_stun_speed_multiplier * orbit_speed_factor;
	}

	var flc = floored_letter_count;
	var settle_speed = 0.1;

	if (variant == 3) {
		orbit_radius_base = 180;
		settle_speed = 0.05;
		flc = floored_letter_count - 3;
		orbit_timer_increment = 1.5 * sign(movement_amplitude) * orbit_post_stun_speed_multiplier * orbit_speed_factor;
	}

	if (!is_stunned) {
		orbit_oscillation_timer++;
		orbit_timer += orbit_timer_increment;
		circle_alpha = scr_approach(circle_alpha, 1, 0.1);
		orbit_correction_timer++;
	}

	var oscillate_timer = sin(orbit_timer * orbit_timer_factor);

	if (variant == 4) {
		if (instance_number(object_index) > 1) {
			with (object_index) {
				if (id != other.id && other.x > x)
					oscillate_timer = -sin(orbit_timer * orbit_timer_factor);
			}
		}
	}

	orbit_radius = orbit_radius_base + (orbit_oscillate * oscillate_timer);
	var _or = orbit_radius;
	var _ot = orbit_timer;
	var xx = lerp(x, bullet_target_x, orbiting_bullets_lerp);
	var yy = lerp(y, bullet_target_y, orbiting_bullets_lerp);
	var i = arrlen - 1;

	while (i >= 0) {
		var bul = orbiting_bullets[i];

		if (instance_exists(bul)) {
			var ot = _ot;

			if (variant == 3 && bul.orbit_index < 3) {
				flc = 3;
				ot = -_ot * 2;
				orbit_radius = _or - 100;
			} else if (variant == 3) {
				orbit_radius = _or;
				flc = floored_letter_count - 3;
			}

			bul.image_xscale = bullet_scale;
			bul.image_yscale = bullet_scale;
			bul.orbit_angle_offset = lerp(bul.orbit_angle_offset, 360 * (bul.orbit_index / max(1, flc)), settle_speed);
			bul.orbit_radius_position = lerp(bul.orbit_radius_position, orbit_radius, settle_speed);

			if (bul.con == 0) {
				bul.x = xx + lengthdir_x(bul.orbit_radius_position, bul.orbit_angle_offset + ot);
				bul.y = yy + lengthdir_y(bul.orbit_radius_position, bul.orbit_angle_offset + ot);
			} else {
				bul.originposx = xx + lengthdir_x(bul.orbit_radius_position, bul.orbit_angle_offset + ot);
				bul.originposy = yy + lengthdir_y(bul.orbit_radius_position, bul.orbit_angle_offset + ot);
			}
		} else {
			array_delete(orbiting_bullets, i, 1);
		}

		i--;
	}

	orbit_radius = _or;
}

wallcollision = state == 1;
physics = state == 1;
