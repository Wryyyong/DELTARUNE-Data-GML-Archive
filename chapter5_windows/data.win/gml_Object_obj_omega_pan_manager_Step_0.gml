angle_1 += angle_change;
angle_2 += angle_change;
angle_3 += angle_change;
pan_distance_offset = 6 * cos(global.time * 0.25);
pan_distance = 120 + pan_distance_offset;
pan_offset = -32 - (32 * sin(global.time * 0.125));
update_pans();
timer++;

if (timer == 25) {
	with (ds_list_find_value(pan_list, 0))
		fogdraw = 1;
}

if (timer == 35) {
	var cur_pan = ds_list_find_value(pan_list, 0);

	with (cur_pan) {
		image_index = 1;
		var px = x + lengthdir_x(60, image_angle + 160);
		var py = y + lengthdir_y(60, image_angle + 160);

		for (a = 0; a < 3; a++) {
			with (scr_fire_bullet(px + lengthdir_x(-24 + (24 * a), image_angle + 160), py + lengthdir_y(-24 + (24 * a), image_angle + 160), obj_omega_pan_fire, image_angle + 90, 9, spr_bullet_green_flame)) {
				mask_index = spr_bullet_green_flame_mask;
				image_angle = direction + 90;
				movedir = direction;
				gravity_direction = direction;
				gravity = -0.3;

				if (other.a == 1)
					speed += 2;

				image_xscale = 2;
				image_yscale = 1;
				scr_lerpvar("image_xscale", 2.5, 1.5, 8);
				scr_lerpvar("image_yscale", 0.75, 1.5, 8);
				depth = other.depth + 1;
				sidemove = -3 + (3 * other.a) + random_range(-0.5, 0.5);
			}
		}

		scr_script_delayed(scr_var, 8, "image_index", 0);
	}

	ds_list_add(pan_list, ds_list_find_value(pan_list, 0));
	ds_list_delete(pan_list, 0);
	timer = 0;
}
