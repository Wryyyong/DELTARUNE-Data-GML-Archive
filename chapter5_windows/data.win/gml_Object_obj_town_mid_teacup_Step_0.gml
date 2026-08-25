if (con == -1) {
	var triggered = false;

	with (_trigger) {
		if (place_meeting(x, y, obj_mainchara))
			triggered = true;
	}

	if (triggered) {
		if (scr_flag_get(1390) == 0) {
			scr_flag_set(1390, 1);
			refresh_cups();

			with (obj_readable_room1) {
				if (extflag == "teacup_sans" || extflag == "teacup_ride")
					read = 0;
			}

			with (_trigger)
				instance_destroy();

			_trigger = -4;
		} else if (scr_flag_get(1390) == 1) {
			scr_flag_set(1390, 2);
			refresh_cups();

			with (_trigger)
				instance_destroy();

			_trigger = -4;
		} else if (scr_flag_get(1390) == 2) {
			scr_flag_set(1390, 1);
			refresh_cups();

			with (obj_readable_room1) {
				if (extflag == "teacup_sans" || extflag == "teacup_ride")
					read = 0;
			}

			with (_trigger)
				instance_destroy();

			_trigger = -4;
		}
	}
}

if (con == 10 && !d_ex()) {
	con = 100;
	global.interact = 1;
	create_trigger();
	scr_speaker("susie");
	msgsetloc(0, "\\EK* Can't you do something about there only being one teacup!?/", "obj_town_mid_teacup_slash_Step_0_gml_69_0");
	scr_anyface_next("sans", "5");
	msgnextloc("\\E5* alright^1, i'm workin on it./%", "obj_town_mid_teacup_slash_Step_0_gml_71_0");
	d_make();
}

if (con == 20 && !d_ex()) {
	con = 100;
	global.interact = 1;
	create_trigger();
	scr_speaker("susie");
	msgsetloc(0, "\\E5* Hey^1! You.../", "obj_town_mid_teacup_slash_Step_0_gml_85_0");
	msgnextloc("\\EB* ..^1. huh^1. I guess there ARE two teacups./", "obj_town_mid_teacup_slash_Step_0_gml_86_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* yeah./", "obj_town_mid_teacup_slash_Step_0_gml_88_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* Okay^1. Well^1. Uhh..^1. just keep doing your thing./", "obj_town_mid_teacup_slash_Step_0_gml_90_0");
	scr_anyface_next("sans", "5");
	msgnextloc("\\E5* you got it^1, ma'am./%", "obj_town_mid_teacup_slash_Step_0_gml_92_0");
	d_make();
}

if (con == 30 && !d_ex()) {
	con = 100;
	global.interact = 1;
	create_trigger();
	scr_speaker("noelle");
	msgsetloc(0, "\\E4* Umm^1, Mr. Sans^1? Do we..^1. need to pay or something?/", "obj_town_mid_teacup_slash_Step_0_gml_104_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* nah^1. just go hogwild./", "obj_town_mid_teacup_slash_Step_0_gml_106_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* (The hell is she calling him Mr. Sans?)/%", "obj_town_mid_teacup_slash_Step_0_gml_108_0");
	d_make();
}

