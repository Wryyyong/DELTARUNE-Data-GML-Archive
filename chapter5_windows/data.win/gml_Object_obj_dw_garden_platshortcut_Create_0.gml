layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
layer_set_visible("NPCs", 0);
npc_zenlooker = scr_makenpc_fromasset(findsprite(spr_npc_zenlooker));

with (npc_zenlooker)
	scr_platswap_init(self, true);

last_mode = 0;
fought_combat = false;
zenlooker_stays = false;

on_combat_beaten = function(arg0) {
	if (zenlooker_stays)
		exit;

	if (arg0) {
		with (npc_zenlooker) {
			with (marker)
				instance_destroy();

			instance_destroy();
		}
	} else if (!zenlooker_stays) {
		with (npc_zenlooker) {
			with (marker)
				instance_destroy();

			instance_destroy();
		}
	}
};

scr_setnpclogic(npc_zenlooker, {}, function(arg0) {
	if (arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Stop talking to me I'm trying to clap with both one hands at once/", "obj_dw_garden_platshortcut_slash_Create_0_gml_42_0");
		msgnextloc("* I'm in here min-maxing my zen^1, trying to be the next delay lama/", "obj_dw_garden_platshortcut_slash_Create_0_gml_43_0");
		msgnextloc("* And you guys are talking to me like I'm the frikking Ice Beam/", "obj_dw_garden_platshortcut_slash_Create_0_gml_44_0");
		msgnextloc("* Now go and don't come back until your enlightened..^6. binch/%", "obj_dw_garden_platshortcut_slash_Create_0_gml_45_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* I'm Zenlooker^1. I'm patterned after the world's greatest looker/", "obj_dw_garden_platshortcut_slash_Create_0_gml_48_0");
		msgnextloc("* I was up here doing one hand clapping type crap until you came and were like/", "obj_dw_garden_platshortcut_slash_Create_0_gml_49_0");
		msgnextloc("* AAA LALALA reappearing blocks!!^1! AAA LALALA funny secret!!!/", "obj_dw_garden_platshortcut_slash_Create_0_gml_50_0");
		msgnextloc("* How bout you go home and try doing a 100`% run of your shower/%", "obj_dw_garden_platshortcut_slash_Create_0_gml_51_0");
	}
});
