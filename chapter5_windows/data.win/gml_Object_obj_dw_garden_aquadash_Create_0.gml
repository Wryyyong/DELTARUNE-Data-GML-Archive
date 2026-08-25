turnofflayers("NPCs");
turnofflayers("CUT");
turnofflayers("DEBUG");
con = 0;
timer = 0;
init = 0;
boatshine = -4;

if (global.plot >= 281)
	event_user(0);

if (global.plot >= 300) {
	npc_shrubbery = scr_makenpc_fromasset(findsprite(spr_flowery_bush, "NPCs"));
	npc_shrubbery.dialogue_side = 0;
	scr_setnpclogic(npc_shrubbery, {}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* (Shrubbery^1. It's conveniently shaped^1, but not conveniently placed.)/%", "obj_dw_garden_aquadash_slash_Create_0_gml_23_0");
	});
}
