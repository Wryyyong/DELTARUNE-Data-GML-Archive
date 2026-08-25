if (mode == 1) {
	if (friction > 0) {
		var _speedlimit = 0.8;

		if (speed > _speedlimit) {
			friction = min(speed * 0.25, friction);
		} else {
			speed = _speedlimit;
			gravity_direction = 90;
			gravity = 0.06;
			friction = 0.03;
		}
	}

	with (obj_dokiheart) {
		if (id != other.id) {
			var _dist = point_distance(other.x, other.y, x, y);

			if (_dist < 22) {
				var _dir = point_direction(other.x, other.y, x, y);
				var _spd = 4/3;
				x += lengthdir_x(_spd, _dir);
				y += lengthdir_y(_spd, _dir);
				other.x -= lengthdir_x(_spd, _dir);
				other.y -= lengthdir_y(_spd, _dir);
				_spd = (_dist / 22) * max(0, 1 - (speed / 3)) * 0.5;
				other.hspeed += lengthdir_x(_spd, _dir + 180);
				hspeed += lengthdir_x(_spd, _dir);
				break;
			}
		}
	}

	var _pickdist = 42;

	if (instance_exists(obj_heart)) {
		var _dist = point_distance(x, y, obj_heart.x, obj_heart.y);

		if (_dist < _pickdist) {
			var _dir = point_direction(x, y, obj_heart.x, obj_heart.y);
			_dist = 1 + (((_pickdist - _dist) / _pickdist) * 11);
			x += lengthdir_x(_dist, _dir);
			y += lengthdir_y(_dist, _dir);
		}
	}
}

if (instance_exists(obj_heart)) {
	if (collision_rectangle(obj_heart.x + (2 * obj_heart.image_xscale), obj_heart.y + (2 * obj_heart.image_yscale), obj_heart.x + (18 * obj_heart.image_xscale), obj_heart.y + (18 * obj_heart.image_yscale), id, false, false)) {
		snd_play(snd_power);
		scr_healall(1);

		if (instance_exists(act_to_change)) {
			if (act_to_change.object_index == obj_pinknodeact) {
				act_to_change.mode = 1;
				act_to_change.life_time = 0;
			} else {
				with (act_to_change) {
					hp -= 1;
					event_user(1);
				}
			}
		}

		with (obj_tensionbar) {
			if (maxtensionlimitpercent < 100)
				maxtensionlimitpercent = min(100, maxtensionlimitpercent + other.tension_value);

			maxtensionlimit += (other.tension_value * 2.5);

			if (maxtensionlimit > 250)
				maxtensionlimit = 250;
		}

		if (i_ex(obj_dbulletcontroller) && obj_dbulletcontroller.type == 208)
			scr_tensionheal(tension_value * 2.5);
		else
			scr_tensionheal(tension_value * 2.5);

		snd_stop(snd_swallow);
		snd_play(snd_swallow);

		with (instance_create_depth(x + hspeed, y + vspeed, depth + 1, obj_bulletparent)) {
			image_angle = 0;
			image_xscale = 0.1 * image_xscale;
			image_yscale = 0.1 * image_yscale * choose(-1, 1);
			scr_lerpvar("image_xscale", image_xscale, image_xscale * 3, 4);
			scr_lerpvar("image_yscale", image_yscale, image_yscale * 3, 4);
			sprite_index = spr_finisher_explosion;
			image_index = 2;
			image_speed = 1;

			if (i_ex(obj_pink_enemy))
				image_blend = obj_pink_enemy.c_pink;

			scr_script_delayed(instance_destroy, 3);
		}

		if (i_ex(obj_pink_tension_glow)) {
			with (obj_pink_tension_glow)
				alphamod = 1;
		} else {
			instance_create_depth(0, 0, 0, obj_pink_tension_glow);
		}

		instance_destroy();
	}
}

lifetime++;

if (!i_ex(obj_heart)) {
	instance_destroy();
} else if (lifetime >= maxlifetime && maxlifetime > 0) {
	image_alpha = min(image_alpha, 1);
	image_alpha -= 0.1;

	if (image_alpha <= 0.001)
		instance_destroy();
} else {
	image_alpha = min(image_alpha + 0.1, 1);
}

pulse++;

if (pulse >= 15)
	pulse = 0;
