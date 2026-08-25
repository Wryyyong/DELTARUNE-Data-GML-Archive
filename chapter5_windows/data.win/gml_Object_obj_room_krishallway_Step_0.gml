if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Locked.)/%", "obj_room_krishallway_slash_Step_0_gml_12_0");
	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Your eyes wander over the face in the mirror./", "obj_room_krishallway_slash_Step_0_gml_25_0");
	msgnextloc("* You quickly look away^1. Who is that?/%", "obj_room_krishallway_slash_Step_0_gml_26_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 32;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Open", "obj_room_krishallway_slash_Step_0_gml_41_0");
	global.choicemsg[1] = stringsetloc("#Do not", "obj_room_krishallway_slash_Step_0_gml_42_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (Book drawer.)/", "obj_room_krishallway_slash_Step_0_gml_47_0");
	msgnext("\\C2");
	d_make();
}

if (con == 32 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		scr_flag_set(1443, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* (You opened the drawer and looked at How to Draw Dragons.)/", "obj_room_krishallway_slash_Step_0_gml_63_0");
		msgnextloc("* (The cover's inappropriately dressed purple dragon stares back at you.)/", "obj_room_krishallway_slash_Step_0_gml_64_0");
		msgnextloc("* (..^1. even though there was a Dark World in your house...)/", "obj_room_krishallway_slash_Step_0_gml_65_0");
		msgnextloc("* (..^1. you didn't seem to meet a Darkner based on this object.)/", "obj_room_krishallway_slash_Step_0_gml_66_0");
		msgnextloc("* (...)/", "obj_room_krishallway_slash_Step_0_gml_67_0");
		msgnextloc("* (You scholarly contemplated this for an overly long period of time.)/%", "obj_room_krishallway_slash_Step_0_gml_68_0");
	} else if (global.choice == 1) {
		scr_speaker("no_name");
		msgsetloc(0, "* (You knew that you shouldn't.)/%", "obj_room_krishallway_slash_Step_0_gml_72_0");
	}

	d_make();
}

if (con == 35 && !d_ex()) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (You opened the drawer and shut it^1. Some things should stay closed.)/%", "obj_room_krishallway_slash_Step_0_gml_84_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Cactus^1. A lone bud is blooming.)/%", "obj_room_krishallway_slash_Step_0_gml_96_0");
	d_make();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 52;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Look", "obj_room_krishallway_slash_Step_0_gml_110_0");
	global.choicemsg[1] = stringsetloc("#Do not", "obj_room_krishallway_slash_Step_0_gml_111_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (..^1. a photo album of past Festivals.)/", "obj_room_krishallway_slash_Step_0_gml_116_0");
	msgnext("\\C2");
	d_make();
}

if (con == 52 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		scr_speaker("no_name");
		msgset(0, get_random_page_text());
		msgnext(get_random_page_text());
		msgnextloc("* (You and Noelle...)/", "obj_room_krishallway_slash_Step_0_gml_135_0");
		msgnextloc("* (..^1. the book went shut.)/%", "obj_room_krishallway_slash_Step_0_gml_136_0");
		d_make();
	}
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_text(1455);
	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
