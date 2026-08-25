if (con == 0) {
	var triggered = false;

	with (_trigger) {
		if (place_meeting(x, y, obj_mainchara))
			triggered = true;
	}

	if (triggered) {
		if (scr_flag_get(1751) == 0)
			con = 1;
		else
			con = 10;
	}
}

if (con == 1 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 444;
	var kr_y_pos = 10;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_pannable(1);
	c_pan(275, cameray(), 20);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 26;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos - 50;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(30);
	c_speaker("noelle");
	c_msgsetloc(0, "\\E0* Oh^1, Kris^1, look^1! Your mom's gardening in your yard.../", "obj_town_north_leave_slash_Step_0_gml_65_0");
	c_msgnextloc("\\E4* ..^1. should we go say hi?/%", "obj_town_north_leave_slash_Step_0_gml_66_0");
	c_talk();
	c_wait_box(1);
	c_sel(no);
	c_facing("r");
	c_sel(su);
	c_sprite(spr_susie_head_down_left_more);
	c_wait_talk();
	c_wait(30);
	c_sel(no);
	c_sprite(spr_noelle_walk_right_lw_neutral);
	c_sel(su);
	c_facing("u");
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* ..^1. nah^1. Doesn't she look kind of..^1. busy?/", "obj_town_north_leave_slash_Step_0_gml_87_0");
	c_facenext("noelle", "2");
	c_msgnextloc("\\E2* Umm^1, I guess so...^1? Well^1, we don't have to?/%", "obj_town_north_leave_slash_Step_0_gml_89_0");
	c_talk();
	c_wait_box(2);
	c_sel(no);
	c_sprite(spr_noelle_right_sad_smile);
	c_wait_talk();
	c_customfunc(function() {
		scr_flag_set(1751, 1);
	});
	c_sel(kr);
	c_walkdirect_wait(kr_x_pos, 15, 12);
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

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	obj_mainchara.y = 15;
	scr_speaker("susie");
	msgsetloc(0, "\\EN* Kris^1, your mom's..^1. busy^1, right?/", "obj_town_north_leave_slash_Step_0_gml_128_0");
	msgnextloc("\\ED* Let's just..^1. leave her alone^1. For today./%", "obj_town_north_leave_slash_Step_0_gml_129_0");
	d_make();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = 0;
	global.interact = 0;
	global.facing = 0;
}
