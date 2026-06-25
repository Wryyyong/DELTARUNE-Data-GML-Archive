layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
vinestate = 0;
cutscenecon = 0;

if (global.plot >= 310)
	cutscenecon = -1;

prevtrackpos = 0;
ambient_writer = -4;
npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_idle, undefined, c_red));
npc_aqua = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_idle, undefined, c_red));
layer_set_visible("NPCs", 0);

if (cutscenecon == -1) {
	npc_seth.visible = 0;
	npc_aqua.visible = 0;
}

ralseiplatprogress = 0;
cancel_ralseiplat = 0;
marker_manager = instance_create(0, 0, obj_plat_marker_sequence_manager);
acttutdialoguer = -4;
room_state_flag = 1731;
flowery_dollars_flagbit = 1;
first_act_flagbit = 2;
second_act_flagbit = 3;
third_act_flagbit = 4;
combat_flagbit = 5;
flowerydollarscon = scr_get_bitmask_value(global.flag[room_state_flag], flowery_dollars_flagbit, 1);

if (flowerydollarscon == 1)
	flowerydollarscon = -1;

first_act_con = scr_get_bitmask_value(global.flag[room_state_flag], first_act_flagbit, 2);
combat_con = scr_get_bitmask_value(global.flag[room_state_flag], combat_flagbit, 2);

ledge_1 = function() {
	if (d_plat_exists(0))
		exit;

	if (first_act_con == 0) {
		first_act_con = 1;
		scr_speaker("susie");
		msgsetsubloc(0, "\\EK* Damn^1, why'd they make cliffs this tall!?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Create_0_gml_53_0");
		scr_anyface_next("ralsei", "J");
		msgnextsubloc("\\EJ* Hmm^1, what's that hook-shaped vine?", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Create_0_gml_55_0");
		msgnextsubloc("\\E2* (Kris^1, you can ACT with ~1...!)", scr_get_input_name(6), (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_cutdown_tutorial_slash_Create_0_gml_56_0");
		acttutdialoguer = d_make_plat(0, 2, [-1, -1, -2]);
	}
};

second_act_con = scr_get_bitmask_value(global.flag[room_state_flag], second_act_flagbit, 2);
third_act_con = scr_get_bitmask_value(global.flag[room_state_flag], third_act_flagbit, 2);
marker_manager.register_event(255, 2, ledge_1);
post_cutscene_talking_con = 0;
post_cutscene_talking_timer = 0;
