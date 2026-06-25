if (!global.pause_plat) {
	animtimer++;
	wingtimer++;
}

if (init == 0) {
	init = true;

	for (var i = 0; i < array_length(enemy_wave_extflags); i++) {
		var wave = enemy_wave_extflags[i];

		with (obj_flower_spawner) {
			if (enemy_wave == wave)
				array_push(other.colors, image_blend);
		}
	}

	if (array_length(colors) == 0)
		array_push(colors, 16777215);
}

if (con == 0 && victoryflag > 0 && scr_flag_get_ext(victoryflag, victoryflagbit) == 1) {
	on_beaten(true);
	con = 2;
}

if (con == 0 && hostile) {
	if (i_ex(obj_plat_player)) {
		if (point_distance(xstart, ystart * 2, obj_plat_player.x, obj_plat_player.y * 2) < 260) {
			con = 1;
		} else {
			chasetimer = lerp(chasetimer, -1, 0.1);

			if (chasetimer > 0) {
				speed *= 0.9;
			} else {
				direction = point_direction(x, y, xstart, ystart);

				if (point_distance(x, y, xstart, ystart) < 16) {
					speed = 0;
					x = xstart;
					y = ystart;
					chasetimer = -1;
				} else {
					speed = lerp(speed, 8, 0.1);
				}
			}
		}
	}
}

if (con == 1) {
	shatter();
	con = 1.1;
	scr_delay_var("con", 1.2, 30);
	var genm = scr_genmarker(camera_target);

	if (genm != -4) {
		with (obj_plat_camera) {
			cutscene = 1;
			scr_lerpvar("x", x, genm.x, 30);
			scr_lerpvar("y", y, genm.y, 30);
		}

		scr_plat_barrier_enable();
	}
}

if (con == 1.2) {
	con = 2;

	if (array_length(enemy_wave_extflags) > 0) {
		var extf = enemy_wave_extflags[0];
		var wave_started = false;

		with (obj_enemy_wave) {
			if (extflag == extf) {
				start_wave();
				wave_started = true;
				break;
			}
		}

		if (!wave_started)
			scr_debug_print("Enemy wave not found: " + extf);
	} else {
		scr_debug_print("No enemy waves configured for combat encounter.");
	}
}
