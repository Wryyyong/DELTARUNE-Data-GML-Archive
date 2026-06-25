if (con == 1 && !d_ex() && global.interact == 0) {
	global.interact = 1;

	if (scr_flag_get(1323) == 0) {
		con = 2;

		if (global.plot == 100)
			con = 8;
	} else {
		con = 5;
	}
}

if (con == 2) {
	con = 3;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Adventures,#like Quests", "obj_room_town_school_slash_Step_0_gml_30_0");
	global.choicemsg[1] = stringsetloc("#Pretend to#be a dog", "obj_room_town_school_slash_Step_0_gml_31_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("susie");
	msgsetloc(0, "\\E1* Kris^1, I told ya^1. No more adventures at school today./", "obj_room_town_school_slash_Step_0_gml_36_0");
	scr_anyface_next("noelle", 17);
	msgnextloc("\\EH* ..^1. adventures???/", "obj_room_town_school_slash_Step_0_gml_38_0");
	msgnext("\\C2 ");
	d_make();
}

if (con == 3 && global.choice != -1) {
	con = 10;
	k_d(1);
	scr_flag_set(1323, global.choice + 1);

	if (global.choice == 0) {
		var small_text = stringsetloc("It does not make sense.", "obj_room_town_school_slash_Step_0_gml_54_0");
		var sf = {
			x: 355,
			y: 227
		};

		if (global.lang == "ja") {
			sf = {
				x: 336,
				y: 229
			};
		}

		scr_smallface(0, "noelle", 2, sf.x, sf.y, small_text);
		scr_speaker("susie");
		msgsetloc(0, "\\EK* Yeah^1, uh..^1. I mean quests^1. Journeys^1. And @*./", "obj_room_town_school_slash_Step_0_gml_57_0");
		scr_anyface_next("noelle", 4);
		msgnextloc("\\E4* Oh^1, okay^1, that makes sense!\\f0/%", "obj_room_town_school_slash_Step_0_gml_59_0");
	}

	if (global.choice == 1) {
		var small_text = stringsetloc("Why would anyone\nneed an annoying dog?", "obj_room_town_school_slash_Step_0_gml_65_0");
		var sf = {
			x: 297,
			y: 214
		};

		if (global.lang == "ja") {
			sf = {
				x: 264,
				y: 219
			};
		}

		scr_smallface(0, "noelle", 2, sf.x, sf.y, small_text);
		scr_speaker("noelle");
		msgsetloc(0, "\\E2* Kris^1? Why are you barking?/", "obj_room_town_school_slash_Step_0_gml_67_0");
		scr_anyface_next("susie", 20);
		msgnextloc("\\EK* Oh^1, it's uh..^1. Kris pretends to be a dog^1. At school./", "obj_room_town_school_slash_Step_0_gml_69_0");
		msgnextloc("\\EB* It's like..^1. obedient school./", "obj_room_town_school_slash_Step_0_gml_70_0");
		scr_anyface_next("noelle", 3);
		msgnextloc("\\E3* Umm..^1. can I see...?/", "obj_room_town_school_slash_Step_0_gml_72_0");
		scr_anyface_next("susie", 12);
		msgnextloc("\\EC* No^1. It's like..^1. they're training to be a therapy dog./", "obj_room_town_school_slash_Step_0_gml_74_0");
		msgnextloc("\\EB* But for like..^1. making you more pissed off./", "obj_room_town_school_slash_Step_0_gml_75_0");
		msgnextloc("\\E1* You'd hate it./", "obj_room_town_school_slash_Step_0_gml_76_0");
		scr_anyface_next("noelle", 8);
		msgnextloc("\\E8* Oh^1, okay!\\f0/%", "obj_room_town_school_slash_Step_0_gml_78_0");
	}

	d_make();
}

if (con == 5) {
	con = 10;
	scr_speaker("susie");
	msgsetloc(0, "\\E1* Kris^1, no more adventures^1. Time for real life./", "obj_room_town_school_slash_Step_0_gml_90_0");
	scr_anyface_next("noelle", 2);
	msgnextloc("\\E2* (I agree..^1. I don't understand^1, but I agree)/%", "obj_room_town_school_slash_Step_0_gml_92_0");
	d_make();
}

if (con == 8) {
	con = 10;
	scr_speaker("susie");
	msgsetloc(0, "\\EM* (Kris^1, we can't keep Noelle waiting...)/%", "obj_room_town_school_slash_Step_0_gml_102_0");
	d_make();
}

if (con == 10 && !d_ex()) {
	con = -1;
	global.interact = 0;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1736) == 0) {
		scr_flag_set(1736, 1);
		scr_speaker("susie");
		msgsetloc(0, "\\ED* Man.../", "obj_room_town_school_slash_Step_0_gml_125_0");
		msgnextloc("\\ER* Even Ralsei was acting kinda weird today./", "obj_room_town_school_slash_Step_0_gml_126_0");
		msgnextloc("\\ET* Guess he was just..^1. worried you slept in?/", "obj_room_town_school_slash_Step_0_gml_127_0");
		msgnextloc("\\EN* I asked if he wanted me to do anything^1, and he was like.../", "obj_room_town_school_slash_Step_0_gml_128_0");
		msgnextloc("\\ER* He just got quiet^1, and shook his head./", "obj_room_town_school_slash_Step_0_gml_129_0");
		msgnextloc("\\E2* ..^1. anyway^1, let's see him later^1. After other stuff./%", "obj_room_town_school_slash_Step_0_gml_130_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\EA* Let's see Ralsei later^1, 'k?/%", "obj_room_town_school_slash_Step_0_gml_134_0");
	}

	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
