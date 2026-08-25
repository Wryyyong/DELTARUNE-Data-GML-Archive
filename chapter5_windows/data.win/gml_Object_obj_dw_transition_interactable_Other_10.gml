talking = 0;

if (global.chapter == 5 && global.plot >= 90)
	talking = 1;

if (talking == 0) {
	if (!instance_exists(obj_persistentfadein)) {
		myinteract = 1;
		global.interact = 1;
		con = 1;
	}
}

if (talking == 1) {
	global.interact = 1;
	talking = 2;
	myinteract = 3;

	if (talked == 0) {
		scr_speaker("susie");
		msgsetloc(0, "\\EM* (Noelle is waiting..^1. we can't go back now.)/%", "obj_dw_transition_interactable_slash_Other_10_gml_20_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\EH* (You didn't forget something in your junk ball!)/%", "obj_dw_transition_interactable_slash_Other_10_gml_24_0");
	}

	d = d_make();
	talked++;
}
