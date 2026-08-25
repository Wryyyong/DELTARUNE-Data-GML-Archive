if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_flag_set(1755, 8);
	scr_speaker("no_name");
	msgsetloc(0, "* (The window is shut^1, and the voice talks quietly...)/", "obj_town_north_napstablook_slash_Step_0_gml_14_0");
	msgnextloc("* I wonder if Officer Undyne will come back soon.../", "obj_town_north_napstablook_slash_Step_0_gml_15_0");
	msgnextloc("* Her roughhousing really was a blemish on our society^1, but.../", "obj_town_north_napstablook_slash_Step_0_gml_16_0");
	msgnextloc("* Without her^1, I'm waiting..^1. overtime^1, for Blooky to come home./%", "obj_town_north_napstablook_slash_Step_0_gml_17_0");
	var d = d_make();
	d.side = 0;
}

if (con == 15 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Not to mention..^1. I miss..^1. our karaoke contests./", "obj_town_north_napstablook_slash_Step_0_gml_28_0");
	msgnextloc("* She..^1. really made it impossible to lose^1. Bless her./%", "obj_town_north_napstablook_slash_Step_0_gml_29_0");
	var d = d_make();
	d.side = 0;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 25;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Angry#voice", "obj_town_north_napstablook_slash_Step_0_gml_44_0");
	global.choicemsg[1] = stringsetloc("#Glamorous#voice", "obj_town_north_napstablook_slash_Step_0_gml_45_0");

	if (scr_flag_get(779) != 2 && scr_flag_get(1756) == 0)
		global.choicemsg[1] = stringsetloc("Give TV to#glamorous#voice", "obj_town_north_napstablook_slash_Step_0_gml_50_0_b");

	global.choicemsg[2] = stringsetloc("Don't listen", "obj_town_north_napstablook_slash_Step_0_gml_46_0");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (..^1. two voices are muttering inside.)/", "obj_town_north_napstablook_slash_Step_0_gml_50_0");
	msgnextloc("* (Listen?)/", "obj_town_north_napstablook_slash_Step_0_gml_51_0");
	msgnext("\\C3");
	var d = d_make();
	d.side = 1;
}

if (con == 25 && global.choice != -1) {
	con = -1;
	k_d(3);

	if (global.choice == 0) {
		con = 100;

		if (scr_flag_get(1755) == 0 || scr_flag_get(1755) == 2 || scr_flag_get(1755) == 4) {
			scr_flag_set(1755, scr_flag_get(1755) + 1);
			scr_speaker("no_name");
			msgsetloc(0, "* (Angry muttering^1. You can't hear too well.)/", "obj_town_north_napstablook_slash_Step_0_gml_72_0");
			msgnextloc("* Can't believe he's showing off MY..^1. to EVERYONE ELSE!/", "obj_town_north_napstablook_slash_Step_0_gml_73_0");
			msgnextloc("* ..^1. she's MINE^1, you big laverbread munching hunk!/", "obj_town_north_napstablook_slash_Step_0_gml_74_0");
			msgnextloc("* I..^1. I have half-a-mind to..^1. actually leave..^1. and.../", "obj_town_north_napstablook_slash_Step_0_gml_75_0");
			msgnextloc("* ..^1. mine^1. Mine^1! MINE!!!/%", "obj_town_north_napstablook_slash_Step_0_gml_76_0");
			d_make();
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* ..^1. mine^1. Mine^1! MINE!!!/%", "obj_town_north_napstablook_slash_Step_0_gml_81_0");
			d_make();
		}
	} else if (global.choice == 1) {
		if (scr_flag_get(779) != 2) {
			if (scr_flag_get(1756) == 0)
				con = 50;
			else
				con = 30;
		} else {
			con = 100;

			if (scr_flag_get(1755) < 4) {
				scr_flag_set(1755, scr_flag_get(1755) + 4);
				scr_speaker("no_name");
				msgsetloc(0, "* Normally I keep it shut^1, but.../", "obj_town_north_napstablook_slash_Step_0_gml_104_0");
				msgnextloc("* If I think of the window as a screen.../", "obj_town_north_napstablook_slash_Step_0_gml_105_0");
				msgnextloc("* The Festival sure looks gorgeous this year./", "obj_town_north_napstablook_slash_Step_0_gml_106_0");
				msgnextloc("* Here^1, let me videotape it for you^1, Tenna./", "obj_town_north_napstablook_slash_Step_0_gml_107_0");
				msgnextloc("* Then we'll both have..^1. a little something new to watch./%", "obj_town_north_napstablook_slash_Step_0_gml_108_0");
				d_make();
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* Oooh^1, I love that fuzzy feeling.../", "obj_town_north_napstablook_slash_Step_0_gml_113_0");
				msgnextloc("* When I put my face right up to the screen./", "obj_town_north_napstablook_slash_Step_0_gml_114_0");
				msgnextloc("* It's like a nice^1, warm^1, crackling hug^1. Oooh^1, technology.../%", "obj_town_north_napstablook_slash_Step_0_gml_115_0");
				d_make();
			}
		}
	} else {
		con = 100;
	}
}

