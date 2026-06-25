layer_set_visible("NPCs", 0);
layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(true, true);

con = 0;
timer = 0;
init = 0;

with (obj_mainchara)
	bg = 1;

if (global.plot >= 400) {
	npc_sheary = scr_makenpc_fromasset(findsprite(spr_scissordancer_spinning, "NPCs"));
	npc_sheary.marker.image_blend = c_white;
	var mark = scr_marker_fromasset(findsprite(spr_blue_stage_marker, "NPCs"));
	mark.depth = 900000;
	scr_setnpclogic(npc_sheary, {
		animspeed: 0.25,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* (She's placing a survey marker where Asgore got abducted.)/%", "obj_dw_garden_cliffexit_slash_Create_0_gml_25_0");
	});
}
