if (beard_trigger != -4) {
	var triggered = false;

	with (obj_trigger) {
		if (place_meeting(x, y, obj_mainchara)) {
			if (extflag == "beard_trigger")
				triggered = true;
		}
	}

	if (triggered) {
		con = 82;

		with (obj_trigger) {
			if (extflag == "beard_trigger")
				instance_destroy();
		}

		beard_trigger = -4;
	}
}

if (con < 0)
	exit;

if (con == 1 && !d_ex()) {
	con = 2;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#King?#Queen?", "obj_town_north_catty_house_slash_Step_0_gml_44_0");
	global.choicemsg[1] = stringsetloc("#No", "obj_town_north_catty_house_slash_Step_0_gml_45_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* Heighbor^1, neighbor^1! Votin' for the Festival King and Queen?/", "obj_town_north_catty_house_slash_Step_0_gml_50_0");
	msgnext("\\C2 ");
	d = d_make();
}

if (con == 2 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		if (scr_flag_get(1738) == 0)
			scr_flag_set(1738, 1);

		scr_speaker("no_name");
		msgsetloc(0, "* What^1? Didn't your dad tell ya!^1? Well^1, me dad'll tell ya^1, then./", "obj_town_north_catty_house_slash_Step_0_gml_69_0");
		msgnextloc("* Fill out a pape^1, put it in the box^1, counter 'em up.../", "obj_town_north_catty_house_slash_Step_0_gml_70_0");
		msgnextloc("* Then tonight^1, on the Hometown Holiday Manor stage.../", "obj_town_north_catty_house_slash_Step_0_gml_71_0");
		msgnextloc("* Mayor Carol will crown two lucky lovey dovers KING and QUEEN!/", "obj_town_north_catty_house_slash_Step_0_gml_72_0");
		msgnextloc("* These two freaks will get to lead the Couples Parade.../", "obj_town_north_catty_house_slash_Step_0_gml_73_0");
		msgnextloc("* As all the couples in town walk hand-in-hand^1, down to City Hall.../", "obj_town_north_catty_house_slash_Step_0_gml_74_0");
		msgnextloc("* With Rudy's bmewtiful lights twinklin' all around!/", "obj_town_north_catty_house_slash_Step_0_gml_75_0");
		scr_anyface_next("susie", "w");
		msgnextloc("\\Ew* Oh./", "obj_town_north_catty_house_slash_Step_0_gml_77_0");
		scr_anyface_next("noelle", "6");
		msgnextloc("\\E6* You^1, um^1, never knew about that part^1, Susie?/", "obj_town_north_catty_house_slash_Step_0_gml_79_0");
		scr_anyface_next("susie", "M");
		msgnextloc("\\EM* No^1? I thought it was just like..^1. bumper cars and $`#!$./", "obj_town_north_catty_house_slash_Step_0_gml_81_0");
		msgnextloc("\\Ev* But^1, uh^1. The other thing sounds cool^1. To watch^1. Maybe./", "obj_town_north_catty_house_slash_Step_0_gml_82_0");
		scr_anyface_next("noelle", "Q");
		msgnextloc("\\EQ* Umm^1, sure..^1. watching^1! That..^1. would be nice...!/%", "obj_town_north_catty_house_slash_Step_0_gml_84_0");
		d_make();
	}
}

if (con == 3 && !d_ex()) {
	con = 100;
	scr_speaker("no_name");
	msgsetloc(0, "* Not a romantic like your brother Douglas^1, eh^1, sploinky?/", "obj_town_north_catty_house_slash_Step_0_gml_95_0");
	msgnextloc("* Just go as friends^1! ..^1. 's what I do with my wife^1! Heheheh!/%", "obj_town_north_catty_house_slash_Step_0_gml_96_0");
	d_make();
}