if (con == 35 && !d_ex()) {
	con = 100;
	global.interact = 1;
	create_trigger();
	var small_text = stringsetloc("N... no???", "obj_town_mid_teacup_slash_Step_0_gml_119_0");
	scr_smallface(0, "noelle", 3, "right", cameray() + 234, small_text);
	scr_speaker("susie");
	msgsetloc(0, "\\E5* Hey^1, what the hell are you doing?/", "obj_town_mid_teacup_slash_Step_0_gml_123_0");
	msgnextloc("\\EH* Why are there THREE teacups?/", "obj_town_mid_teacup_slash_Step_0_gml_124_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* meh^1. thought it could use some more./", "obj_town_mid_teacup_slash_Step_0_gml_126_0");
	scr_anyface_next("susie", "C");
	msgnextloc("\\EC* Look^1, man^1. TWO was fine^1. NO ONE asked for THREE./", "obj_town_mid_teacup_slash_Step_0_gml_128_0");
	scr_anyface_next("sans", "1");
	msgnextloc("\\E1* sorry^1, miss^1. i'll fix that./", "obj_town_mid_teacup_slash_Step_0_gml_130_0");
	scr_anyface_next("susie", "4");
	msgnextloc("\\E4* Noelle^1? SEE why we don't like this guy?\\f0/%", "obj_town_mid_teacup_slash_Step_0_gml_132_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (There is only one giant teacup.)/", "obj_town_mid_teacup_slash_Step_0_gml_144_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* The hell are we supposed to do with just one?/%", "obj_town_mid_teacup_slash_Step_0_gml_146_0");
	d_make();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (There are two giant teacups stacked together.)/", "obj_town_mid_teacup_slash_Step_0_gml_156_0");
	scr_anyface_next("susie", "0");
	msgnextloc("\\E0* Well^1, that kinda fixes the problem./%", "obj_town_mid_teacup_slash_Step_0_gml_158_0");
	d_make();
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E2* Now where do we get the giant tea?/", "obj_town_mid_teacup_slash_Step_0_gml_168_0");
	scr_anyface_next("sans", "5");
	msgnextloc("\\E5* giant tea store./", "obj_town_mid_teacup_slash_Step_0_gml_170_0");
	scr_anyface_next("susie", "7");
	msgnextloc("\\E7* Damn^1, we got one of those?/", "obj_town_mid_teacup_slash_Step_0_gml_172_0");
	scr_anyface_next("noelle", "3");
	msgnextloc("\\E3* (I..^1. I'll try and get my mom to consider one???)/%", "obj_town_mid_teacup_slash_Step_0_gml_174_0");
	d_make();
}

if (con == 65 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (There are three teacups stacked up.)/", "obj_town_mid_teacup_slash_Step_0_gml_184_0");
	msgnextloc("* (You feel gross.)/%", "obj_town_mid_teacup_slash_Step_0_gml_185_0");
	d_make();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\Ev* Dude^1, now that Noelle's not here.../", "obj_town_mid_teacup_slash_Step_0_gml_197_0");
	msgnextloc("\\EM* We should totally get a hose and fill that cup./", "obj_town_mid_teacup_slash_Step_0_gml_198_0");
	msgnextloc("\\E2* No further plans./%", "obj_town_mid_teacup_slash_Step_0_gml_199_0");
	d_make();
}

if (con == 72 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EM* Dude^1, stop making that further plans face./%", "obj_town_mid_teacup_slash_Step_0_gml_209_0");
	d_make();
}

if (con == 80 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EB* Damn^1, that annoying lazy guy isn't even here./", "obj_town_mid_teacup_slash_Step_0_gml_221_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* yeah i am./", "obj_town_mid_teacup_slash_Step_0_gml_223_0");
	scr_anyface_next("susie", "E");
	msgnextloc("\\EE* Uh!?/", "obj_town_mid_teacup_slash_Step_0_gml_225_0");
	scr_anyface_next("sans", "5");
	msgnextloc("\\E5* i'm just lying down conspicuously out of view./", "obj_town_mid_teacup_slash_Step_0_gml_227_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* The hell are you doing that for?/", "obj_town_mid_teacup_slash_Step_0_gml_229_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* eh^1. eating raisins face down on the floor./", "obj_town_mid_teacup_slash_Step_0_gml_231_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* (Ugh^1, can't really blame him for that...)/%", "obj_town_mid_teacup_slash_Step_0_gml_233_0");
	d_make();
}

if (con == 82 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E0* Why aren't you in the ice cream stand?/", "obj_town_mid_teacup_slash_Step_0_gml_243_0");
	scr_anyface_next("sans", "2");
	msgnextloc("\\E2* eh./", "obj_town_mid_teacup_slash_Step_0_gml_245_0");
	msgnextloc("\\E3* can't really eat ice cream face down on the floor./", "obj_town_mid_teacup_slash_Step_0_gml_246_0");
	scr_anyface_next("susie", "K");
	msgnextloc("\\EK* (Damn^1, I hate when he's right...)/%", "obj_town_mid_teacup_slash_Step_0_gml_248_0");
	d_make();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
