fusuma_bg = scr_parallax_background_distance_vtile(6152, 0, 0, 0, 0.5, 16043000, 70);
layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
scr_plat_assetlayer("FLOOR_HIGHLIGHT", true);

with (obj_plat_asset) {
	if (flat)
		fade = 1;
}

con = 0;
timer = 0;
init = 0;
doorinteract = -4;
doorcon = 0;
stuckcon = 0;
stucktimer = 0;
conspiracy_scattered = false;
concon = 0;
_ROOM_FLAG = 1317;
_BIT_SIGNERY = 3;
_BIT_RALSEITALK = 9;
_BIT_STOOD_RALSEI = 14;
_BIT_SIGN_EXPLODED = 15;
ralseicon = 0;

if (scr_flag_get_ext(_ROOM_FLAG, _BIT_RALSEITALK) == 1)
	ralseicon = -1;

signcon = 0;
signcontimer = 0;
sign_x = 0;
sign_y = 0;
signmarker = -4;
stood_on_ralsei = scr_flag_get_ext(_ROOM_FLAG, _BIT_STOOD_RALSEI);
stood_on_ralsei_memory = false;
explode = false;
coin_collected = scr_flag_get_ext(obj_dw_fcastle_sidepuzzle._ROOM_FLAG, 5);
npc_sign_right = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_right_puzzle_signery, "NPCs", c_lime));
npc_sign_right.marker.image_blend = c_white;

with (npc_sign_right) {
	scr_platswap_init(self, false);
	remx = x;
	marker.visible = 0;
	scr_delay_var("x", x - 1000, 3);
}

scr_setnpclogic(npc_sign_right, {}, function(arg0) {
	if (obj_dw_fcastle_sidepuzzle.explode)
		return -1;

	scr_speaker("no_name");
	msgsetloc(0, "* (As a trick to this puzzle^1, maybe you should stand on Ralsei...)/", "obj_dw_fcastle_sidepuzzle_slash_Create_0_gml_48_0");

	if (!obj_dw_fcastle_sidepuzzle.stood_on_ralsei && scr_flag_get_ext(obj_dw_fcastle_sidepuzzle._ROOM_FLAG, 5) == 1) {
		msgnextloc("* (It's a Boy's Treat for a guy like him.)/", "obj_dw_fcastle_sidepuzzle_slash_Create_0_gml_62_0");
		scr_anyface_next("ralsei", "n");
		msgnextloc("\\En* Well^1, they didn't./%", "obj_dw_fcastle_sidepuzzle_slash_Create_0_gml_64_0");
		obj_dw_fcastle_sidepuzzle.explode = true;
		global.flag[7] = 1;
	} else {
		msgnextloc("* (It's a Boy's Treat for a guy like him.)/%", "obj_dw_fcastle_sidepuzzle_slash_Create_0_gml_49_0");
	}
});
