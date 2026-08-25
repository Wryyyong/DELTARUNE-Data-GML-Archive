if (con < 0 && !beach_prompt && !leave_prompt)
	exit;

if (scr_flag_get(1402) > 0) {
	if (con == 0 && obj_mainchara.x <= 8)
		con = 1;

	if (con == 1) {
		con++;
		global.interact = 1;
		obj_mainchara.x = 10;
		scr_speaker("noelle");
		msgsetloc(0, "\\E3* (I don't think we need to go back there...)/%", "obj_town_north_slash_Step_0_gml_21_0");
		d_make();
	}

	if (con == 2 && !d_ex()) {
		con = 0;
		global.interact = 0;
		global.facing = 1;
	}
}

if (beach_prompt) {
	if (obj_mainchara.x >= 1760 && global.interact == 0 && !d_ex()) {
		global.interact = 1;
		obj_mainchara.x -= 2;
		obj_mainchara.x = 1758;
		con = scr_sideb_active() ? 30 : 10;
	}

	if (con == 10) {
		con = 20;
		scr_speaker("susie");
		msgsetloc(0, "\\E0* Wanna call it quits and go to the beach?/", "obj_town_north_slash_Step_0_gml_53_0");
		scr_anyface_next("noelle", "3");
		msgnextloc("\\E3* Umm..^1. can we get some ice cream first?/", "obj_town_north_slash_Step_0_gml_55_0");
		scr_anyface_next("susie", 7);
		msgnextloc("\\E7* Oh^1, hell yeah./%", "obj_town_north_slash_Step_0_gml_57_0");
		var d = d_make();
	}

	if (con == 20 && !d_ex()) {
		con = -1;
		global.interact = 0;

		if (scr_flag_get(1402) > 0)
			con = 0;
	}

	if (con == 30) {
		con = 35;

		if (scr_flag_get(1733) == 0) {
			scr_flag_set(1733, 1);
			scr_speaker("susie");
			msgsetloc(0, "\\ED* ..^1. wait^1. Before you go to the beach.../", "obj_town_north_slash_Step_0_gml_83_0");
			msgnextloc("\\EN* Noelle..^1. wanted some ice cream earlier./", "obj_town_north_slash_Step_0_gml_84_0_b");
			msgnextloc("\\ED* But^1, I couldn't^1, uh^1, find any./", "obj_town_north_slash_Step_0_gml_85_0");
			msgnextloc("\\E2* Wanna help me look?/%", "obj_town_north_slash_Step_0_gml_86_0");
		} else {
			scr_speaker("susie");
			msgsetloc(0, "\\E2* Hey^1, let's go find the ice cream./%", "obj_town_north_slash_Step_0_gml_90_0");
		}

		d_make();
	}

	if (con == 35 && !d_ex()) {
		con = -1;
		global.interact = 0;
	}
}

