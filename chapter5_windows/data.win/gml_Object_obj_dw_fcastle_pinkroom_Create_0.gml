layer_set_visible("CUT_ASSETS", 0);
layer_set_visible("debug_assets", 0);
layer_set_visible("NPCs", false);
con = 0;
timer = 0;
init = 0;
path_layer_alpha = 0;
cuttimer = 0;
ora_actor = -4;
orange_jump = 0;
orange_cooldown = 0;
orange_shake = 0;
PROGRESS_FLAG = 1818;
_SHORTCUT_BIT = 0;
_DOOR_TALK_BIT = 1;
cutscenecon = 0;
PINK_FLAG = 1846;

if (scr_flag_get_ext(PROGRESS_FLAG, _SHORTCUT_BIT) == 0)
	scr_flag_set_ext(PROGRESS_FLAG, _SHORTCUT_BIT, 1);

path_alpha_set = function() {
	if (event_type == ev_draw) {
		if (event_number == 0) {
			with (obj_dw_fcastle_pinkroom) {
				shader_replace_simple_set_hook(33);
				shader_set_uniform_f(u_alpha, path_layer_alpha);
			}
		}
	}
};

path_layer_reset = function() {
	if (event_type == ev_draw) {
		if (event_number == 0)
			shader_replace_simple_reset_hook();
	}
};

path_layer = layer_get_id("TILES_Newpath");
u_alpha = shader_get_uniform(shd_alpha, "alpha");
layer_shader(path_layer, 33);
layer_script_begin(path_layer, path_alpha_set);
myinteract = 0;
ferrol = -4;
seenferrol = scr_flag_get_ext(1762, 1, 2);

if (global.flag[PINK_FLAG] >= 2) {
	if (seenferrol)
		instance_create_depth(0, 0, 0, obj_dw_fcastle_pinkroom_ferrol);
}
