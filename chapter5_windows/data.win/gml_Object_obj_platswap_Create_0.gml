enum UnknownEnum {
	Value_0
}

y_ground = obj_plat_floortex.y;
floortex_generated = false;
mode = 0;
transition_time = -1;
transition_timemax = 20;
sound_cooldown = 30;
current_transition_timemax = transition_timemax;
transition_time_lerp_offset = 0;
transition_info = [];

if (!variable_global_exists("start_in_platmode"))
	global.start_in_platmode = UnknownEnum.Value_0;

starting_mode = global.start_in_platmode;
plat_init = 0;
spawn_delay = 0;
floor_obj = 650;

with (floor_obj)
	other.yscale_open = image_yscale;

prop_player = -4;
__transition_yscale = [0, 0];

if (instance_exists(obj_plat_floor)) {
	with (obj_plat_floor) {
		visible = 0;

		if (object_index != asset_get_index("obj_plat_block") && object_index != asset_get_index("obj_plat_floor"))
			visible = 1;
	}
}