if (leave_prompt) {
	if (obj_mainchara.x >= 1760 && global.interact == 0 && !d_ex()) {
		global.interact = 1;
		obj_mainchara.x -= 2;
		obj_mainchara.x = 1758;
		con = scr_sideb_active() ? 60 : 30;
	}

	if (con == 30) {
		con = 35;
		global.interact = 1;
		global.msc = -99;
		global.choice = -1;
		global.choicemsg[0] = stringsetloc("Finish#Festival#Go to#Beach", "obj_town_north_slash_Step_0_gml_126_0");
		global.choicemsg[1] = stringsetloc("Continue#being at#Festival", "obj_town_north_slash_Step_0_gml_127_0");
		global.choicemsg[2] = stringset("");
		global.choicemsg[3] = stringset("");
		scr_speaker("noelle");
		msgsetloc(0, "\\E0* Umm^1, should we finish our ice cream at the beach?/", "obj_town_north_slash_Step_0_gml_132_0");
		scr_anyface_next("susie", "A");
		msgnextloc("\\EA* (Guess that means ditching the Festival...?)/", "obj_town_north_slash_Step_0_gml_134_0");
		msgnext("\\C2 ");
		var d = d_make();
	}

	if (con == 35 && global.choice != -1) {
		con = -1;
		k_d(3);

		if (global.choice == 0)
			con = 50;
		else
			con = 40;
	}

	if (con == 40 && !d_ex()) {
		con = 0;
		global.interact = 0;
	}

	if (con == 50 && !d_ex()) {
		con = 51;
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		c_sel(kr);
		c_walk(room_width + 40, 2, 90);
		c_sel(su);
		c_walk(room_width + 40, 2, 90);
		c_sel(no);
		c_walk(room_width + 40, 2, 90);
		c_mus2("volume", 0, 90);
		c_wait(20);
		c_customfunc(function() {
			with (obj_border_controller)
				hide_border(0.011);

			scr_fadeout(90);
		});
		c_wait(100);
		c_customfunc(function() {
			scr_flag_set(1324, 2);
			room_goto(room_beach);
		});
		c_waitcustom();
	}

	if (con == 60) {
		con = 62;
		global.interact = 1;
		global.msc = -99;
		global.choice = -1;
		global.choicemsg[0] = stringsetloc("#Yes", "obj_town_north_slash_Step_0_gml_206_0");
		global.choicemsg[1] = stringsetloc("#No", "obj_town_north_slash_Step_0_gml_207_0");
		global.choicemsg[2] = stringset("");
		global.choicemsg[3] = stringset("");
		scr_speaker("susie");
		msgsetloc(0, "\\EA* Arright^1, done with the Festival...?/", "obj_town_north_slash_Step_0_gml_212_0");
		msgnext("\\C2 ");
		var d = d_make();
	}

	if (con == 62 && global.choice != -1) {
		con = -1;
		k_d(3);

		if (global.choice == 0)
			con = 65;
		else
			con = 68;
	}

	if (con == 68 && !d_ex()) {
		con = 75;
		scr_speaker("susie");
		msgsetloc(0, "\\E8* ..^1. cool^1, I wasn't either./%", "obj_town_north_slash_Step_0_gml_237_0");
		d_make();
	}

	if (con == 75 && !d_ex()) {
		con = -1;
		global.interact = 0;
	}

	if (con == 65 && !d_ex()) {
		con = 70;
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		c_speaker("susie");
		c_msgsetloc(0, "\\ED* ..^1. 'kay then./%", "obj_town_north_slash_Step_0_gml_258_0");
		c_talk_wait();
		c_mus2("volume", 0, 30);
		var kr_x_pos = 1756;
		var kr_y_pos = 106;
		var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 1);
		c_sel(kr);
		c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
		c_delayfacing(kr_walktime + 1, "l");
		var su_x_pos = kr_x_pos - 30;
		var su_y_pos = kr_y_pos - 6;
		var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 1);
		c_sel(su);
		c_walkdirect(su_x_pos, su_y_pos, su_walktime);
		c_delayfacing(su_walktime + 1, "r");
		c_wait(su_walktime + 1 + 15);
		c_speaker("susie");
		c_msgsetloc(0, "\\EN* I gotta go wait for the ice cream^1, so.../%", "obj_town_north_slash_Step_0_gml_283_0");
		c_talk_wait();
		c_sel(su);
		c_facing("susieunhappy");
		c_sprite(spr_susie_head_down_right);
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\ED* Guess I'll..^1. see you later^1, huh./%", "obj_town_north_slash_Step_0_gml_293_0");
		c_talk_wait();
		c_wait(15);
		c_sel(su);
		c_walkdirect_wait(1700, su_y_pos, 30);
		c_wait(60);
		c_speaker("susie");
		c_msgsetloc(0, "\\ER* .../%", "obj_town_north_slash_Step_0_gml_305_0");
		c_talk_wait();
		c_sprite(spr_susie_head_down_left);
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\ES* I.../%", "obj_town_north_slash_Step_0_gml_313_0");
		c_talk_wait();
		c_sel(su);
		c_sprite(spr_susie_walk_right_lw_head_down);
		c_autowalk(0);
		c_imagespeed(0.2);
		c_walkdirect_wait(su_x_pos + 6, su_y_pos, 12);
		c_halt();
		c_speaker("susie");
		c_msgsetloc(0, "\\ET* Kris^1, I'm not good at saying this stuff^1, but.../", "obj_town_north_slash_Step_0_gml_325_0");
		c_msgnextloc("\\ER* Even^1, if we didn't really do anything./", "obj_town_north_slash_Step_0_gml_326_0");
		c_msgnextloc("\\ES* It was nice.../", "obj_town_north_slash_Step_0_gml_327_0");
		c_msgnextloc("\\ET* Seeing the Festival with you./", "obj_town_north_slash_Step_0_gml_328_0");
		c_msgnextloc("\\ES* And stuff./", "obj_town_north_slash_Step_0_gml_329_0");
		c_msgnextloc("\\ED* I.../", "obj_town_north_slash_Step_0_gml_330_0");
		c_msgnextloc("\\Eu* I know me and Noelle are..^1. getting kinda close^1, but/", "obj_town_north_slash_Step_0_gml_331_0");
		c_msgnextloc("\\E8* You're..^1. still a big deal to me^1, too./", "obj_town_north_slash_Step_0_gml_332_0");
		c_msgnextloc("\\ED* So^1, uh.../%", "obj_town_north_slash_Step_0_gml_333_0");
		c_talk_wait();
		c_sel(su);
		c_autodepth(0);
		c_sprite(spr_susie_kris_shake_right_head_down);
		c_sel(kr);
		c_visible(0);
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Cheer..^1. up^1, ok?/%", "obj_town_north_slash_Step_0_gml_345_0");
		c_talk_wait();
		c_sel(kr);
		c_visible(1);
		c_sel(su);
		c_sprite(spr_susie_walk_right_lw_head_down);
		c_autowalk(0);
		c_imagespeed(0.2);
		c_walkdirect_wait(su_x_pos, su_y_pos, 24);
		c_halt();
		c_wait(30);
		c_sel(su);
		c_facing("susielighteyes");
		c_facing("r");
		c_wait(30);
		c_speaker("susie");
		c_msgsetloc(0, "\\E2* See ya!/%", "obj_town_north_slash_Step_0_gml_368_0");
		c_talk_wait();
		c_sel(su);
		c_autowalk(1);
		c_walkdirect_wait(1420, su_y_pos, 90);
		c_mus2("volume", 0, 90);
		c_wait(90);
		c_customfunc(function() {
			scr_fadeout(120);
		});
		c_wait(180);
		c_customfunc(function() {
			global.plot = 160;
			scr_losechar();
			room_goto(room_beach);
		});
		c_waitcustom();
	}
}

