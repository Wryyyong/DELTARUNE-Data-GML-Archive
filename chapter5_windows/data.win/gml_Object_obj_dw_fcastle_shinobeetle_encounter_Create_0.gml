layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
layer_set_visible("ZEN_STUFF", false);
var tz = findsprite_layer("ZEN_STUFF");

for (var i = 0; i < array_length(tz); i++) {
	var marker = scr_marker_fromasset(tz[i], undefined, 1);

	if (marker.sprite_index == spr_zengarden_tree1)
		marker.depth += 90;

	if (marker.sprite_index == spr_zengarden_tree3)
		marker.depth += 430;
}

con = 0;
timer = 0;
init = 0;
table_marker = -4;
npc_shi_l = -4;
npc_shino_r = -4;

if (global.flag[673] == 1) {
	npc_shino_r = scr_makenpc_fromasset(findsprite(spr_shinobeetle_spare_alone, "NPCs", c_red));
	npc_shino_r.marker.image_blend = c_white;
	scr_setnpclogic(npc_shino_r, {}, function(arg0) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* P-personally^1, I think pirates are cooler than ninjas.../%", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_27_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Seth..^1. wanted us to be ninjas..^1. sneaking around stealthily.../", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_30_0");
			msgnextloc("* But^1, Seth also told us^1, to yell every time we show up.../%", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_31_0");
		}
	});
}

if (global.flag[1454] > 99 && global.flag[672] == 1) {
	npc_shi_l = scr_makenpc_fromasset(findsprite(spr_scarecrow_idle_cowboy, "NPCs", c_lime));
	npc_shi_l.marker.image_blend = c_white;
	scr_setnpclogic(npc_shi_l, {
		alwaysanimate: true,
		animspeed: 0.25
	}, function(arg0) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Watch our training^1! Toodley-kay-yay REPPA KEN!/%", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_41_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* I'm Yellow's disciple^1. Asgore used to be a master of JUSTICE.../", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_44_0");
			msgnextloc("* I'm sure he'll love Yellow's displays of JUSTICE^1, too!/%", "obj_dw_fcastle_shinobeetle_encounter_slash_Create_0_gml_45_0");
		}
	});
}