if (con == 28 && !d_ex() && global.interact == 0) {
	con = 30;
	global.interact = 1;
}

if (con == 30 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* (The voice inside is happily talking over an aerobics program...)/", "obj_town_north_napstablook_slash_Step_0_gml_136_0");
	scr_anyface_next("noelle", "e");
	msgnextloc("\\Ee* (Kris's TV..^1. it's good it went to someone else.)/", "obj_town_north_napstablook_slash_Step_0_gml_138_0");
	msgnextloc("\\EW* (It's not..^1. mine anyway^1. Even so^1, I...)/", "obj_town_north_napstablook_slash_Step_0_gml_139_0");
	msgnextloc("\\Ee* (..^1. I guess..^1. I just expected Kris to keep it forever.)/", "obj_town_north_napstablook_slash_Step_0_gml_140_0");
	msgnextloc("\\Ee* (Just..^1. in case.)/%", "obj_town_north_napstablook_slash_Step_0_gml_141_0");
	d_make();
}

if (con == 50 && !d_ex()) {
	con = 90;
	var blackall = scr_dark_marker(-10, -10, spr_pixel_white);
	blackall.image_xscale = 999;
	blackall.image_yscale = 999;
	blackall.depth = 100;
	blackall.image_blend = c_black;
	blackall.image_alpha = 0;
	var tv_marker = scr_marker(1095, 85, spr_tv_broken_no_stand);

	with (tv_marker)
		scr_depth();

	tv_marker.visible = 0;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 1120;
	var kr_y_pos = 77;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 2);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 26;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 2);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos - 50;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 2);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(no_walktime + 1);
	c_wait(30);
	c_sel(su);
	c_emote("...", 30);
	c_wait(30);
	c_sel(kr);
	c_facing("l");
	c_sel(su);
	c_facing("l");
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_neutral);
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Hey^1, Noelle..^1. can you give us a second?/", "obj_town_north_napstablook_slash_Step_0_gml_208_0");
	c_facenext("noelle", "2");
	c_msgnextloc("\\E2* Huh...^1? Umm^1, sure...!/%", "obj_town_north_napstablook_slash_Step_0_gml_210_0");
	c_talk_wait();
	c_var_lerp_instance(blackall, "image_alpha", 0, 1, 60);
	c_wait(90);
	c_sel(no);
	c_setxy(1270, 101);
	c_sel(su);
	c_facing("u");
	c_sel(kr);
	c_facing("u");
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 30);
	c_wait(30);
	c_speaker("no_name");
	c_msgsetloc(0, "* ..^1. what^1? You want to give me your TV?/", "obj_town_north_napstablook_slash_Step_0_gml_230_0");
	c_msgnextloc("* I..^1. don't understand^1. Is there some kind of catch?/", "obj_town_north_napstablook_slash_Step_0_gml_231_0");
	c_facenext("susie", 20);
	c_msgnextloc("\\EK* Uhh^1, it's scuffed^1, old^1, and the colors are kinda messed up.../", "obj_town_north_napstablook_slash_Step_0_gml_233_0");
	c_msgnextloc("\\EN* But^1, it's^1, uhh..^1. really good^1. It's a really good TV./", "obj_town_north_napstablook_slash_Step_0_gml_234_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* ..^1. I see^1. Could you bring it on by?/", "obj_town_north_napstablook_slash_Step_0_gml_236_0");
	c_facenext("susie", 6);
	c_msgnextloc("\\E6* Uhh^1, yeah^1! Of course^1! Wait a sec!/%", "obj_town_north_napstablook_slash_Step_0_gml_238_0");
	c_talk_wait();
	c_var_lerp_instance(blackall, "image_alpha", 0, 1, 15);
	c_wait(15);
	c_sound_play(snd_escaped);
	c_var_instance(tv_marker, "visible", 1);
	c_sel(kr);
	c_setxy(1117, 110);
	c_sel(su);
	c_setxy(1083, 103);
	c_wait(15);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 15);
	c_wait(30);
	c_speaker("no_name");
	c_msgsetloc(0, "* Oh my^1, it's a handsome little thing^1, isn't it^1. What's the brand?/", "obj_town_north_napstablook_slash_Step_0_gml_259_0");
	c_facenext("susie", "N");
	c_msgnextloc("\\EN* Uh^1, I dunno^1, but his name's Tenna./", "obj_town_north_napstablook_slash_Step_0_gml_261_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* ..^1. your TV has a name?/", "obj_town_north_napstablook_slash_Step_0_gml_263_0");
	c_facenext("susie", 20);
	c_msgnextloc("\\EK* No^1. I mean^1, uhh^1, yeah^1. But just like^1, a nickname./", "obj_town_north_napstablook_slash_Step_0_gml_265_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* Like \"antenna?\" How cute..^1. I'll take it./", "obj_town_north_napstablook_slash_Step_0_gml_267_0");
	c_facenext("susie", 7);
	c_msgnextloc("\\E7* Really?^1! Hell yeah^1, Kris^1! We found him a home!/", "obj_town_north_napstablook_slash_Step_0_gml_269_0");
	c_facenext("no_name", 0);
	c_msgnextloc("* Hahaha^1! Oh my^1, you two really love this TV^1, don't you^1. Well^1, don't worry.../", "obj_town_north_napstablook_slash_Step_0_gml_271_0");
	c_msgnextloc("* I have the strange feeling \"Mr. Tenna\" and I are going to get along..^1. famously./", "obj_town_north_napstablook_slash_Step_0_gml_272_0");
	c_facenext("susie", 20);
	c_msgnextloc("\\EK* Cool^1, well^1, I'm putting it in your house now./%", "obj_town_north_napstablook_slash_Step_0_gml_274_0");
	c_talk();
	c_wait_box(10);
	c_sel(su);
	c_sprite(spr_susie_guts_pose);
	c_wait_box(12);
	c_sel(su);
	c_facing("u");
	c_wait_talk();
	c_var_lerp_instance(blackall, "image_alpha", 0, 1, 15);
	c_wait(25);
	c_sound_play(snd_noise);
	c_var_instance(tv_marker, "visible", 0);
	c_wait(15);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 15);
	c_sel(kr);
	c_delayfacing(20, "r");
	c_sel(su);
	c_delayfacing(20, "r");
	c_sel(no);
	c_walkdirect_wait(1143, 101, 60);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E2* So^1, what were you two doing...?/", "obj_town_north_napstablook_slash_Step_0_gml_310_0");
	c_facenext("susie", "L");
	c_msgnextloc("\\EL* Just giving away Kris's old TV./%", "obj_town_north_napstablook_slash_Step_0_gml_312_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_walk_left_lw_neutral);
	c_wait_talk();
	c_sel(no);
	c_sprite(spr_noelle_surprise_left);
	c_wait(15);
	c_sel(su);
	c_sprite(spr_susie_surprised_right_lw);
	c_speaker("noelle");
	c_msgsetloc(0, "\\EC* H..^1. huh!^1? Wait^1, Kris^1, you..^1. you didn't...!/", "obj_town_north_napstablook_slash_Step_0_gml_330_0");
	c_msgnextloc("\\E9* You can't give THAT away^1! It's^1, it's.../", "obj_town_north_napstablook_slash_Step_0_gml_331_0");
	c_facenext("susie", "0");
	c_msgnextloc("\\E0* ..^1. huh^1? Did you want it^1, Noelle...?/%", "obj_town_north_napstablook_slash_Step_0_gml_333_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_autowalk(0);
	c_sprite(spr_noelle_head_down);
	c_imageindex(1);
	c_wait_box(3);
	c_sel(no);
	c_autowalk(1);
	c_facing("u");
	c_halt();
	c_sel(su);
	c_sprite(spr_susie_walk_right_lw_lookback);
	c_wait_talk();
	c_wait(15);
	c_sel(su);
	c_facing("r");
	c_sel(no);
	c_sprite(spr_noelle_surprise_left);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* Huh^1? Faha^1, no^1! I just.../%", "obj_town_north_napstablook_slash_Step_0_gml_363_0");
	c_talk_wait();
	c_wait(30);
	c_sel(no);
	c_sprite(spr_noelle_left_sad_smile);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E9* ..^1. nevermind^1. Faha./%", "obj_town_north_napstablook_slash_Step_0_gml_373_0");
	c_talk_wait();
	c_customfunc(function() {
		scr_flag_set(1756, 1);
	});
	c_waitcustom();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 12);
	c_wait(15);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
