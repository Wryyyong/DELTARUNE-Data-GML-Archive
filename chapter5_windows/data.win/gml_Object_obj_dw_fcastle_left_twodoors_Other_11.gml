with (bluedoor) {
	with (npc) {
		if (myinteract == 3) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (The door is locked with a blue keyhole.)/%", "obj_dw_fcastle_left_twodoors_slash_Other_11_gml_10_0");

			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* (The door is locked with a blooky hole..^1. not.)/%", "obj_dw_fcastle_left_twodoors_slash_Other_11_gml_15_0");
			}

			d_make();
			myinteract = 999;
			talked++;
		}

		if (myinteract == 999 && !d_ex()) {
			myinteract = 0;
			global.interact = 0;
		}
	}
}

with (yellowdoor) {
	with (npc) {
		if (myinteract == 3) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (The door is locked with a yellow keyhole.)/%", "obj_dw_fcastle_left_twodoors_slash_Other_11_gml_35_0");

			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* (There's nothing funny about the door.)/%", "obj_dw_fcastle_left_twodoors_slash_Other_11_gml_40_0");
			}

			d_make();
			myinteract = 999;
			talked++;
		}

		if (myinteract == 999 && !d_ex()) {
			myinteract = 0;
			global.interact = 0;
		}
	}
}
