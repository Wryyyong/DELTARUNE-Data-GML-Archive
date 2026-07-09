olddir = image_angle;

with (obj_blue_guidelines) {
	if (point_distance(other.x, other.y, ds_list_find_value(line_list, 0).x, ds_list_find_value(line_list, 0).y) < 8) {
		if (ds_list_find_value(line_list, 0).sprite_index == spr_enemy_blue_flower_reticle) {
			snd_play_pitch(snd_bump, 1.35);
			var randangle = choose(0, 22.5, -22.5);
			grazepoints = 12;

			for (var a = 0; a < 8; a++) {
				with (scr_fire_bullet(ds_list_find_value(line_list, 0).x, ds_list_find_value(line_list, 0).y, obj_regularbullet, (45 * a) + randangle, 9, spr_enemy_blue_bullet_petal, 0, true)) {
					speed -= ((a % 2) * 3);
					image_xscale = 1;
					image_yscale = 4;
					image_angle = direction;
					gravity_direction = direction;
					friction = -0.3;
					scr_lerpvar("speed", speed, 1, 8);
					scr_lerpvar("image_xscale", 1, 2, 8);
					scr_lerpvar("image_yscale", 4, 2, 8);
				}
			}
		}

		with (ds_list_find_value(line_list, 0))
			instance_destroy();

		ds_list_delete(line_list, 0);
		other.direction = point_direction(other.x, other.y, ds_list_find_value(line_list, 0).x, ds_list_find_value(line_list, 0).y);
		var whodat = other.id;

		with (obj_lerpvar) {
			if (target == whodat)
				instance_destroy();
		}

		var diff = angle_difference(ds_list_find_value(line_list, 0).image_angle, whodat.image_angle);
		var modify = 0;

		if (diff > 180)
			modify -= 360;

		if (diff < -180)
			modify += 360;

		with (whodat)
			scr_lerpvar("image_angle", image_angle, ds_list_find_value(other.line_list, 0).image_angle + modify, floor(point_distance(x, y, ds_list_find_value(other.line_list, 0).x, ds_list_find_value(other.line_list, 0).y) / speed) - 1);
	}
}

speed = scr_approach(speed, 5.65, 0.03);
