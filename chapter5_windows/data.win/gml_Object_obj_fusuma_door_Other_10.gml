if (!can_open) {
	if (instance_exists(obj_dw_fcastle_foxhunt)) {
		myinteract = 3;
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (One of those doors that requires a certain number of foxes to open.)/", "obj_fusuma_door_slash_Other_10_gml_8_0");
		msgnextsubloc("* (You currently have ~1.)/%", obj_dw_fcastle_foxhunt.foxes_counted, "obj_fusuma_door_slash_Other_10_gml_9_0");
		d_make();
	}

	exit;
}

if (global.facing == 0 || global.facing == 2)
	set_open_state(!state);
