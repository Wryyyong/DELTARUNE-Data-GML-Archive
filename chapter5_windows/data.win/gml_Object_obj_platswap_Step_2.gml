if (plat_init == 0) {
	plat_init = 1;

	if (!instance_exists(obj_darkcontroller))
		scr_debug_print("DARKCONTROLLER MISSING.");

	if (starting_mode != 0) {
		transition_timemax = 1;

		if (starting_mode == 2) {
			mode = 1;
			instance_create_depth(obj_mainchara.x + 19, obj_mainchara.y + 38, 2000, obj_plat_player);
			obj_plat_player.x = obj_mainchara.x + 19;
			obj_plat_player.y = obj_mainchara.y + 38;

			with (obj_plat_player) {
				if (global.plat_vspeed != -999) {
					vspeed = global.plat_vspeed;
					global.plat_vspeed = -999;
				}

				if (global.plat_hspeed != -999) {
					hspeed = global.plat_hspeed;
					global.plat_hspeed = -999;
				}
			}
		}

		event_user(0);

		with (obj_plat_player) {
			image_xscale = 2 * other.starting_mode;

			if (vspeed < 0)
				jump_boost = true;

			fallen_in_pit = false;
		}

		with (obj_plat_camera)
			update_camera();

		with (instance_create(0, 0, obj_marker)) {
			image_blend = c_black;
			image_xscale = room_width;
			image_yscale = room_height;
			depth = -999;
			sprite_index = spr_pxwhite;
			scr_doom(self, 1);
		}

		starting_mode = 0;
		transition_timemax = 20;
	}
}

var transition_time_delay = 0;

if (transition_timemax == 20 && mode == 1)
	transition_time_delay = 8;

var mult = 0;

if (mode == 1)
	mult = 1 - ((transition_time - transition_time_delay) / transition_timemax);
else
	mult = (transition_time - transition_time_delay) / transition_timemax;

mult = clamp(mult, 0, 1);
var targetscale = 1;

if (instance_exists(obj_plat_floortex))
	targetscale = 0.1;

mult = scr_ease_inout(mult, 3);
__transition_yscale[0] = mult;
__transition_yscale[1] = lerp(1, targetscale, mult);

if (transition_time >= 0) {
	var t = clamp01(1 - ((transition_time - transition_time_lerp_offset) / current_transition_timemax));
	var _ease = scr_ease_inout(t, 3);
	var arrlen = array_length(transition_info);

	for (var i = 0; i < arrlen; i++) {
		if (instance_exists(transition_info[i].object)) {
			var ti = transition_info[i];
			variable_instance_set(ti.object, ti.var_name, lerp(ti.start_value, ti.target_value, _ease));
		}
	}
}

with (obj_plat_vertical_floor_grass_strip) {
	yscale = mult;
	yscale_mult = other.__transition_yscale[1];

	if (mult < 0.05)
		depth = 40000;
	else
		depth = remdepth;
}
