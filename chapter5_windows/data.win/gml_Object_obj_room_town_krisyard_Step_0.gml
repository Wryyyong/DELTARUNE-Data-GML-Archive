if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (scr_havechar("susie")) {
		scr_speaker("susie");
		msgsetloc(0, "\\EK* Pretty sure there's no Festival in your house./%", "obj_room_town_krisyard_slash_Step_0_gml_14_0");
	} else {
		con = 90;
		scr_text(1455);
	}

	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	scr_text(1455);
	d_make();
}

if (con == 90 && !d_ex()) {
	con = -1;
	global.interact = 0;
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
