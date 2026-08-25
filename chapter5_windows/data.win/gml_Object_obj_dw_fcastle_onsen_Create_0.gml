layer_set_visible("NPCs", 0);
layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
timer = 0;
init = 0;
npc_seth = -4;

if (global.flag[1454] >= 100 && (global.flag[1455] % 100) == 0) {
	npc_seth = scr_makenpc_fromasset(findsprite(spr_seth_underwater, "NPCs"));
	npc_seth.marker.image_blend = c_white;
	book_marker = scr_marker_fromasset(findsprite(spr_dw_fcastle_dangerous_platforming_sethbook, "NPCs"));
	book_marker.image_speed = 0;
	scr_miniface_init_flowers();
	scr_setnpclogic(npc_seth, {}, function(arg0) {
		if (arg0) {
			scr_speaker("seth");
			msgsetsubloc(0, "~1* A hose is perfectly fine~2for a flower^1, but.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_onsen_slash_Create_0_gml_23_0");
			msgnextsubloc("~1* ..^1. shouldn't he..^1. be able~2to use something else?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_onsen_slash_Create_0_gml_24_0");
		} else {
			scr_speaker("seth");
			msgsetsubloc(0, "~1* Asgore..^1. wouldn't it be~2nice.../", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_onsen_slash_Create_0_gml_27_0");
			msgnextsubloc("~1* ..^1. if he could have~2a hot bath of his own~2every day?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_onsen_slash_Create_0_gml_28_0");
		}
	});
}