if (con == 5 && !d_ex() && global.interact == 0) {
	con = 10;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(381, cameray(), 10);
	var kr_x_pos = 530;
	var kr_y_pos = kr_actor.y;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = 550;
	var su_y_pos = kr_actor.y - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = 507;
	var no_y_pos = kr_actor.y - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(no);

	if (no_actor.y < 70)
		c_walkdirect_wait(no_actor.x, 70, 8);

	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(no_walktime + 1);
	c_speaker("no_name");
	c_msgsetloc(0, "* (It's the voting box for Festival King and Queen.)/", "obj_town_north_catty_house_slash_Step_0_gml_140_0");
	c_facenext("susie", 0);
	c_msgnextloc("\\E0* Pssh^1, who cares^1. What do you even get for winning?/", "obj_town_north_catty_house_slash_Step_0_gml_142_0");
	c_facenext("noelle", 3);
	c_msgnextloc("\\E3* Umm..^1. I think you get a crown?/", "obj_town_north_catty_house_slash_Step_0_gml_144_0");
	c_facenext("susie", 7);
	c_msgnextloc("\\E7* A crown^1? Alright^1, everyone vote me for King./", "obj_town_north_catty_house_slash_Step_0_gml_146_0");
	c_facenext("noelle", 6);
	c_msgnextloc("\\E6* (K-Kris^1? Could you vote for me as..^1. Queen?)/%", "obj_town_north_catty_house_slash_Step_0_gml_148_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_facing("l");
	c_sel(no);
	c_facing("r");
	c_wait_box(4);
	c_sel(su);
	c_sprite(spr_susie_surprised_left_lw);
	c_wait_box(6);
	c_sel(su);
	c_sprite(spr_susie_walk_left_lw_lookback);
	c_sel(no);
	c_sprite(spr_noelle_surprise_right_blush);
	c_wait_box(7);
	c_sel(su);
	c_facing("u");
	c_sel(no);
	c_sprite(spr_noelle_walk_right_blush);
	c_wait_talk();
	c_sel(no);
	c_facing("u");
	c_wait(15);
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Kris", "obj_town_north_catty_house_slash_Step_0_gml_188_0"), stringsetloc("#Susie", "obj_town_north_catty_house_slash_Step_0_gml_189_0"), stringsetloc("Noelle", "obj_town_north_catty_house_slash_Step_0_gml_190_0"), stringset("")];

	if (scr_flag_get(349) == 0)
		global.choicemsg[3] = stringsetloc("Berdly", "obj_town_north_catty_house_slash_Step_0_gml_196_0");

	c_speaker("no_name");
	c_msgsetloc(0, "* (You took a ballot.)/", "obj_town_north_catty_house_slash_Step_0_gml_200_0");
	c_msgnextloc("* (Who do you write down as King?)/", "obj_town_north_catty_house_slash_Step_0_gml_201_0");

	if (scr_flag_get(349) == 0)
		c_msgnext("\\C4");
	else
		c_msgnext("\\C3");

	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 10 && global.choice != -1 && customcon == 1) {
	con = 15;
	customcon = 0;
	k_d(3);
	scr_flag_set(1333, global.choice + 1);
	c_waitcustom_end();
	var voted_name = "";

	switch (global.choice) {
		case 0:
			voted_name = stringsetloc("Kris", "obj_town_north_catty_house_slash_Step_0_gml_228_0");
			break;

		case 1:
			voted_name = stringsetloc("Susie", "obj_town_north_catty_house_slash_Step_0_gml_231_0");
			break;

		case 2:
			voted_name = stringsetloc("Noelle", "obj_town_north_catty_house_slash_Step_0_gml_234_0");
			break;

		case 3:
			voted_name = stringsetloc("Berdly", "obj_town_north_catty_house_slash_Step_0_gml_237_0");
			break;
	}

	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Kris", "obj_town_north_catty_house_slash_Step_0_gml_245_0");
	global.choicemsg[1] = stringsetloc("#Susie", "obj_town_north_catty_house_slash_Step_0_gml_246_0");
	global.choicemsg[2] = stringsetloc("Noelle", "obj_town_north_catty_house_slash_Step_0_gml_247_0");
	global.choicemsg[3] = stringsetloc("Queen", "obj_town_north_catty_house_slash_Step_0_gml_248_0");
	c_speaker("no_name");
	c_msgsetsubloc(0, "* (~1 was written down as King.)/", voted_name, "obj_town_north_catty_house_slash_Step_0_gml_251_0");
	c_msgnextloc("* (Who do you write down as Queen?)/", "obj_town_north_catty_house_slash_Step_0_gml_252_0");
	c_msgnext("\\C4 ");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 15 && global.choice != -1 && customcon == 1) {
	con = 20;
	customcon = 0;
	k_d(3);
	scr_flag_set(1334, global.choice + 1);
	c_waitcustom_end();
	var voted_name = "";

	switch (global.choice) {
		case 0:
			voted_name = stringsetloc("Kris", "obj_town_north_catty_house_slash_Step_0_gml_278_0");
			break;

		case 1:
			voted_name = stringsetloc("Susie", "obj_town_north_catty_house_slash_Step_0_gml_281_0");
			break;

		case 2:
			voted_name = stringsetloc("Noelle", "obj_town_north_catty_house_slash_Step_0_gml_284_0");
			break;

		case 3:
			voted_name = stringsetloc("Queen", "obj_town_north_catty_house_slash_Step_0_gml_287_0");
			break;
	}

	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("Show to#Noelle#and Vote", "obj_town_north_catty_house_slash_Step_0_gml_295_0");
	global.choicemsg[1] = stringsetloc("Vote Without#Showing#Noelle", "obj_town_north_catty_house_slash_Step_0_gml_296_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");

	if (global.lang == "ja")
		scr_choiceradjust(11);

	c_speaker("no_name");
	c_msgsetsubloc(0, "* (~1 was written down as Queen.)/", voted_name, "obj_town_north_catty_house_slash_Step_0_gml_301_0");
	c_msgnextloc("* (What do you do with the ballot?)/", "obj_town_north_catty_house_slash_Step_0_gml_302_0");
	c_msgnext("\\C2 ");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 20 && global.choice != -1 && customcon == 1) {
	con = -1;
	customcon = 0;
	k_d(3);
	scr_flag_set(1335, global.choice + 1);
	c_waitcustom_end();

	if (global.choice == 0)
		con = 25;

	if (global.choice == 1)
		con = 90;

	c_waitcustom();
}

if (con == 25 && !d_ex() && customcon == 1) {
	con = 30;
	customcon = 0;
	c_waitcustom_end();
	var voted_pair = scr_flag_get(1333) + scr_flag_get(1334);

	switch (voted_pair) {
		case 2:
			con = 35;
			break;

		case 3:
			con = 35;
			break;

		case 4:
			con = 40;

			if (scr_flag_get(1334) == 2)
				con = 45;

			break;

		case 5:
			con = 50;

			if (scr_flag_get(1333) == 3)
				con = 55;

			if (scr_flag_get(1333) == 4)
				con = 35;

			break;

		case 6:
			con = 60;

			if (scr_flag_get(1333) == 4)
				con = 65;

			break;

		case 7:
			con = 70;
			break;
	}

	if (scr_flag_get(1334) == 4)
		con = 75;

	c_waitcustom();
}

if (con == 35 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* (Thanks for voting^1, Kris..^1. I really appreciate that you...)/", "obj_town_north_catty_house_slash_Step_0_gml_410_0");
	c_msgnextloc("\\E5* (...)/", "obj_town_north_catty_house_slash_Step_0_gml_411_0");
	c_msgnextloc("\\EE* (Kris!?)/", "obj_town_north_catty_house_slash_Step_0_gml_412_0");
	c_msgnextloc("\\EH* (You're just doing this to tease me^1, aren't you!)/", "obj_town_north_catty_house_slash_Step_0_gml_413_0");
	c_msgnextloc("\\EI* (Y-you don't have to SPECIFICALLY write \"not noelle\" on it!!)/", "obj_town_north_catty_house_slash_Step_0_gml_414_0");
	c_msgnextloc("\\EH* (And draw a picture of the two of you high fiving!)/", "obj_town_north_catty_house_slash_Step_0_gml_415_0");
	c_msgnextloc("\\E8* (O..^1. oh yeah^1, well^1, look at what I'm drawing!)/", "obj_town_north_catty_house_slash_Step_0_gml_416_0");
	c_facenext("susie", 6);
	c_msgnextloc("\\E6* Woah^1, why are you drawing a grave that says \"Kris?\"/", "obj_town_north_catty_house_slash_Step_0_gml_418_0");
	c_facenext("noelle", 22);
	c_msgnextloc("\\EM* H-huh!^1? D-don't look at this^1! It's just^1, umm...!/", "obj_town_north_catty_house_slash_Step_0_gml_420_0");
	c_facenext("susie", "C");
	c_msgnextloc("\\EC* Damn^1, I didn't know we could draw stuff on it.../%", "obj_town_north_catty_house_slash_Step_0_gml_422_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 40 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E2* K..^1. Kris^1? Why'd you put..^1. us...?/", "obj_town_north_catty_house_slash_Step_0_gml_437_0");
	c_msgnextloc("\\E8* And..^1. you don't even remember how to spell my--/", "obj_town_north_catty_house_slash_Step_0_gml_438_0");
	c_msgnextloc("\\E5* .../", "obj_town_north_catty_house_slash_Step_0_gml_439_0");
	c_msgnextloc("\\E9* (I remember when Kris and I were little...)/", "obj_town_north_catty_house_slash_Step_0_gml_440_0");
	c_msgnextloc("\\E5* (Azzy and Dess were trying to win^1, too.)/", "obj_town_north_catty_house_slash_Step_0_gml_441_0");
	c_msgnextloc("\\E9* (Obviously^1, we were supposed to vote for them^1, but...)/", "obj_town_north_catty_house_slash_Step_0_gml_442_0");
	c_msgnextloc("\\Ed* (I..^1. told Kris that we should put our names in instead.)/", "obj_town_north_catty_house_slash_Step_0_gml_443_0");
	c_msgnextloc("\\E3* (Naively^1, I actually believed so hard we might win...)/", "obj_town_north_catty_house_slash_Step_0_gml_444_0");
	c_msgnextloc("\\E9* (I remember crying when Dess and Azzy's names were announced.)/", "obj_town_north_catty_house_slash_Step_0_gml_445_0");
	c_msgnextloc("\\Ee* (..^1. how could the two of us win?)/", "obj_town_north_catty_house_slash_Step_0_gml_446_0");
	c_msgnextloc("\\Ed* (We could hardly spell each others' names correctly...)/", "obj_town_north_catty_house_slash_Step_0_gml_447_0");
	c_msgnextloc("\\Ee* (...)/", "obj_town_north_catty_house_slash_Step_0_gml_448_0");
	c_msgnextloc("\\Ed* (\"Noel Hollyday\" &\"Kris Dreamer\")/", "obj_town_north_catty_house_slash_Step_0_gml_449_0");
	c_msgnextloc("\\Ed* (I'll put those names down^1, too.)/", "obj_town_north_catty_house_slash_Step_0_gml_450_0");
	c_msgnextloc("\\Ed* (I still think they deserve to win...)/%", "obj_town_north_catty_house_slash_Step_0_gml_451_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 45 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* (Thanks for voting^1, Kris..^1. I really appreciate that you...)/", "obj_town_north_catty_house_slash_Step_0_gml_466_0");
	c_msgnextloc("\\E5* (...)/", "obj_town_north_catty_house_slash_Step_0_gml_467_0");
	c_msgnextloc("\\EE* (Kris!?)/", "obj_town_north_catty_house_slash_Step_0_gml_468_0");
	c_msgnextloc("\\EH* (You're just doing this to tease me^1, aren't you!)/", "obj_town_north_catty_house_slash_Step_0_gml_469_0");
	c_msgnextloc("\\EI* (Y-you don't have to write \"not noelle\" on it!!)/", "obj_town_north_catty_house_slash_Step_0_gml_470_0");
	c_msgnextloc("\\EK* (And draw a picture of both Susies high fiving!)/", "obj_town_north_catty_house_slash_Step_0_gml_471_0");
	c_msgnextloc("\\E3* (...)/", "obj_town_north_catty_house_slash_Step_0_gml_472_0");
	c_msgnextloc("\\E2* (But^1, if I think about it^1, um...)/", "obj_town_north_catty_house_slash_Step_0_gml_473_0");
	c_msgnextloc("\\E6* (I guess I'd rather see Susie win no matter what^1, too...)/", "obj_town_north_catty_house_slash_Step_0_gml_474_0");
	c_msgnextloc("\\ER* (OK^1! I'll vote for her for King and Queen^1, too!!)/", "obj_town_north_catty_house_slash_Step_0_gml_475_0");
	c_facenext("susie", 6);
	c_msgnextloc("\\E6* Why the heck are you voting for me for both?/", "obj_town_north_catty_house_slash_Step_0_gml_477_0");
	c_facenext("noelle", 21);
	c_msgnextloc("\\EL* Huh^1? Umm^1, I mean.../", "obj_town_north_catty_house_slash_Step_0_gml_479_0");
	c_facenext("susie", 20);
	c_msgnextloc("\\EK* Damn^1, I should have done that^1! Two crowns.../%", "obj_town_north_catty_house_slash_Step_0_gml_481_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 50 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* (Thanks for voting^1, Kris.)/", "obj_town_north_catty_house_slash_Step_0_gml_496_0");
	c_msgnextloc("\\E3* (In return^1, I..^1. I'll..^1. um..^1. when the internet's back...)/", "obj_town_north_catty_house_slash_Step_0_gml_497_0");
	c_msgnextloc("\\E2* (I'll give you 100 cheasy points and a shoutout on my blog!)/", "obj_town_north_catty_house_slash_Step_0_gml_498_0");
	c_msgnextloc("\\E8* (..^1. um^1, unless that's..^1. hey^1, don't erase your answer!)/%", "obj_town_north_catty_house_slash_Step_0_gml_499_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 55 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E4* (Thank you for voting^1, Kris.)/", "obj_town_north_catty_house_slash_Step_0_gml_514_0");
	c_msgnextloc("\\E3* (You^1, um^1, got the order wrong^1, so...)/", "obj_town_north_catty_house_slash_Step_0_gml_515_0");
	c_msgnextloc("\\E8* (I don't think the votes will matter^1, but...)/%", "obj_town_north_catty_house_slash_Step_0_gml_516_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 60 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E3* (Thank you for voting^1, Kris.)/", "obj_town_north_catty_house_slash_Step_0_gml_531_0");
	c_msgnextloc("\\E2* (I^1, um^1, kind of wanted to be with Susie^1, but...)/", "obj_town_north_catty_house_slash_Step_0_gml_532_0");
	c_msgnextloc("\\E4* (But every vote counts^1, right?)/%", "obj_town_north_catty_house_slash_Step_0_gml_533_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 65 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E3* K..^1. Kris^1? If you write like that^1, you're gonna.../", "obj_town_north_catty_house_slash_Step_0_gml_548_0");
	c_msgnextloc("\\E2* You're gonna rip up the paper.../", "obj_town_north_catty_house_slash_Step_0_gml_549_0");
	c_msgnextloc("\\E4* Here^1, let me rewrite it for you!/", "obj_town_north_catty_house_slash_Step_0_gml_550_0");
	c_msgnextloc("\\E3* Susie is Queen^1, and the King is.../", "obj_town_north_catty_house_slash_Step_0_gml_551_0");
	c_msgnextloc("\\EG* /", "obj_town_north_catty_house_slash_Step_0_gml_552_0");
	c_facenext("susie", 6);
	c_msgnextloc("\\E6* ..^1. huh^1? Noelle^1, why are you ripping up that paper?/", "obj_town_north_catty_house_slash_Step_0_gml_554_0");
	c_facenext("noelle", 20);
	c_msgnextloc("\\EK* Just^1, um^1, helping Kris!/%", "obj_town_north_catty_house_slash_Step_0_gml_556_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 70 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	berdly_marker = scr_marker(camerax() + view_wport[0] + 100, kr_actor.y + 30, berdly_sprite_left);
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\EG* .../", "obj_town_north_catty_house_slash_Step_0_gml_573_0");
	c_msgnextloc("\\EH* Kris^1? Why did you..^1. vote.../", "obj_town_north_catty_house_slash_Step_0_gml_574_0");
	c_msgnextloc("\\EI* ..^1. for me and Berdly...?/%", "obj_town_north_catty_house_slash_Step_0_gml_575_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_neutral);
	c_sel(su);
	c_facing("susieunhappy");
	c_facing("l");
	c_wait_talk();
	c_sel(kr);
	c_delayfacing(25, "d");
	c_sel(no);
	c_delaycmd(25, "sprite", spr_noelle_walk_down_lw_neutral);
	c_sel(su);
	c_delayfacing(25, "d");
	c_customfunc(function() {
		with (berdly_marker) {
			image_speed = 0.8;
			scr_lerpvar("x", xstart, 530, 30);
			scr_delay_var("image_speed", 0, 31);
		}
	});
	c_wait(31);
	c_var_instance(berdly_marker, "sprite_index", berdly_sprite_up);
	c_customfunc(function() {
		with (berdly_marker)
			scr_shakeobj();
	});
	c_wait(5);
	c_speaker("berdly");
	c_msgsetloc(0, "\\E3* Kris!^1? You did WHAT!?/", "obj_town_north_catty_house_slash_Step_0_gml_622_0");
	c_msgnextloc("\\EJ* Voting me for King..^1. sure^1. Objectively correct./", "obj_town_north_catty_house_slash_Step_0_gml_623_0");
	c_msgnextloc("\\E3* But voting NOELLE for Queen...?/", "obj_town_north_catty_house_slash_Step_0_gml_624_0");
	c_msgnextloc("\\E9* Did you even ASK?/", "obj_town_north_catty_house_slash_Step_0_gml_625_0");
	c_facenext("noelle", "6");
	c_msgnextloc("\\E6* B..^1. Berdly^1? You actually..^1. understand?/", "obj_town_north_catty_house_slash_Step_0_gml_627_0");
	c_facenext("berdly", "I");
	c_msgnextloc("\\EI* Of course^1, my dear Noelle./%", "obj_town_north_catty_house_slash_Step_0_gml_629_0");
	c_talk_wait();
	c_customfunc(function() {
		with (berdly_marker) {
			image_speed = 0.2;
			scr_lerpvar("y", ystart, y - 10, 12);
			scr_delay_var("image_speed", 0, 13);
			scr_delay_var("image_index", 0, 13);
		}
	});
	c_wait(13);

	if (scr_flag_get(1337) == 0) {
		c_speaker("berdly");
		c_msgsetloc(0, "\\EA* Kris^1, that's cruel to the other suitors!/", "obj_town_north_catty_house_slash_Step_0_gml_649_0");
		c_msgnextloc("\\EE* EVERYONE should have a fair chance to be my Queen!/", "obj_town_north_catty_house_slash_Step_0_gml_650_0");
		c_msgnextloc("\\EL* Measure first^1, the dokis of our heart./", "obj_town_north_catty_house_slash_Step_0_gml_651_0");
		c_msgnextloc("\\E7* Then ONLY AFTER..^1. do we vote^1. With heart-dotted i's./", "obj_town_north_catty_house_slash_Step_0_gml_652_0");
		c_msgnextloc("\\EJ* That's what Democracy is^1, Kris./", "obj_town_north_catty_house_slash_Step_0_gml_653_0");
		c_msgnextloc("\\E7* Deciding the King and Queen^1, correctly./%", "obj_town_north_catty_house_slash_Step_0_gml_654_0");
		c_talk_wait();
		c_customfunc(function() {
			with (berdly_marker) {
				image_speed = 0.2;
				scr_lerpvar("y", y, ystart, 12);
				scr_delay_var("image_speed", 0, 13);
				scr_delay_var("image_index", 0, 13);
			}
		});
		c_wait(13);
		c_speaker("berdly");
		c_msgsetloc(0, "\\E9* And Noelle?/", "obj_town_north_catty_house_slash_Step_0_gml_670_0");
		c_facenext("noelle", 1);
		c_msgnextloc("\\E1* ..^1. yes?/", "obj_town_north_catty_house_slash_Step_0_gml_672_0");
		c_facenext("berdly", 8);
		c_msgnextloc("\\E8* Shame on you for getting Kris to cheat in your favor./", "obj_town_north_catty_house_slash_Step_0_gml_674_0");
		c_facenext("noelle", "K");
		c_msgnextloc("\\EK* HUH???/%", "obj_town_north_catty_house_slash_Step_0_gml_676_0");
		c_talk();
		c_wait_box(6);
		c_sel(no);
		c_sprite(spr_noelle_shocked_lw);
		c_shakeobj();
		c_wait_talk();
		c_var_instance(berdly_marker, "sprite_index", berdly_sprite_right);
		c_customfunc(function() {
			with (berdly_marker) {
				image_speed = 0.2;
				scr_lerpvar("x", 530, xstart, 60);
				scr_delay_var("image_speed", 0, 61);
			}
		});
		c_wait(60);
		c_sel(no);
		c_shakeobj();
		c_speaker("noelle");
		c_msgsetloc(0, "\\EK* ..^1. HUH???/%", "obj_town_north_catty_house_slash_Step_0_gml_705_0");
		c_talk_wait();
	} else {
		c_speaker("berdly");
		c_msgsetloc(0, "\\E9* Kris..^1. I can't believe I have to explain this^1, but.../", "obj_town_north_catty_house_slash_Step_0_gml_710_0");
		c_msgnextloc("\\EA* You need to consider others' feelings before you act./", "obj_town_north_catty_house_slash_Step_0_gml_711_0");
		c_msgnextloc("\\EM* Noelle..^1. is with Susie now./%", "obj_town_north_catty_house_slash_Step_0_gml_712_0");
		c_talk_wait();
		c_customfunc(function() {
			with (berdly_marker) {
				image_speed = 0.2;
				scr_lerpvar("y", y, ystart, 12);
				scr_delay_var("image_speed", 0, 13);
				scr_delay_var("image_index", 0, 13);
			}
		});
		c_wait(13);
		c_speaker("berdly");
		c_msgsetloc(0, "\\EE* So^1, it's only right..^1. to vote for both of them./", "obj_town_north_catty_house_slash_Step_0_gml_728_0");
		c_facenext("noelle", "4");
		c_msgnextloc("\\E4* (Aww^1, thanks^1, Berdly.)/", "obj_town_north_catty_house_slash_Step_0_gml_730_0");
		c_facenext("berdly", "5");
		c_msgnextloc("\\E5* As Queens^1. I can still be King./", "obj_town_north_catty_house_slash_Step_0_gml_732_0");
		c_msgnextloc("\\E7* But only as a puppet monarchy./", "obj_town_north_catty_house_slash_Step_0_gml_733_0");
		c_msgnextloc("\\EE* And if I win^1, I will use all the powers vested in me.../", "obj_town_north_catty_house_slash_Step_0_gml_734_0");
		c_msgnextloc("\\EM* To promote^1. The love of these two beautiful girls./", "obj_town_north_catty_house_slash_Step_0_gml_735_0");
		c_msgnextloc("\\EF* And if they want to kiss me^1, that's their problem./", "obj_town_north_catty_house_slash_Step_0_gml_736_0");
		c_msgnextloc("\\E7* GoodBYE^1, Kris./%", "obj_town_north_catty_house_slash_Step_0_gml_737_0");
		c_talk();
		c_wait_box(2);
		c_sel(no);
		c_facing("d");
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_walk_down_lw_neutral);
		c_wait_box(8);
		c_sel(no);
		c_sprite(spr_noelle_shocked_lw);
		c_shakeobj();
		c_wait_talk();
		c_var_instance(berdly_marker, "sprite_index", berdly_sprite_right);
		c_customfunc(function() {
			with (berdly_marker) {
				image_speed = 0.2;
				scr_lerpvar("x", 530, xstart, 60);
				scr_delay_var("image_speed", 0, 61);
			}
		});
		c_wait(60);
		c_sel(no);
		c_shakeobj();
		c_speaker("noelle");
		c_msgsetloc(0, "\\EK* ..^1. HUH???/%", "obj_town_north_catty_house_slash_Step_0_gml_774_0");
		c_talk_wait();
	}

	c_sel(no);
	c_facing("r");
	c_sel(su);
	c_facing("j");
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		with (berdly_marker)
			instance_destroy();
	});
	c_waitcustom();
}

