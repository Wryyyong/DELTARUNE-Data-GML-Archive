if (con < 0)
	exit;

if (con == 10 && !d_ex()) {
	con = 15;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(890, cameray(), 16);
	var kr_x_pos = 1180;
	var kr_y_pos = 230;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 56;
	var su_y_pos = kr_y_pos - 16;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var ra_x_pos = kr_x_pos - 100;
	var ra_y_pos = kr_y_pos - 9;
	var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
	c_sel(ra);
	c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
	c_delayfacing(ra_walktime + 1, "u");
	c_wait(30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Talk#about scar", "obj_room_dungeon_2f_slash_Step_0_gml_47_0"), stringsetloc("#Nothing", "obj_room_dungeon_2f_slash_Step_0_gml_48_0"), stringset(""), stringset("")];
	c_speaker("king");
	c_msgsetloc(0, "\\M1\\E5* ..^1. what do YOU want?/", "obj_room_dungeon_2f_slash_Step_0_gml_54_0");
	c_msgnext("\\C2");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 15 && global.choice != -1 && customcon == 1) {
	con = 90;
	customcon = 0;
	k_d(3);
	c_waitcustom_end();

	if (global.choice == 0) {
		if (scr_flag_get(1465) == 0) {
			scr_flag_set(1465, 1);
			c_speaker("king");
			c_msgsetloc(0, "\\M1\\E6* What^1? You dare insult my greatest mark of pride!?/", "obj_room_dungeon_2f_slash_Step_0_gml_81_0");
			c_facenext("ralsei", "2");
			c_msgnextloc("\\E2* Umm^1, no^1! We actually really like it!/", "obj_room_dungeon_2f_slash_Step_0_gml_83_0");
			c_facenext("king", "4");
			c_msgnextloc("\\M4\\E4* HA^1! Rich^1, coming from you^1, patsy!/", "obj_room_dungeon_2f_slash_Step_0_gml_85_0");
			c_msgnextloc("\\M1\\E3* ..^1. fine^1. I shall indulge you./", "obj_room_dungeon_2f_slash_Step_0_gml_86_0");
			c_msgnextloc("\\M0\\E1* I remember it like it was yesterday./", "obj_room_dungeon_2f_slash_Step_0_gml_87_0");
			c_msgnextloc("\\M2\\E2* A blissful time^1. An era of harmony^1, with the Lightners./", "obj_room_dungeon_2f_slash_Step_0_gml_88_0");
			c_msgnextloc("\\E8* A golden age^1, where we were held^1, cherished.../", "obj_room_dungeon_2f_slash_Step_0_gml_89_0");
			c_msgnextloc("\\M0\\E1* But one day^1, the hand of a Lightner slipped.../", "obj_room_dungeon_2f_slash_Step_0_gml_90_0");
			c_msgnextloc("\\M2\\E3* ..^1. and disaster struck./", "obj_room_dungeon_2f_slash_Step_0_gml_91_0");
			c_msgnextloc("\\E3* I was torn./", "obj_room_dungeon_2f_slash_Step_0_gml_92_0");
			c_msgnextloc("\\M0\\E1* Torn with a scar that could be seen even from the back./", "obj_room_dungeon_2f_slash_Step_0_gml_93_0");
			c_msgnextloc("\\E2* A single scarred king..^1. that rendered the whole kingdom.../", "obj_room_dungeon_2f_slash_Step_0_gml_94_0");
			c_msgnextloc("\\M1\\E3* Obsolete./", "obj_room_dungeon_2f_slash_Step_0_gml_95_0");
			c_msgnextloc("\\E3* We were banished^1, relegated to eternal darkness./", "obj_room_dungeon_2f_slash_Step_0_gml_96_0");
			c_msgnextloc("\\M0\\E1* .../", "obj_room_dungeon_2f_slash_Step_0_gml_97_0");
			c_msgnextloc("\\M1\\E0* Now^1, this mark is my pride^1! A mark of glory.../", "obj_room_dungeon_2f_slash_Step_0_gml_98_0");
			c_msgnextloc("\\M4\\E4* Of the revenge I will one day take on you lot^1! GAHAHA!!/%", "obj_room_dungeon_2f_slash_Step_0_gml_99_0");
			c_talk_wait();
		} else {
			c_speaker("king");
			c_msgsetloc(0, "\\E0* This scar is my pride^1. A mark of my coming revenge./", "obj_room_dungeon_2f_slash_Step_0_gml_104_0");
			c_msgnextloc("\\M4\\E4* Were you truly strong^1, you would have given me another^1! Ha!/%", "obj_room_dungeon_2f_slash_Step_0_gml_105_0");
			c_talk_wait();
		}
	}

	if (global.choice == 1) {
		c_speaker("king");
		c_msgsetloc(0, "\\M0\\E0* Well said./%", "obj_room_dungeon_2f_slash_Step_0_gml_113_0");
		c_talk_wait();
	}

	c_waitcustom();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	global.flag[20] = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(16);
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
