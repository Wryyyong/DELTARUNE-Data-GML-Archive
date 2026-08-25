if (con == 0 && trigger_activated != "" && scr_trigcheck_ext(trigger_activated, 912))
	start_wave();

if (con == 1) {
	var enmcount = 0;
	var all_gone = true;

	with (obj_flower_enmparent) {
		if (extflag == other.extflag) {
			all_gone = false;
			enmcount++;
		}
	}

	if (!global.pause_plat && array_length(enemy_spawn_queue) > 0) {
		if (enmcount < concurrent_enemy_limit)
			spawn_timer++;

		if (spawn_timer >= spawn_delay) {
			spawn_timer -= spawn_delay;
			var enemy = enemy_spawn_queue[0];
			enemy.activate = true;
			array_delete(enemy_spawn_queue, 0, 1);
		}
	}

	if (all_gone) {
		with (obj_flower_spawner) {
			if (extflag == other.extflag) {
				all_gone = false;
				break;
			}
		}
	}

	if (all_gone) {
		with (obj_flower_respwn) {
			if (extflag == other.extflag) {
				all_gone = false;
				break;
			}
		}
	}

	if (time_limit > 0) {
		time_limit--;

		if (time_limit == 0) {
			with (obj_flower_enmparent) {
				if (extflag == other.extflag) {
					hp = 0;
					instance_destroy();
				}
			}
		}
	}

	if (all_gone)
		end_wave();
}