if (con == 75 && !d_ex() && customcon == 1) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_speaker("noelle");
	c_msgsetloc(0, "\\E3* (Kris??^1? You put \"Queen?\" You have to put someone's name!)/", "obj_town_north_catty_house_slash_Step_0_gml_804_0");
	c_facenext("susie", 9);
	c_msgnextloc("\\E9* HAHAHA^1! Nice^1, Kris^1! I did the same thing!/", "obj_town_north_catty_house_slash_Step_0_gml_806_0");
	c_msgnextloc("\\E2* Queen's obviously gotta be Queen./", "obj_town_north_catty_house_slash_Step_0_gml_807_0");
	c_facenext("noelle", "H");
	c_msgnextloc("\\EH* H..^1. huh^1? Should I have written \"King\" too^1, then?/", "obj_town_north_catty_house_slash_Step_0_gml_809_0");
	c_facenext("susie", 20);
	c_msgnextloc("\\EK* Nah^1, he sucks^1. And has a crown already./%", "obj_town_north_catty_house_slash_Step_0_gml_811_0");
	c_talk_wait();
	c_waitcustom();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 95 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The votes have already been cast.)/%", "obj_town_north_catty_house_slash_Step_0_gml_844_0");
	d_make();
}

if (con == 80 && !d_ex()) {
	con = 82;
	npc_animate = true;
	global.interact = 1;

	if (scr_flag_get(1336) == 0)
		scr_flag_set(1336, 1);

	with (beard_trigger)
		instance_destroy();

	beard_trigger = -4;
	var small_text = stringsetloc("It's fine!!!!", "obj_town_north_catty_house_slash_Step_0_gml_864_0");
	scr_smallface(0, "noelle", 20, camerax() - 60, cameray() + 230, small_text);
	scr_speaker("jockington");
	msgsetloc(0, "* Look^1, Noelle^1,^1! I'm^1, on track to be both King^1, and Queen!/", "obj_town_north_catty_house_slash_Step_0_gml_868_0");
	scr_anyface_next("noelle", "I");
	msgnextloc("\\EI* Oh^1, Jockington^1! Should've known with how popular you are!/", "obj_town_north_catty_house_slash_Step_0_gml_870_0");
	scr_anyface_next("jockington", 0);
	msgnextloc("* It's all because you^1, Always vote for me^1, Noelle^1! Haha!/", "obj_town_north_catty_house_slash_Step_0_gml_872_0");
	msgnextloc("* Thanks 1 million!/", "obj_town_north_catty_house_slash_Step_0_gml_873_0");
	scr_anyface_next("noelle", 16);
	msgnextloc("\\EG* .../", "obj_town_north_catty_house_slash_Step_0_gml_875_0");
	scr_anyface_next("jockington", 0);
	msgnextloc("* Thanks 1 million^1, and 1!\\f0/", "obj_town_north_catty_house_slash_Step_0_gml_877_0");
	msgnextloc("* Haha^1, this Event is the trigger^1,/", "obj_town_north_catty_house_slash_Step_0_gml_878_0");
	msgnextloc("* For me to have the confidence^1, to grow facial hair./", "obj_town_north_catty_house_slash_Step_0_gml_879_0");
	msgnextloc("* It's a defining^1, moment of my Adolescence!/", "obj_town_north_catty_house_slash_Step_0_gml_880_0");
	msgnextloc("* Oh no^1! I can already feel it^1, happening!/%", "obj_town_north_catty_house_slash_Step_0_gml_881_0");
	d_make();
}

