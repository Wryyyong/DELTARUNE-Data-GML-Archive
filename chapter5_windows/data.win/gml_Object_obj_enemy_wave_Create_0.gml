enemies = [];
con = 0;

add_enemy = function(arg0, arg1, arg2) {
	array_push(enemies, [arg0, arg1, arg2]);
};

spawn_timer = 0;
enemy_spawn_queue = [];

start_wave = function() {
	con = 1;

	with (obj_platmarker_enemywave)
		wave_started(other.extflag);

	scr_debug_print("starting wave: " + extflag);
	spawn_timer = spawn_delay;

	if (clear_flag >= 0 && global.flag[clear_flag] >= clear_flag_value) {
		end_wave();
	} else {
		with (obj_flower_spawner) {
			if (enemy_wave == other.extflag) {
				extflag = other.extflag;
				var inserted = 0;

				for (var i = 0; i < array_length(other.enemy_spawn_queue); i++) {
					var elem = other.enemy_spawn_queue[i];

					if (elem.enemy_wave_spawn_priority > enemy_wave_spawn_priority) {
						array_insert(other.enemy_spawn_queue, i, self);
						inserted = 1;
						break;
					}
				}

				if (!inserted)
					array_push(other.enemy_spawn_queue, self);
			}
		}

		for (var i = 0; i < array_length(enemies); i++) {
			with (instance_create(x + enemies[i][1], y + enemies[i][2], obj_flower_spawner)) {
				obj_index = other.enemies[i][0];
				extflag = other.extflag;
			}
		}
	}
};

end_wave = function() {
	con = 2;

	if (clear_flag >= 0)
		global.flag[clear_flag] = max(clear_flag_value, global.flag[clear_flag]);

	if (time_limit == 0)
		con = 3;

	scr_debug_print("finished wave: " + extflag);

	with (obj_platmarker_enemywave)
		wave_ended(other.extflag);

	var nextwave = "";
	var is_in_combat = trigger_activated == "";

	with (obj_plat_combatstarter) {
		for (var i = 0; i < array_length(enemy_wave_extflags); i++) {
			if (i < (array_length(enemy_wave_extflags) - 1) && enemy_wave_extflags[i] == other.extflag) {
				nextwave = enemy_wave_extflags[i + 1];
				wave_index++;
				break;
			}
		}
	}

	if (nextwave != "") {
		with (obj_enemy_wave) {
			if (extflag == nextwave)
				scr_script_delayed(start_wave, 30);
		}
	} else if (is_in_combat) {
		with (obj_plat_combatstarter)
			scr_script_delayed(endcombat, 30);
	}

	with (obj_plat_camera) {
		if (other.camera_x_move_on_clear != 0)
			scr_lerpvar("x", x, x + other.camera_x_move_on_clear, 15, 2, "inout");

		if (other.camera_y_move_on_clear != 0)
			scr_lerpvar("y", y, y + other.camera_y_move_on_clear, 15, 2, "inout");
	}

	on_wave_end();
};

on_wave_end = function() {
};
