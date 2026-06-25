layer_set_visible("debug_assets", 0);
con = 0;
timer = 0;
init = 0;
PROGRESS_FLAG = 1818;
_SHORTCUT_BIT = 0;
_DOOR_TALK_BIT = 2;
scr_flag_set_ext(1878, 2, 1);
cutscenecon = 0;
PINK_FLAG = 1846;
scr_flag_set_ext(PROGRESS_FLAG, _SHORTCUT_BIT, 1);
myinteract = 0;
talked = scr_flag_get_ext(PROGRESS_FLAG, _DOOR_TALK_BIT);

check_door = function() {
	if (cutscenecon != 0)
		exit;

	with (obj_dw_fcastle_top_pinkdoor) {
		if (myinteract > 0)
			exit;

		var has_mysterykey = scr_keyitemcheck(32);
		global.interact = 1;
		myinteract = 3;

		if (has_mysterykey) {
			with (obj_dw_fcastle_top_pinkdoor) {
				cutscenecon = 5;
				myinteract = 0;
			}

			return -1;
		} else if (talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* (It's a mysteriously colored door...)/", "obj_dw_fcastle_top_pinkdoor_slash_Create_0_gml_45_0");
			msgnextloc("* (It's locked.)/%", "obj_dw_fcastle_top_pinkdoor_slash_Create_0_gml_46_0");
			d_make();
		} else {
			with (obj_dw_fcastle_top_pinkdoor) {
				cutscenecon = 1;
				myinteract = 0;
			}

			return -1;
		}
	}
};

doorinteract = -4;
