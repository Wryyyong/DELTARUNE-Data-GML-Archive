if (con < 0)
	exit;

if (con == 0) {
	if (obj_mainchara.x >= 1020 && global.interact == 0 && !d_ex()) {
		con = 5;
		global.interact = 1;
	}
}

if (con == 5 && !d_ex()) {
	con = 90;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	be = actor_count + 1;
	be_actor = instance_create(berdly_npc.x, berdly_npc.y, obj_actor);
	scr_actor_setup(be, be_actor, "berdly");
	be_actor.sprite_index = berdly_npc.sprite_index;
	c_var_instance(berdly_npc, "visible", 0);
	var kr_x_pos = 1070;
	var kr_y_pos = 110;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 2);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "d");
	var su_x_pos = kr_x_pos - 26;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 2);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "d");
	var no_x_pos = kr_x_pos - 50;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 2);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "d");
	c_sel(be);
	c_facing("l");
	c_emote("!", 30);
	c_pannable(1);
	c_pan(890, cameray(), 30);
	c_wait(30);
	c_sel(be);
	c_walkdirect(1020, be_actor.y, 20);
	c_delayfacing(21, "u");
	c_sel(kr);
	c_delayfacing(21, "d");
	c_sel(su);
	c_delayfacing(21, "d");
	c_sel(no);
	c_delayfacing(21, "d");
	c_wait(20);
	c_msgside("top");

	if (scr_flag_get(714) == 2) {
		c_speaker("berdly");
		c_msgsetloc(0, "\\E7* Ah^1, if it isn't my three potential partners./", "obj_town_north_berdly_slash_Step_0_gml_89_0");
		c_msgnextloc("\\EL* All lined up^1, and so hard to choose.../", "obj_town_north_berdly_slash_Step_0_gml_90_0");
		c_facenext("noelle", "I");
		c_msgnextloc("\\EI* Huh?/", "obj_town_north_berdly_slash_Step_0_gml_92_0");
		c_facenext("berdly", "9");
		c_msgnextloc("\\E9* Listen^1. All three of you knew this day would come./", "obj_town_north_berdly_slash_Step_0_gml_94_0");
		c_msgnextloc("\\E8* It's not easy for me either./", "obj_town_north_berdly_slash_Step_0_gml_95_0");
		c_msgnextloc("\\E9* But this is the fairest way^1, to pick my fairest./", "obj_town_north_berdly_slash_Step_0_gml_96_0");
		c_msgnextloc("\\E7* Starting now..^1. the lover who impresses me most.../", "obj_town_north_berdly_slash_Step_0_gml_97_0");
		c_msgnextloc("\\EM* ..^1. shall be my special Festival date./", "obj_town_north_berdly_slash_Step_0_gml_98_0");
		c_msgnextloc("\\EJ* Let the games..^1. heheh^1, begin./%", "obj_town_north_berdly_slash_Step_0_gml_99_0");
		c_talk_wait();
		c_wait(15);
		global.writersnd[0] = snd_whistle;
		c_speaker("berdly");
		c_msgsetloc(0, "\\S0\\EL* /", "obj_town_north_berdly_slash_Step_0_gml_108_0");
		c_facenext("noelle", "3");
		c_msgnextloc("\\E3* Umm..^1. Berdly^1? You're a great friend^1, but.../", "obj_town_north_berdly_slash_Step_0_gml_110_0");
		c_msgnextloc("\\E2* I..^1. don't want to be your^1, um^1, date./%", "obj_town_north_berdly_slash_Step_0_gml_111_0");
		c_talk_wait();
	} else {
		c_speaker("berdly");
		c_msgsetloc(0, "\\E4* My dearest Noelle^1, there you are^1! Let's go!/", "obj_town_north_berdly_slash_Step_0_gml_116_0");
		c_msgnextloc("\\EJ* Love captain speaking^1, set thrusters to..^1. pity date!/", "obj_town_north_berdly_slash_Step_0_gml_117_0");
		c_msgnextloc("\\E5* Because^1, um^1, I pity anyone NOT on a date with you^1! Haha./", "obj_town_north_berdly_slash_Step_0_gml_118_0");
		c_facenext("noelle", "3");
		c_msgnextloc("\\E3* Umm..^1. Berdly^1? You're a great friend^1, but.../", "obj_town_north_berdly_slash_Step_0_gml_120_0");
		c_msgnextloc("\\E2* I don't want to..^1. be your pity date./%", "obj_town_north_berdly_slash_Step_0_gml_121_0");
		c_talk();
		c_wait_box(1);
		c_sel(no);
		c_sprite(spr_noelle_walk_down_lw_neutral);
		c_sel(su);
		c_facing("susieunhappy");
		c_facing("d");
		c_wait_box(4);
		c_sel(no);
		c_sprite(spr_noelle_walk_down_lw);
		c_wait_box(5);
		c_sel(no);
		c_sprite(spr_noelle_walk_down_lw_neutral);
		c_wait_talk();
	}

	c_sel(no);
	c_sprite(spr_noelle_walk_down_lw);
	c_wait(30);
	c_speaker("berdly");
	c_msgsetloc(0, "\\E3* Oh./%", "obj_town_north_berdly_slash_Step_0_gml_151_0");
	c_talk_wait();
	c_wait(30);
	c_sel(be);
	c_autowalk(1);
	c_facing("r");
	c_wait(5);
	c_walkdirect_wait(1048, be_actor.y, 15);
	c_facing("u");
	c_wait(5);
	c_sel(no);
	c_sprite(spr_noelle_walk_down_lw_neutral);
	c_speaker("berdly");
	c_msgsetloc(0, "\\E7* Well then^1, Susan^1, I suppose today is your lucky day.../", "obj_town_north_berdly_slash_Step_0_gml_169_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* I'm with Noelle^1, dumbass./", "obj_town_north_berdly_slash_Step_0_gml_171_0");
	c_facenext("berdly", "N");
	c_msgnextloc("\\EN* Oh./%", "obj_town_north_berdly_slash_Step_0_gml_173_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_walk_down_lw);
	c_wait_talk();
	c_wait(30);
	c_sel(be);
	c_autowalk(0);
	c_facing("r");
	c_wait(30);
	c_imagespeed(0.1);
	c_walkdirect_wait(1072, be_actor.y, 30);
	c_halt();
	c_facing("u");
	c_wait(5);
	c_speaker("berdly");
	c_msgsetloc(0, "\\EJ* Kris..^1. Kris Cross Applesauce.../", "obj_town_north_berdly_slash_Step_0_gml_196_0");
	c_facenext("susie", 12);
	c_msgnextloc("\\EC* We^1, uh^1, need them./", "obj_town_north_berdly_slash_Step_0_gml_198_0");
	c_facenext("berdly", 3);
	c_msgnextloc("\\E3* Oh./%", "obj_town_north_berdly_slash_Step_0_gml_200_0");
	c_talk_wait();
	c_wait(30);
	c_sel(be);
	c_imagespeed(0.2);
	c_walkdirect_wait(1072, be_actor.y + 5, 10);
	c_halt();
	c_speaker("berdly");
	c_msgsetloc(0, "\\EE* And every SUV.../%", "obj_town_north_berdly_slash_Step_0_gml_211_0");
	c_talk_wait();
	c_sel(be);
	c_autowalk(1);
	c_walkdirect_wait(996, be_actor.y + 10, 30);
	c_sel(no);
	c_sprite(spr_noelle_walk_down_lw_neutral);
	c_sel(be);
	c_walkdirect_wait(996, 108, 20);
	c_facing("d");
	c_sel(no);
	c_autowalk(1);
	c_sprite(spr_noelle_walk_left_lw_neutral);
	c_sel(su);
	c_facing("l");
	c_sel(kr);
	c_facing("l");
	c_speaker("berdly");
	c_msgsetloc(0, "\\E7* Needs its 4th wheel./", "obj_town_north_berdly_slash_Step_0_gml_235_0");
	c_facenext("noelle", 6);
	c_msgnextloc("\\E6* (Berdly^1, me and Susie are MAYBE on our first date right now^1, so...)/", "obj_town_north_berdly_slash_Step_0_gml_237_0");
	c_facenext("berdly", "N");
	c_msgnextloc("\\EN* Oh./", "obj_town_north_berdly_slash_Step_0_gml_239_0");
	c_msgnextloc("\\E9* .../", "obj_town_north_berdly_slash_Step_0_gml_240_0");
	c_msgnextloc("\\E7* (Noelle..^1. I give you my project partner's blessing.)/", "obj_town_north_berdly_slash_Step_0_gml_241_0");
	c_msgnextloc("\\E5* (Any time you need a wingman..^1. I'll be right here.)/", "obj_town_north_berdly_slash_Step_0_gml_242_0");
	c_facenext("noelle", 4);
	c_msgnextloc("\\E4* (Umm^1, thanks^1, Berdly...)/%", "obj_town_north_berdly_slash_Step_0_gml_244_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_walk_left_blush);
	c_wait_box(6);
	c_sel(be);
	c_facing("r");
	c_sel(no);
	c_sprite(spr_noelle_walk_left_lw_neutral);
	c_wait_box(7);
	c_sel(be);
	c_facing("d");
	c_wait_box(9);
	c_sel(no);
	c_facing("l");
	c_wait_talk();
	c_customfunc(function() {
		berdly_npc.x = be_actor.x;
		berdly_npc.y = be_actor.y;

		with (berdly_npc)
			scr_depth();

		scr_flag_set(1337, 1);
	});
	c_waitcustom();
}

if (con == 10 && !d_ex()) {
	con = 11;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Yes", "obj_town_north_berdly_slash_Step_0_gml_290_0");
	global.choicemsg[1] = stringsetloc("#No", "obj_town_north_berdly_slash_Step_0_gml_291_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("berdly");
	msgsetloc(0, "\\E0* Kris^1, you hang around the two of them like a dog^1,/", "obj_town_north_berdly_slash_Step_0_gml_296_0");
	msgnextloc("\\E2* Sipping from the drink dangling from their hand as they embrace.../", "obj_town_north_berdly_slash_Step_0_gml_297_0");
	msgnextloc("\\E5* While you're getting brain freeze^1, I've been calculating.../", "obj_town_north_berdly_slash_Step_0_gml_298_0");
	msgnextloc("\\EJ* A poem for Noelle to use on Susie^1. Lend a floppy ear?/", "obj_town_north_berdly_slash_Step_0_gml_299_0");
	msgnext("\\C2 ");
	var d = d_make();
	d.side = 0;
}

if (con == 11 && global.choice != -1) {
	con = 12;
	k_d(1);
	scr_flag_set(1338, global.choice + 1);

	if (global.choice == 0) {
		global.interact = 1;
		global.msc = -99;
		global.choice = -1;
		global.choicemsg[0] = stringsetloc("#ME LIKE!!!!", "obj_town_north_berdly_slash_Step_0_gml_320_0");
		global.choicemsg[1] = stringsetloc("#That sucked#so bad man.", "obj_town_north_berdly_slash_Step_0_gml_321_0");
		global.choicemsg[2] = stringset("");
		global.choicemsg[3] = stringset("");
		scr_speaker("berdly");
		msgsetloc(0, "\\EE* But lo^1, a madame such purple in tone^1,/", "obj_town_north_berdly_slash_Step_0_gml_326_0");
		msgnextloc("\\EF* Makes me drool like a dog for bone./", "obj_town_north_berdly_slash_Step_0_gml_327_0");
		msgnextloc("\\E7* Would you take this deer to be dear to your heart?/", "obj_town_north_berdly_slash_Step_0_gml_328_0");
		msgnextloc("\\E5* And forget your love for the bluebird of smart?/", "obj_town_north_berdly_slash_Step_0_gml_329_0");
		msgnextloc("\\EJ* ..^1. what say you^1, Kris^1? Do you like?/", "obj_town_north_berdly_slash_Step_0_gml_330_0");
		msgnext("\\C2 ");
	} else {
		con = 100;
		scr_speaker("berdly");
		msgsetloc(0, "\\ED* Fine^1! Enjoy a landscape barren of art.../%", "obj_town_north_berdly_slash_Step_0_gml_336_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 12 && global.choice != -1) {
	con = 100;
	k_d(1);
	scr_flag_set(1339, global.choice + 1);

	if (global.choice == 0) {
		scr_speaker("berdly");
		msgsetloc(0, "\\E7* Aha^1, such fine taste^1! Or bad taste^1, if that was sarcasm!/", "obj_town_north_berdly_slash_Step_0_gml_355_0");
		msgnextloc("\\E5* But really good taste..^1. if it wasn't^1. ..^1. unless it was?/%", "obj_town_north_berdly_slash_Step_0_gml_356_0");
	} else {
		scr_speaker("berdly");
		msgsetloc(0, "\\EC* As usual^1, true art is never appreciated by the slobbering masses./", "obj_town_north_berdly_slash_Step_0_gml_359_0");
		msgnextloc("\\ED* That's it^1! No love poem for you this February^1! I mean it!/%", "obj_town_north_berdly_slash_Step_0_gml_360_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 20) {
	con = 100;
	scr_speaker("berdly");
	msgsetloc(0, "\\E5* (Kris^1, as Noelle's wingman^1, I must guard here..^1. understand?)/%", "obj_town_north_berdly_slash_Step_0_gml_373_0");
	var d = d_make();
	d.side = 0;
}

if (con == 25) {
	con = 100;
	scr_flag_set(1343, 1);
	scr_speaker("noelle");
	msgsetloc(0, "\\E3* Berdly..^1. how is your arm doing?/", "obj_town_north_berdly_slash_Step_0_gml_388_0");
	scr_anyface_next("berdly", "5");
	msgnextloc("\\E5* It's very strange^1. Besides a lowered temperature.../", "obj_town_north_berdly_slash_Step_0_gml_390_0");
	msgnextloc("\\E8* They can't seem to find any abnormalities./", "obj_town_north_berdly_slash_Step_0_gml_391_0");
	msgnextloc("\\E9* .../", "obj_town_north_berdly_slash_Step_0_gml_392_0");
	msgnextloc("\\EA* ..^1. I have my own theory about it^1, but.../", "obj_town_north_berdly_slash_Step_0_gml_393_0");
	msgnextloc("\\EI* Ah^1, it's too irrational^1! Enjoy your date^1, honeys!/%", "obj_town_north_berdly_slash_Step_0_gml_394_0");
	var d = d_make();
	d.side = 0;
}

if (con == 30) {
	con = 100;
	scr_speaker("berdly");
	msgsetloc(0, "\\E3* Kris^1, I suppose it's appropriate I only have one arm./", "obj_town_north_berdly_slash_Step_0_gml_405_0");
	msgnextloc("\\EJ* Might make you an actual challenge in our gaming duels./", "obj_town_north_berdly_slash_Step_0_gml_406_0");
	msgnextloc("\\E0* .../", "obj_town_north_berdly_slash_Step_0_gml_407_0");
	msgnextloc("\\E5* Which^1, should actually happen^1, at some point./%", "obj_town_north_berdly_slash_Step_0_gml_408_0");
	var d = d_make();
	d.side = 0;
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_sel(be);
	c_facing("d");
	c_var_instance(berdly_npc, "visible", 1);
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
