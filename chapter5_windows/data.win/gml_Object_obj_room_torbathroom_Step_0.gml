if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 12;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Yes", "scr_text_slash_scr_text_gml_2194_0");
	global.choicemsg[1] = stringsetloc("#No", "scr_text_slash_scr_text_gml_2195_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a toilet.^1)&* (Flush it?)/", "scr_text_slash_scr_text_gml_2198_0");
	msgnext("\\C2");
	d_make();
}

if (con == 12 && global.choice != -1) {
	k_d(3);

	if (global.choice == 0) {
		con = 60;
	} else {
		con = 100;
		scr_speaker("no_name");
		msgsetloc(0, "* (It's good to conserve water.)/%", "scr_text_slash_scr_text_gml_2219_0");
		d_make();
	}
}

if (con == 60 && !d_ex()) {
	snd_pause(global.currentsong[1]);
	snd_play(snd_toilet);
	con = 61;
	alarm[0] = 30;
}

if (con == 62 && !d_ex()) {
	con = 63;
	specflush = 0;
	snd_play(snd_won);
	flush += 1;

	if (flush == 3)
		specflush = 1;

	if (flush == 6)
		specflush = 2;

	if (flush == 9)
		specflush = 3;

	var flush_text = stringsetloc("* (You flushed the toilet!)/", "obj_room_torbathroom_slash_Step_0_gml_61_0");
	scr_speaker("no_name");
	msgset(0, flush_text + "%");
	d_make();

	if (scr_flag_get(1435) == 0) {
		if (specflush > 0) {
			if (scr_flag_get(1436) == 0)
				scr_flag_set(1436, 1);
		}
	} else if (scr_flag_get(1435) == 2) {
		if (scr_flag_get(1436) == 1)
			scr_flag_set(1436, 2);
	} else if (scr_flag_get(1439) == 0) {
		if (scr_litemcheck(19) == 1) {
			scr_speaker("no_name");
			msgset(0, flush_text);
			scr_anyface_next("toriel", "5");
			msgnextloc("\\E5* KRIS!!^1! DON'T FLUSH MY TOAST!!!/%", "obj_room_torbathroom_slash_Step_0_gml_93_0");
			d_make();
		}
	}
}

if (con == 63 && !d_ex()) {
	snd_resume(global.currentsong[1]);
	con = 100;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 22;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Open", "obj_room_torbathroom_slash_Step_0_gml_117_0");
	global.choicemsg[1] = stringsetloc("#Do not", "obj_room_torbathroom_slash_Step_0_gml_118_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (Deodorant cupboard.)/", "obj_room_torbathroom_slash_Step_0_gml_123_0");
	msgnext("\\C2");
	d_make();
}

if (con == 22 && global.choice != -1) {
	k_d(3);

	if (global.choice == 0) {
		con = 24;
		global.msc = -99;
		global.choice = -1;
		global.choicemsg[0] = stringsetloc("#Gotta...#Smell...Good...", "obj_room_torbathroom_slash_Step_0_gml_139_0");
		global.choicemsg[1] = stringsetloc("#Don't#\"Gotta Smell\"", "obj_room_torbathroom_slash_Step_0_gml_140_0");
		global.choicemsg[2] = stringset("");
		global.choicemsg[3] = stringset("");
		scr_speaker("no_name");
		msgsetloc(0, "* (Even though your body is still weak and overexerted...)/", "obj_room_torbathroom_slash_Step_0_gml_145_0");

		if (scr_flag_get(1446) == 0)
			msgnextloc("* (Will you still make it your priority to look at deodorant?)/", "obj_room_torbathroom_slash_Step_0_gml_149_0");
		else
			msgnextloc("* (Will you still make it your second priority to look at deodorant?)/", "obj_room_torbathroom_slash_Step_0_gml_152_0");

		msgnextloc("* (Pizza flavored deodorant^1, with a cartoon mascot?)/", "obj_room_torbathroom_slash_Step_0_gml_155_0");
		msgnext("\\C2");
		d_make();
	} else {
		con = 100;
	}
}

if (con == 24 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		if (scr_flag_get(1447) == 0)
			scr_flag_set(1447, 1);

		scr_speaker("no_name");
		msgsetloc(0, "* (\"Gotta smell good\" means not looking inside.)/%", "obj_room_torbathroom_slash_Step_0_gml_177_0");
		d_make();
	}
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Green apple shampoo.)/", "obj_room_torbathroom_slash_Step_0_gml_190_0");
	msgnextloc("* (..^1. you wonder if Susie would recognize you if you changed to a different fruit.)/%", "obj_room_torbathroom_slash_Step_0_gml_191_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_text(1455);
	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
