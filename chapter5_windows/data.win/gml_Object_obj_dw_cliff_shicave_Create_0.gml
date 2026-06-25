layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
shi_whack = 0;
npc_sign = -4;
npc_shi = -4;
npc_sign_not = -4;
npc_sign = scr_marker_fromasset(findsprite(spr_dw_scarecrow_not_enemy_sign));
npc_shi = scr_makenpc_fromasset(findsprite(spr_scarecrow_idle_farmer));
npc_shi.marker.resettimer = 0;

with (npc_sign) {
	scr_platswap_init(self, true);
	image_speed = 0;

	if (global.lang == "ja")
		sprite_index = spr_dw_scarecrow_not_enemy_sign_ja;
}

with (npc_shi) {
	scr_platswap_init(self, true);

	with (marker)
		scr_platswap_init(self);
}

with (npc_sign_not)
	scr_darksize();

global.flag[20] = 0;
draw_shi_aura = false;
scr_setnpclogic(npc_shi, {}, function(arg0) {
	if (obj_dw_cliff_shicave.con == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Would you hate me if I was actually an enemy?/", "obj_dw_cliff_shicave_slash_Create_0_gml_59_0");
		global.choicemsg[0] = stringsetloc("#I would#hate you", "obj_dw_cliff_shicave_slash_Create_0_gml_61_0");
		global.choicemsg[1] = stringsetloc("#I would#not mind", "obj_dw_cliff_shicave_slash_Create_0_gml_62_0");
		msgnext("\\C2 ");
		return 1;
	} else if (obj_dw_cliff_shicave.con == 1) {
		scr_speaker("no_name");
		msgsetloc(0, "* Got it.../%", "obj_dw_cliff_shicave_slash_Create_0_gml_67_0");
	} else if (obj_dw_cliff_shicave.con == 2) {
		scr_speaker("no_name");
		msgsetloc(0, "* Got it.../%", "obj_dw_cliff_shicave_slash_Create_0_gml_70_0");
	} else if (obj_dw_cliff_shicave.con == 3) {
		con = 5.1;
		timer = 0;
		global.interact = 1;
		return -2;
	} else if (obj_dw_cliff_shicave.con == 4) {
		con = 5;
		timer = 0;
		global.interact = 1;
		return -2;
	}
}, function() {
	if (global.choice == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Ha ha..^1. good thing I'm not an enemy then./%", "obj_dw_cliff_shicave_slash_Create_0_gml_85_0");
		obj_dw_cliff_shicave.con = 1;
		return 0;
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* R-Really...?/", "obj_dw_cliff_shicave_slash_Create_0_gml_90_0");
		msgnextloc("* ..^1. just to be clear^1, I'm not an enemy./%", "obj_dw_cliff_shicave_slash_Create_0_gml_91_0");
		obj_dw_cliff_shicave.con = 2;
		return 0;
	}
});
