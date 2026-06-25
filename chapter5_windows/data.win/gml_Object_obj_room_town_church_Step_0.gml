if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (scr_flag_get(1734) == 0) {
		scr_flag_set(1734, 1);
		scr_speaker("susie");
		msgsetloc(0, "\\E9* Heh^1, be pretty funny to see you get jumpscared^1, but.../", "obj_room_town_church_slash_Step_0_gml_16_0");
		msgnextloc("\\EK* We..^1. uh^1, we can't go in there^1. We're banned./", "obj_room_town_church_slash_Step_0_gml_17_0");
		msgnextloc("\\EC* I was feeling like^1, the eyeball grapes or whatever...?/", "obj_room_town_church_slash_Step_0_gml_18_0");
		msgnextloc("\\Ew* And Noelle just put her hand in the bowl^1, and.../", "obj_room_town_church_slash_Step_0_gml_19_0");
		msgnextloc("\\Eu* ..^1. started..^1. holding mine./", "obj_room_town_church_slash_Step_0_gml_20_0");
		msgnextloc("\\EK* ..^1. yeah^1, they banned us for that^1. Sucks./%", "obj_room_town_church_slash_Step_0_gml_21_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\ED* It's kinda funny^1. Nothing scared her at all./", "obj_room_town_church_slash_Step_0_gml_25_0");
		msgnextloc("\\EN* ..^1. even me^1. Heh./%", "obj_room_town_church_slash_Step_0_gml_26_0");
	}

	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a cauldron of spooky sauce.)/%", "obj_room_town_church_slash_Step_0_gml_40_0");
	d_make();
}

if (con == 22 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E8* Dude^1, let's lap up the orange goop together./", "obj_room_town_church_slash_Step_0_gml_52_0");
	msgnextloc("\\E2* Bet it tastes like the clay from art class./", "obj_room_town_church_slash_Step_0_gml_53_0");
	msgnextloc("\\EK* ..^1. wait^1. No^1. Noelle's dad could see./%", "obj_room_town_church_slash_Step_0_gml_54_0");
	d_make();
}

if (con == 24 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EC* I don't want Noelle thinking I'm a lapper./", "obj_room_town_church_slash_Step_0_gml_64_0");
	msgnextloc("\\E2* I dunno^1. It's not like an all the time thing./", "obj_room_town_church_slash_Step_0_gml_65_0");
	msgnextloc("\\EA* Just a with you thing^1. That we never did before./%", "obj_room_town_church_slash_Step_0_gml_66_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_flag_set(1754, 1);
	scr_speaker("susie");
	msgsetloc(0, "\\E2* Heh^1, with this many pumpkins.../", "obj_room_town_church_slash_Step_0_gml_80_0");
	msgnextloc("\\E9* No way they'll notice I stole Jack this morning./", "obj_room_town_church_slash_Step_0_gml_81_0");
	scr_anyface_next("noelle", "H");
	msgnextloc("\\EH* Stole^1, um^1, what?/", "obj_room_town_church_slash_Step_0_gml_83_0");
	scr_anyface_next("susie", "G");
	msgnextloc("\\EG* Uhh..^1. jack^1! Y'know^1, haha^1. As in^1, nothing./%", "obj_room_town_church_slash_Step_0_gml_85_0");
	d_make();
}

if (con == 35 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var small_text_n = stringsetloc("(Besides, if you were a thief... I'd... want to help you.)", "obj_room_town_church_slash_Step_0_gml_94_0");
	var small_text_s = stringsetloc("(Dude she totally knows I stole bottled water at her house)", "obj_room_town_church_slash_Step_0_gml_95_0");
	var sf = {
		x: "left",
		y: "top"
	};
	scr_smallface(0, "noelle", 27, sf.x, sf.y, small_text_n);
	sf = {
		x: "left",
		y: "bottom"
	};
	scr_smallface(1, "susie", 25, sf.x, sf.y, small_text_s);
	scr_speaker("susie");
	msgsetloc(0, "\\ER* You..^1. don't think I'm a thief^1, right^1, Noelle?/", "obj_room_town_church_slash_Step_0_gml_100_0");
	scr_anyface_next("noelle", "4");
	msgnextloc("\\E4* Huh^1? I..^1. I think you're a good person^1, Susie!/", "obj_room_town_church_slash_Step_0_gml_102_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("\\f0^1\\f1/%", "obj_room_town_church_slash_Step_0_gml_104_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\ED* (I couldn't..^1. find Jack this morning.)/", "obj_room_town_church_slash_Step_0_gml_114_0");
	msgnextloc("\\ER* (..^1. hope he's okay.)/%", "obj_room_town_church_slash_Step_0_gml_115_0");
	d_make();
}

if (con == 42 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E7* Dude^1, what's your favorite horror movie?/", "obj_room_town_church_slash_Step_0_gml_127_0");
	msgnextloc("\\E9* Bet you like the one with the creepy doll.../", "obj_room_town_church_slash_Step_0_gml_128_0");
	msgnextloc("\\EK* HUH^1? Your brother never wanted to watch them?/", "obj_room_town_church_slash_Step_0_gml_129_0");
	msgnextloc("\\E2* What^1, was he like^1, oooo^1, I'll make the popcorn!/", "obj_room_town_church_slash_Step_0_gml_130_0");
	msgnextloc("\\EA* Then just never came back?/", "obj_room_town_church_slash_Step_0_gml_131_0");
	msgnextloc("\\E9* HAHAHAHA^1? What^1, was I right???/%", "obj_room_town_church_slash_Step_0_gml_132_0");
	d_make();
}

if (con == 44 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EL* I mean^1, Noelle loves scary movies./", "obj_room_town_church_slash_Step_0_gml_142_0");
	msgnextloc("\\E0* ..^1. you didn't watch any with her?/", "obj_room_town_church_slash_Step_0_gml_143_0");
	msgnextloc("\\E2* Hey^1, it's all good^1. I'll teach ya./", "obj_room_town_church_slash_Step_0_gml_144_0");
	msgnextloc("\\EX* ..^1. you're buying the tickets though./%", "obj_room_town_church_slash_Step_0_gml_145_0");
	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
