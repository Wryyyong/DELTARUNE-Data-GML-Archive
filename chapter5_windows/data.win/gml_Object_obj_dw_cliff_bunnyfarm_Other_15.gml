with (peachessign) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (Watch for falling peaches!)/", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_13_0");
		msgnextloc("* (..^1. and don't call them rocks^1. Those aren't plant-themed.)/%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_14_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (farmer) {
	if (myinteract == 3) {
		global.interact = 1;
		var phase = 1 - (global.plot < 390);
		show_debug_message_concat(phase);

		if (phase == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* I'm a humble farmer./", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_61_0");
			msgnextloc("* It's my job to keep vermin away from these crops./", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_62_0");
			var endstring = stringsetloc("* I wonder what I will grow./%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_63_0");
			msgnext(endstring);

			if (talked) {
				scr_speaker("no_name");
				msgset(0, endstring);
			}

			var onhead = false;

			with (obj_dw_cliff_bunnyfarm_bunny) {
				if (held)
					onhead = true;
			}

			scr_debug_print(string(onhead));

			if (sawheadfriend == 0 && onhead == true) {
				scr_speaker("no_name");
				msgsetloc(0, "* Oh..^1. that's vermin./", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_79_0");
				msgnextloc("* I was growing vermin.../", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_80_0");
				msgnextloc("* Guess I'm a vermin farmer now./%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_81_0");
				sawheadfriend = 1;
			} else if (sawheadfriend == 1) {
				scr_speaker("no_name");
				msgsetloc(0, "* Really hope crops don't come and eat my rats./%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_87_0");
				sawheadfriend = 1;
			}
		}

		if (phase == 1) {
			scr_speaker("no_name");
			msgsetloc(0, "* Can't beat them^1, join 'em./%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_96_0");

			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* Bunny ears.. that's 2 in bunny years./%", "obj_dw_cliff_bunnyfarm_slash_Other_15_gml_101_0");
			}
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