if (con == 82 && !d_ex()) {
	con = 100;
	npc_animate = false;

	if (scr_flag_get(1336) < 2)
		scr_flag_set(1336, 2);

	snd_play(snd_whip_crack_only);

	with (jockington_npc)
		sprite_index = spr_jockington_lt_beard;
}

if (con == 85 && !d_ex()) {
	con = 100;
	npc_animate = true;
	global.interact = 1;
	scr_speaker("jockington");
	msgsetloc(0, "* I think I need to^1, Shave!/", "obj_town_north_catty_house_slash_Step_0_gml_911_0");
	msgnextloc("* But^1, my beard^1, was Grown^1. It cannot be Undone./%", "obj_town_north_catty_house_slash_Step_0_gml_912_0");
	d_make();
}

if (con == 90 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Photo spot for Festival King and Queen.)/%", "obj_town_north_catty_house_slash_Step_0_gml_925_0");
	d_make();
}

if (con == 110 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EA* Doing the King Queen vote thing with Noelle was fun./", "obj_town_north_catty_house_slash_Step_0_gml_938_0");
	msgnextloc("\\E2* I put down me and her^1, plus some extra epic drawings./", "obj_town_north_catty_house_slash_Step_0_gml_939_0");
	msgnextloc("\\E9* See^1? I used the green pen for my radioactive breath./", "obj_town_north_catty_house_slash_Step_0_gml_940_0");
	msgnextloc("\\ED* ..^1. she voted before I saw hers^1, though./", "obj_town_north_catty_house_slash_Step_0_gml_941_0");
	msgnextloc("\\EN* She was like^1, super excited to write it^1. Heh./%", "obj_town_north_catty_house_slash_Step_0_gml_942_0");
	d_make();
}

if (con == 112 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EN* Yeah^1, you kinda missed out^1. But like./", "obj_town_north_catty_house_slash_Step_0_gml_952_0");
	msgnextloc("\\E2* I'll redraw it on the table for you later./", "obj_town_north_catty_house_slash_Step_0_gml_953_0");
	msgnextloc("\\E9* And add you in^1, like^1, getting melted by me^1. Heh./%", "obj_town_north_catty_house_slash_Step_0_gml_954_0");
	d_make();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	npc_animate = false;
	global.interact = 0;

	with (catty_dad_npc) {
		image_speed = 0;
		image_index = 0;
	}

	with (jockington_npc) {
		image_speed = 0;
		image_index = 0;
	}
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (global.typer == 5) {
			if (obj_writer.halt >= 1) {
				with (npc_animate_target) {
					image_speed = 0;
					image_index = 0;
				}
			} else {
				with (npc_animate_target)
					image_speed = 0.2;
			}
		} else {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}
		}
	}
}
