if (myinteract == 3) {
	global.interact = 1;

	if (global.flag[1404] == 0) {
		myinteract = 5;
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (The chest is empty.)/%", "obj_dw_garden_ribbonchest_slash_Step_0_gml_14_0");
		d_make();
		myinteract = 99;
	}
}

if (myinteract == 5) {
	var iteminfo = scr_itemget_anytype_text(33, "armor");
	scr_speaker("no_name");
	msgsetsubloc(0, "* (You opened the treasure chest.^1)&* (Inside was \\cY~1\\cW.)/", itemname, "obj_dw_garden_ribbonchest_slash_Step_0_gml_25_0");
	msgnext(iteminfo);

	if (noroom) {
		d_make();
		snd_play(snd_locker);
		myinteract = 99;
	} else {
		myinteract = 6;
		d_make(undefined, undefined, 8);
		snd_play(snd_locker);
	}

	image_index = 1;
}

if (myinteract == 6 && !d_ex()) {
	var hatState = !ralseiHatState();
	global.flag[1404] = 1;
	var variation = 0;
	var chapter1equipflag = 500;
	scr_speaker("ralsei");
	var face = ["8", "2"];
	msgsetsubloc(0, "\\E~1* Aww^1, Kris^1! Remember on our first adventure.../", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_59_0");
	face = ["2", "1"];
	msgnextsubloc("\\E~1* ..^1. when we found that ribbon in a box?/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_62_0");

	if (variation == 0) {
		face = ["2", "1"];
		msgnextsubloc("\\E~1* Kind of makes me..^1. want to wear one again./", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_68_0");
	}

	if (variation == 1) {
		face = ["7", "1"];
		msgnextsubloc("\\E~1* It'd be nice..^1. to have you put on one me again./", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_73_0");
	}

	if (variation == 2) {
		face = ["8", "1"];
		msgnextsubloc("\\E~1* It'd be nice..^1. if you wore one again, Kris./", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_78_0");
	}

	scr_anyface_next("susie", "D");
	msgnextloc("\\ED* .../", "obj_dw_garden_ribbonchest_slash_Step_0_gml_83_0");
	face = ["6", "Q"];
	scr_anyface_next("ralsei", face[hatState]);
	msgnextsubloc("\\E~1* I know^1, you think we look silly^1, don't you^1, Susie?/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_88_0");
	scr_anyface_next("susie", "D");
	msgnextloc("\\ED* ..^1. nah^1, I mean.../", "obj_dw_garden_ribbonchest_slash_Step_0_gml_91_0");
	msgnextloc("\\ET* Hey^1, you could^1, uh^1, put it on me^1, too./", "obj_dw_garden_ribbonchest_slash_Step_0_gml_92_0");
	face = ["G", "o"];
	scr_anyface_next("ralsei", face[hatState]);
	msgnextsubloc("\\E~1* S..^1. Susie?/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_97_0");
	scr_anyface_next("susie", "A");
	msgnextloc("\\EA* Y'know^1. You guys always..^1. look like you're having fun./", "obj_dw_garden_ribbonchest_slash_Step_0_gml_101_0");
	msgnextloc("\\EM* Plus^1, Noelle..^1. I dunno^1, she might think it was cool./", "obj_dw_garden_ribbonchest_slash_Step_0_gml_102_0");
	face = ["7", "H"];
	scr_anyface_next("ralsei", face[hatState]);
	msgnextsubloc("\\E~1* Aww^1, Susie!/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_106_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("* (Susie can now equip RIBBONS.)\\f0/%", "obj_dw_garden_ribbonchest_slash_Step_0_gml_109_0");
	var sf = {
		x: 154,
		y: 60
	};

	if (global.lang == "ja") {
		sf = {
			x: 186,
			y: 69
		};
	}

	var smallfacetext = stringsetloc("Don't look so smug about it, dumbass!", "obj_dw_garden_ribbonchest_slash_Step_0_gml_113_0");
	scr_smallface(0, "susie", 17, sf.x, sf.y, smallfacetext);
	global.flag[1404] = 1;
	d_make();
	myinteract = 94;
	subact = 1;
}

if (myinteract == 94) {
	if (d_ex()) {
		if (scr_getmsgno_d() >= 18) {
			snd_play(snd_item);
			myinteract = 99;
		}
	}

	if (!d_ex())
		myinteract = 99;
}

if (myinteract == 99 && !d_ex()) {
	susieribbons = false;
	global.interact = 0;
	myinteract = 0;

	if (noroom)
		image_index = 0;
}

if (subact == 1) {
	if (global.interact == 0 && scr_armorcheck_equipped_party(33)) {
		global.interact = 1;
		subact = 2;
		myinteract = -2;
	}
}

if (subact == 2) {
	var hatState = !ralseiHatState();
	var variation = 0;

	for (var i = 0; i < 3; i++) {
		if (global.char[i] != 0) {
			if (scr_armorcheck_equipped(global.char[i], 33)) {
				variation = i;
				show_debug_message_concat(i, " has the item");
			}
		}
	}

	if (variation == 0) {
		global.flag[1404] = 2;
		var face = ["7", "1"];
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\E~1* Aww^1, Kris^1! You look really nice.../", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_180_0");
		scr_anyface_next("susie", "N");
		msgnextloc("\\EN* ..^1. it is kinda cool^1. You can wear anything./", "obj_dw_garden_ribbonchest_slash_Step_0_gml_183_0");
		msgnextloc("\\Ej* Here^1, try on Ralsei's glasses...\\f0/%", "obj_dw_garden_ribbonchest_slash_Step_0_gml_184_0");
		var smfloc = [288, 65];

		if (global.lang == "ja")
			smfloc = [288, 65];

		var smallfacetext = stringsetloc("You don't have to give them those!!!", "obj_dw_garden_ribbonchest_slash_Step_0_gml_187_0");
		scr_smallface(0, "ralsei", 0, smfloc[0], smfloc[1], smallfacetext);
		global.smsprite[0] = spr_face_single_r_noglassesangry_hat;

		if (hatState == 1)
			global.smsprite[0] = spr_face_single_r_noglassesangry_nohat;

		global.smimage[0] = 0;
		d_make(undefined, undefined, undefined, 1);
		subact = 99;
		myinteract = 99;
	}

	if (variation == 1) {
		susieribbons = true;
		global.flag[1404] = 3;
		scr_speaker("susie");
		msgsetloc(0, "\\E0* .../", "obj_dw_garden_ribbonchest_slash_Step_0_gml_207_0");
		var face = ["8", "H"];
		scr_anyface_next("ralsei", face[hatState]);
		msgnextsubloc("\\E~1* Aww^1, Susie^1! You look cute!/%", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_211_0");
		d_make(undefined, undefined, 4, 1);
		subact = 10;
	}

	if (variation == 2) {
		global.flag[1404] = 4;
		var face = ["7", "1"];
		scr_speaker("ralsei");
		msgsetsubloc(0, "\\E~1* Ummm..^1. d-do I still look cute?/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_223_0");
		scr_anyface_next("susie", "K");
		msgnextloc("\\EK* The hell do you mean \"still?\"/", "obj_dw_garden_ribbonchest_slash_Step_0_gml_227_0");
		face = ["8", "G"];
		scr_anyface_next("ralsei", face[hatState]);
		msgnextsubloc("\\E~1* I mean^1, obviously I look cute normally?/", face[hatState], "obj_dw_garden_ribbonchest_slash_Step_0_gml_232_0");
		scr_anyface_next("susie", "M");
		msgnextloc("\\EM* (The hell do you mean \"obviously!?\")/%", "obj_dw_garden_ribbonchest_slash_Step_0_gml_236_0");
		d_make(undefined, undefined, undefined, 1);
		myinteract = 99;
		subact = 99;
	}
}

if (subact == 10) {
	with (obj_face_parent) {
		if (global.fc == 1)
			global.fe = 9999;
	}

	if (!d_ex())
		subact = 11;
}

if (subact == 11) {
	scr_speaker("susie");
	msgsetloc(0, "\\EM* Nevermind^1. I'm done^1. I'm done^1. It doesn't work^1. I'm done./", "obj_dw_garden_ribbonchest_slash_Step_0_gml_259_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("* (Susie wore the RIBBON as an armband...)/%", "obj_dw_garden_ribbonchest_slash_Step_0_gml_261_0");
	d_make();
	myinteract = 99;
	subact = 99;
}