if (scr_sideb_active()) {
	var triggered = false;

	with (obj_trigger) {
		if (place_meeting(x, y, obj_mainchara)) {
			if (extflag == "")
				exit;

			triggered = true;
		}
	}

	if (triggered && !d_ex() && global.interact == 0) {
		con = 11;
		obj_mainchara.x = _trigger.x + 10;
		global.interact = 1;
		global.facing = 3;
		_triggered_amount++;

		if (_triggered_amount == 1) {
			scr_speaker("susie");
			msgsetloc(0, "\\E0* Yeah..^1. everyone's over there to see the Festival King and Queen./", "obj_town_north_slash_Step_0_gml_435_0");
			msgnextloc("\\E1* ..^1. it's..^1. lame^1, right^1? I mean^1, like.../", "obj_town_north_slash_Step_0_gml_436_0");
			msgnextloc("\\E2* Why's it gotta be a King and Queen?/", "obj_town_north_slash_Step_0_gml_437_0");
			msgnextloc("\\EA* ..^1. whatever we are^1, it's cooler^1, right^1? Right?/", "obj_town_north_slash_Step_0_gml_438_0");
			msgnextloc("\\EM* Uh..^1. not in a weird way^1. Y'know./%", "obj_town_north_slash_Step_0_gml_439_0");
		} else {
			scr_speaker("susie");
			msgsetloc(0, "\\EA* Royalty shmoyalty./", "obj_town_north_slash_Step_0_gml_443_0");
			msgnextloc("\\E9* WE rule the Festival right now^1, right?/%", "obj_town_north_slash_Step_0_gml_444_0");
		}

		var d = d_make();
		d.side = 0;
	}

	if (con == 11 && !d_ex()) {
		con = -1;
		global.interact = 0;
	}
}

