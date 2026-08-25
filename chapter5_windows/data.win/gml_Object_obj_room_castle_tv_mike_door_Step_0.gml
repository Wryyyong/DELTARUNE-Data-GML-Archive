if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 12;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Knock#lightly", "obj_room_castle_tv_mike_door_slash_Step_0_gml_15_0"), stringsetloc("#Don't knock", "obj_room_castle_tv_mike_door_slash_Step_0_gml_16_0"), stringset(""), stringset("")];
	scr_speaker("no_name");

	if (scr_flag_get(1695) == 0 && scr_flag_get(1854) == 0) {
		scr_flag_set(1854, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* (Michaeldoor.)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_28_0");
		msgnextloc("* (You had a strange gut feeling^1. That whatever's inside the door today...)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_29_0");
		msgnextloc("* (Probably wouldn't make sense unless you had been inside yesterday.)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_30_0");
	} else {
		msgsetloc(0, "* (Michaeldoor...)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_33_0");
	}

	msgnextloc("* (Knock?)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_35_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 0;
}

if (con == 12 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 13;
		scr_delay_var("con", 14, 30);
		snd_play(snd_knock);
		scr_fadeout(30);
		mus_volume(global.currentsong[1], 0, 30);
		scr_speaker("no_name");
		msgsetloc(0, "* (Knock knock knock...)/%", "obj_room_castle_tv_mike_door_slash_Step_0_gml_59_0");
		var d = d_make();
		d.side = 0;
	} else if (global.choice == 1) {
		scr_speaker("no_name");
		msgsetloc(0, "* (Resisted the temptation of Michael.)/%", "obj_room_castle_tv_mike_door_slash_Step_0_gml_65_0");
		var d = d_make();
		d.side = 0;
	}
}

if (con == 14 && !d_ex()) {
	con = -1;
	scr_flag_set(1771, 1);
	snd_free_all();
	room_goto(room_dw_castle_tv_mike);
	exit;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 22;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Knock#Gloobily", "obj_room_castle_tv_mike_door_slash_Step_0_gml_93_0"), stringsetloc("#Don't knock", "obj_room_castle_tv_mike_door_slash_Step_0_gml_94_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* (Michaeldoor.)/", "obj_room_castle_tv_mike_door_slash_Step_0_gml_100_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 0;
}

if (con == 22 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		con = 23;
		scr_delay_var("con", 24, 30);
		scr_fadeout(30);
		mus_volume(global.currentsong[1], 0, 30);
	} else if (global.choice == 1) {
		scr_speaker("no_name");
		msgsetloc(0, "* (Resisted the temptation of Glooby.)/%", "obj_room_castle_tv_mike_door_slash_Step_0_gml_123_0");
		var d = d_make();
		d.side = 0;
	}
}

if (con == 24 && !d_ex()) {
	scr_flag_set(1771, 2);
	snd_free_all();
	con = -1;
	room_goto(room_dw_castle_tv_mike);
	exit;
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
