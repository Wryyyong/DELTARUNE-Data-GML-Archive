if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 12;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("We hate him,#that's why", "obj_town_sans_slash_Step_0_gml_13_0");
	global.choicemsg[1] = stringsetloc("We kinda#looove him", "obj_town_sans_slash_Step_0_gml_14_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	var small_text = stringsetloc("Why do we um,\nhate, Mr. Sans?", "obj_town_sans_slash_Step_0_gml_19_0");
	scr_smallface(0, "noelle", 3, "right", 232, small_text);
	scr_speaker("sans");
	msgsetloc(0, "\\E5* hey^1, if it isn't kris and the krizzlers^1. 'sup?/", "obj_town_sans_slash_Step_0_gml_23_0");
	scr_anyface_next("susie", "C");
	msgnextloc("\\EC* Ugh^1, Kris^1, the hell are we talking to THIS guy?/", "obj_town_sans_slash_Step_0_gml_25_0");
	msgnextloc("\\EK* Don't we like^1, hate him?\\f0/", "obj_town_sans_slash_Step_0_gml_26_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 0;
}

if (con == 12 && global.choice != -1) {
	con = 100;
	k_d(3);
	scr_flag_set(1759, global.choice + 1);

	if (global.choice == 0) {
		var small_text = [stringsetloc("You jerk.", "obj_town_sans_slash_Step_0_gml_43_0"), stringsetloc("Hell-ooo?#What did he do?", "obj_town_sans_slash_Step_0_gml_44_0")];
		var sf = {
			x: 250,
			y: 223
		};

		if (global.lang == "ja") {
			sf = {
				x: 210,
				y: 239
			};
		}

		scr_smallface(0, "susie", 12, sf.x, sf.y, small_text[0]);
		sf = {
			x: 400,
			y: 230
		};

		if (global.lang == "ja") {
			sf = {
				x: 412,
				y: 230
			};
		}

		scr_smallface(1, "noelle", 18, sf.x, sf.y, small_text[1]);
		scr_speaker("susie");
		msgsetloc(0, "\\EK* Eh^1. Guess that makes sense./", "obj_town_sans_slash_Step_0_gml_51_0");
		msgnextloc("\\E5* Hey^1, dumbskull^1! We hate you^1, so we ARE gonna talk to you./", "obj_town_sans_slash_Step_0_gml_52_0");
		msgnextloc("\\EK* And enjoy doing it^1. Despite of that./", "obj_town_sans_slash_Step_0_gml_53_0");
		scr_anyface_next("sans", "2");
		msgnextloc("\\E2* sounds great^1, miss./", "obj_town_sans_slash_Step_0_gml_55_0");
		scr_anyface_next("susie", "1");
		msgnextloc("\\E1* Okay^1. Say your thing./", "obj_town_sans_slash_Step_0_gml_57_0");
		scr_anyface_next("sans", "0");
		msgnextloc("\\E0* sure./", "obj_town_sans_slash_Step_0_gml_59_0");
		scr_anyface_next("susie", "0");
		msgnextloc("\\E0* .../", "obj_town_sans_slash_Step_0_gml_61_0");
		scr_anyface_next("sans", "0");
		msgnextloc("\\E0* .../", "obj_town_sans_slash_Step_0_gml_63_0");
		msgnextloc("\\E2* if you talk to me again.\\f0^1\\f1/%", "obj_town_sans_slash_Step_0_gml_64_0");
	} else {
		var small_text = [stringsetloc("'cause that's what I sell.", "obj_town_sans_slash_Step_0_gml_73_0"), stringsetloc("'cause that's what he sells.", "obj_town_sans_slash_Step_0_gml_74_0"), stringsetloc("...", "obj_town_sans_slash_Step_0_gml_75_0"), stringsetloc("...", "obj_town_sans_slash_Step_0_gml_76_0"), stringsetloc("Damn it. I hate this guy. Let's talk to him again.", "obj_town_sans_slash_Step_0_gml_77_0"), stringsetloc("Pffhahahaha!!", "obj_town_sans_slash_Step_0_gml_78_0")];
		scr_smallface(0, "sans", 2, "left", "top", small_text[0]);
		scr_smallface(1, "susie", 7, "left", "mid", small_text[1]);
		scr_smallface(2, "noelle", 16, "right", cameray() + 230, small_text[2]);
		scr_smallface(3, "sans", 5, "left", "top", small_text[3]);
		scr_smallface(4, "susie", 12, "left", "mid", small_text[4]);
		scr_smallface(5, "noelle", 27, "right", cameray() + 230, small_text[5]);
		scr_speaker("noelle");
		msgsetloc(0, "\\E4* PFFFFHAHAHA^1! Kris^1, the way you said that!/", "obj_town_sans_slash_Step_0_gml_91_0");
		msgnextloc("\\E0* Ummm^1, anyway^1, he DID give me a free frozen mint lemonade.../", "obj_town_sans_slash_Step_0_gml_92_0");
		scr_anyface_next("susie", "C");
		msgnextloc("\\EC* $$@!^1. Okay^1. We'll put aside our beef^1. For today./", "obj_town_sans_slash_Step_0_gml_94_0");
		scr_anyface_next("noelle", "2");
		msgnextloc("\\E2* He's the convenience store guy..^1. why do you have beef?/", "obj_town_sans_slash_Step_0_gml_96_0");
		scr_anyface_next("no_name", 0);
		msgnext("\\f0^1\\f1^1\\f2/");
		msgnext("\\f3^1\\f4^1\\f5/%");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
