if (con < 0)
	exit;

if (con == 0) {
	var triggered = false;

	with (_trigger) {
		if (place_meeting(x, y, obj_mainchara))
			triggered = true;
	}

	if (triggered) {
		if (scr_litemcheck(19) == 1) {
			con = 1;
		} else {
			con = -1;

			with (_trigger)
				instance_destroy();
		}
	}
}

if (con == 1 && global.interact == 0 && !d_ex()) {
	con = 5;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Your inventory feels lighter.)/", "obj_room_schoollobby_slash_Step_0_gml_29_0");
	msgnextloc("* (Also^1, there are crumbs around your face for some reason.)/%", "obj_room_schoollobby_slash_Step_0_gml_30_0");
	d_make();
}

if (con == 5 && !d_ex()) {
	con = -1;
	global.interact = 0;
	scr_litemremove(19);
	scr_flag_set(1467, 1);

	with (_trigger)
		instance_destroy();
}
