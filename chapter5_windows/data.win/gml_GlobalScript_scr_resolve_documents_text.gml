function scr_resolve_documents_text_2x() {
	var left_papers_is_first = scr_flag_get_ext(1817, 2);
	var right_papers_is_first = scr_flag_get_ext(1817, 3);

	if (left_papers_is_first == instance_exists(obj_dw_fcastle_bounce_1)) {
		scr_speaker("no_name");
		msgsetloc(0, "* (A pile of documents...)/%", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_6_0");
	} else {
		scr_speaker("ralsei");
		msgsetloc(0, "\\E8* ..^1. why didn't I know about this?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_10_0");
		msgnextloc("\\ER* Wouldn't it be..^1. important...?/%", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_11_0");
	}
}

function scr_resolve_documents_fusuma_text() {
	scr_speaker("no_name");
	msgsetloc(0, "* (If you look closely^1, the wallpaper resembles your father's handwriting...)/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_17_0");
	msgnextloc("* (But^1, the letters are all tangled up.)/%", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_18_0");
	myinteract = 3;
	global.interact = 1;
	mydialoguer = instance_create(0, 0, obj_dialoguer);
}

function scr_check_documents_read() {
	var left_papers_is_first = scr_flag_get_ext(1817, 2);
	var right_papers_is_first = scr_flag_get_ext(1817, 3);

	if (!left_papers_is_first && !right_papers_is_first) {
		if (instance_exists(obj_dw_fcastle_bounce_1))
			left_papers_is_first = true;
		else
			right_papers_is_first = true;
	}

	if (left_papers_is_first == instance_exists(obj_dw_fcastle_bounce_1))
		return scr_flag_get_ext(1817, 0, 2) >= 1;
	else
		return scr_flag_get_ext(1817, 0, 2) >= 2;
}

function scr_resolve_documents_text() {
	var left_papers_is_first = scr_flag_get_ext(1817, 2);
	var right_papers_is_first = scr_flag_get_ext(1817, 3);

	if (!left_papers_is_first && !right_papers_is_first) {
		if (instance_exists(obj_dw_fcastle_bounce_1)) {
			left_papers_is_first = true;
			scr_flag_set_ext(1817, 2, 1);
		} else {
			right_papers_is_first = true;
			scr_flag_set_ext(1817, 3, 1);
		}
	}

	if (room == room_dw_fcastle_right_wing_floweryscene)
		c_msgside("top");

	if (left_papers_is_first == instance_exists(obj_dw_fcastle_bounce_1)) {
		c_speaker("susie");
		c_msgsetloc(0, "\\ED* These old documents..^1. Kris^1, did your dad write these...?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_69_0");
		c_msgnextloc("\\EZ* ..^1. but^1, wait..^1. the text is all messed up./", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_70_0");
		c_msgnextloc("\\E0* Ralsei^1, think you can figure it out?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_71_0");
		c_facenext("ralsei", "6");
		c_msgnextloc("\\E6* I suppose I could..^1. try./", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_73_0");
		c_msgnextloc("\\Ec* If I can..^1. just concentrate.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_74_0");
		c_msgnextloc("\\Ef* On where the letters are supposed to be^1, then.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_75_0");
		c_msgnextloc("\\Eu* Ugh^1, I can't get it!/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_76_0");
		c_msgnextloc("\\ER* ..^1. it's.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_77_0");
		c_msgnextloc("\\E8* Something about.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_78_0");
		c_msgnextloc("\\ER* Something about..^1. the Dark World./", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_79_0");
		c_facenext("susie", "Z");
		c_msgnextloc("\\EZ* Huh^1? ..^1. wait^1, I don't get it^1. Why would your dad.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_84_0");
		c_msgnextloc("\\EC* Have notes about the Dark World^1, if he just got here?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_85_0");
		c_facenext("ralsei", "6");
		c_msgnextloc("\\E6* No^1, Susie^1, it's about.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_87_0");
		c_msgnextloc("\\ER* ..^1. it's something about.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_88_0");
		c_msgnextloc("\\E8* A Dark World..^1. a long time ago?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_89_0");
		c_facenext("susie", "Z");
		c_msgnextloc("\\EZ* H..^1. huh^1? Wait^1, why would there be.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_91_0");
		c_msgnextloc("\\EV* .../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_92_0");
		c_msgnextloc("\\EV* (How long..^1. has the Dark World..^1. existed...?)/%", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_93_0");
		scr_flag_set_ext(1817, 0, max(scr_flag_get_ext(1817, 0, 2), 1), 2);
	} else {
		c_speaker("ralsei");
		c_msgsetloc(0, "\\E6* It's another document written by Asgore..^1. from..^1. a day ago?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_99_0");
		c_msgnextloc("\\E8* This time it says something..^1. about.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_100_0");
		c_msgnextloc("\\ER* ..^1. black..^1. shards./", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_101_0");

		if (global.flag[1047] == 1) {
			c_facenext("susie", "Z");
			c_msgnextloc("\\EZ* You mean..^1. that piece of the.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_104_0");
			c_msgnextloc("\\Eh* ..^1. the Knight's sword?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_105_0");
			c_msgnextloc("\\EZ* How would he know about the.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_106_0");
		} else {
			c_facenext("susie", "Z");
			c_msgnextloc("\\EZ* Huh^1? What's a black shard?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_109_0");
			c_facenext("ralsei", "R");
			c_msgnextloc("\\ER* I..^1. think it's.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_111_0");
			c_msgnextloc("\\EY* ..^1. it's a piece of the Knight's..^1. sword?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_112_0");
			c_facenext("susie", "Z");
			c_msgnextloc("\\EZ* Huh?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_114_0");
		}

		c_facenext("ralsei", "R");
		c_msgnextloc("\\ER* It was left..^1. at the..^1. original scene.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_119_0");
		c_msgnextloc("\\ER* And..^1. matched with..^1. the.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_120_0");
		c_msgnextloc("\\EC* ...?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_121_0");
		c_msgnextloc("\\EY* And..^1. computer lab?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_122_0");
		c_facenext("susie", "h");
		c_msgnextloc("\\Eh* H-huh^1? So wait^1, that Dark World from a long time ago.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_124_0");
		c_msgnextloc("\\EZ* And Cyber World..^1. they were both.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_125_0");
		c_msgnextloc("\\Eh* ..^1. made by the Knight?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_126_0");
		c_msgnextloc("\\Eb* How long has the Knight been making fountains?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_127_0");
		c_msgnextloc("\\Ed* Making people disappear...?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_128_0");
		c_facenext("ralsei", "Y");
		c_msgnextloc("\\EY* I..^1. don't know^1. This doesn't make sense./", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_130_0");
		c_msgnextloc("\\ER* The Knight..^1. I thought they only showed up.../", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_131_0");
		c_msgnextloc("\\Ee* ..^1. alongside the heroes..^1. right?/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_132_0");
		c_facenext("susie", "D");
		c_msgnextloc("\\ED* (Kris..^1. did something..^1. happen all that time ago?)/", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_134_0");
		c_msgnextloc("\\ER* (And that's..^1. what made your dad..^1. end up like that?)/%", "scr_resolve_documents_text_slash_scr_resolve_documents_text_gml_135_0");
		scr_flag_set_ext(1817, 0, max(scr_flag_get_ext(1817, 0, 2), 2), 2);
	}
}
