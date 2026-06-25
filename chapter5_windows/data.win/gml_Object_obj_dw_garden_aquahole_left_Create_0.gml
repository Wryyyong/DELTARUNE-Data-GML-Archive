layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
layer_set_visible("NPCs", 0);
firsttime = 0;
hit_left_bell = 0;

left_bell_hit = function(arg0) {
	if (hit_left_bell == 2) {
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\EH* Haha^1, it's like a pinata!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquahole_left_slash_Create_0_gml_20_0");
		d_make_plat(0, 10);
	}

	hit_left_bell++;
};