if (con == 100 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (A door^1. You haven't attempted to open it in a long time.)/%", "obj_town_north_slash_Step_0_gml_466_0");
	d_make();
}

if (con == 110 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;

	if (scr_flag_get(1451) == 0) {
		scr_flag_set(1451, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* (Through the window^1, you see Catti wearing a weird outfit.)/", "obj_town_north_slash_Step_0_gml_482_0");
		msgnextloc("* (Her sister tries to lick her face clean while Catti pushes her away.)/", "obj_town_north_slash_Step_0_gml_483_0");
		msgnextloc("* (..^1. you don't need to watch this.)/%", "obj_town_north_slash_Step_0_gml_484_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (You don't need to watch this.)/%", "obj_town_north_slash_Step_0_gml_488_0");
	}

	d_make();
}

if (con == 120 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (A grill upgraded by Sans.)/", "obj_town_north_slash_Step_0_gml_502_0");
	msgnextloc("* (..^1. but how important to Sans can a grill be?)/%", "obj_town_north_slash_Step_0_gml_503_0");
	d_make();
}

if (con == 130 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;

	if (scr_sideb_active()) {
		if (scr_flag_get(1758) == 0) {
			scr_flag_set(1758, 2);
			scr_speaker("susie");
			msgsetloc(0, "\\E0* Ever wish you could just^1, be in people's houses?/", "obj_town_north_slash_Step_0_gml_521_0");
			msgnextloc("\\EK* Not like^1, stealing^1. Just like^1, looking^1. Seeing their stuff./", "obj_town_north_slash_Step_0_gml_522_0");
			msgnextloc("\\EL* ..^1. it's cool when people have stuff./%", "obj_town_north_slash_Step_0_gml_523_0");
		} else {
			scr_speaker("susie");
			msgsetloc(0, "\\E0* Like^1, look in the window./", "obj_town_north_slash_Step_0_gml_527_0");
			msgnextloc("\\EL* Scale trimmer^1. We could use it on your hair./%", "obj_town_north_slash_Step_0_gml_528_0");
		}
	} else if (scr_flag_get(1758) == 0) {
		scr_flag_set(1758, 1);
		scr_speaker("no_name");
		msgsetloc(0, "* (You don't hear any hissing or screaming.)/", "obj_town_north_slash_Step_0_gml_537_0");
		msgnextloc("* (No one must be home.)/", "obj_town_north_slash_Step_0_gml_538_0");
		scr_anyface_next("noelle", "B");
		msgnextloc("\\EB* (Kris^1? Why are you^1, um^1, looking here?)/%", "obj_town_north_slash_Step_0_gml_540_0");
	} else {
		scr_speaker("noelle");
		msgsetloc(0, "\\EB* (Kris^1, we really don't need to mess around here...)/%", "obj_town_north_slash_Step_0_gml_544_0");
	}

	d_make();
}

if (con == 140 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E0* Looks like your dad's in there./", "obj_town_north_slash_Step_0_gml_559_0");
	msgnextloc("\\ED* ..^1. guess we don't need to hang out with him./%", "obj_town_north_slash_Step_0_gml_560_0");
	d_make();
}

if (con == 145 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EK* ..^1. what^1? You want to hang out with the flowers?/%", "obj_town_north_slash_Step_0_gml_571_0");
	d_make();
}

if (con == 200 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
