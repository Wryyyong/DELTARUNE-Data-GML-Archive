if (!i_ex(obj_debug_orangeheartcontroller)) {
	instance_destroy();
	exit;
}

var _bul = 2;

if (!obj_debug_orangeheartcontroller.hitstop) {
	if (active) {
		var _dx, _dy;

		if (breakable) {
			_dx = image_xscale;
			_dy = image_yscale;
			mask_index = spr_pixel_2x;
			image_xscale = 38;
			image_yscale = 32;
		}

		var _height = 0;

		with (obj_orangeheart)
			_height = height;

		if (_height == 0) {
			if (place_meeting(x, y, obj_orangeheart)) {
				if (obj_orangeheart.dashing && breakable) {
					destroyonhit = false;
					active = false;
					deflected = true;
					image_yscale = -_bul * 0.35;
					image_xscale = -_bul * 1.65;

					with (obj_orangeheart_bullet) {
						if (id != other.id && point_distance(x, y, other.x, other.y) < 80) {
							with (scr_marker_ext(x, y, sprite_index, 2, 2, undefined, 0, undefined, depth)) {
								sprite_index = spr_cakesmoke;
								direction = other.direction;
								speed = other.speed;
								var lifetime = 30;
								scr_doom(id, lifetime);
								scr_lerpvar("image_alpha", 1, 0, lifetime);
								orangeheartControlled = true;
							}

							instance_destroy();
						}
					}

					with (obj_lerpvar) {
						if (variable_instance_exists(id, "controller")) {
							if (controller == other.id)
								instance_destroy();
						}
					}

					direction = point_direction(obj_orangeheart.x, obj_orangeheart.y, x, y);

					if (direction <= 180)
						direction = clamp(direction, 0, 45);
					else
						direction = clamp(direction, 315, 360);

					speed = 40;
					image_angle = direction;
					snd_play(snd_swing);
					scr_script_delayed(snd_play, 6, 370, undefined, 1.2);
					do_hit_event();
					do_hitstop(6);
				} else {
					with (obj_orangeheart)
						hurt(other.id);

					if (destroyonhit)
						instance_destroy();
				}
			}
		}

		if (breakable && active) {
			mask_index = sprite_index;
			image_xscale = _dx;
			image_yscale = _dy;
		}
	}

	if (deflected) {
		with (obj_orangeheart_bullet) {
			if (id != other.id && point_distance(x, y, other.x, other.y) < 48) {
				with (scr_marker_ext(x, y, sprite_index, 2, 2, undefined, 0, undefined, depth)) {
					sprite_index = spr_cakesmoke;
					direction = other.direction;
					speed = other.speed;
					var lifetime = 30;
					scr_doom(id, lifetime);
					scr_lerpvar("image_alpha", 1, 0, lifetime);
					orangeheartControlled = true;
				}

				instance_destroy();
			}
		}
	}
}

if (deflected) {
	image_xscale = scr_approach(image_xscale, -_bul, 0.2);
	image_yscale = scr_approach(image_yscale, -_bul, 0.2);

	if (y > (scr_get_box(3) - 20) && vspeed) {
		vspeed *= -1;
		image_yscale = -_bul * 0.35;
		image_xscale = -_bul * 1.65;
	}

	if (y < (scr_get_box(1) + 20) && !vspeed) {
		vspeed *= -1;
		image_yscale = -_bul * 0.35;
		image_xscale = -_bul * 1.65;
	}

	image_angle = direction;
}

if ((x < (camerax() - 40) && left_kill) || (y < (cameray() - 40) && up_kill) || y > (cameray() + 520))
	instance_destroy();

mem_x = x;
mem_y = y;
mem_speed = speed;
