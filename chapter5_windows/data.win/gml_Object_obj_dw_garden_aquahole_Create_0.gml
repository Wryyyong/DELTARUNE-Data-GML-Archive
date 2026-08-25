layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
layer_set_visible("NPCs", 0);
firsttime = 0;
scr_flag_set_ext(1878, 1, 1);
marker_manager = instance_create(0, 0, obj_plat_marker_sequence_manager);
acttutdialoguer = -4;
bell_fail_con = 0;

bell_jump_failed = function() {
	if (instance_number(obj_plat_pinatabell) < 1)
		exit;

	if (d_plat_exists(0))
		exit;

	bell_fail_con++;

	if (bell_fail_con == 4) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E9* Hahah^1, Kris^1, you're too short!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquahole_slash_Create_0_gml_29_0");
		d_make_plat(0, 10);
	}
};

if (!scr_flag_get_ext(1442, 12, 1))
	marker_manager.register_event(255, 3, bell_jump_failed);

hit_right_bell = 0;

right_bell_hit = function(arg0) {
	if (hit_right_bell == 0) {
		scr_speaker("susie");
		msgsetsubloc(0, "\\E2* Ka-blam!", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_garden_aquahole_slash_Create_0_gml_52_0");
		d_make_plat(0, 10);
	}

	hit_right_bell++;
};
