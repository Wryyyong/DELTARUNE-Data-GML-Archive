if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var clopen_convo = scr_flag_get(798) >= 3;
	var sentence_end = clopen_convo ? "/" : "/%";
	scr_speaker("no_name");
	msgsetsubloc(0, "* (\"OPEN\".)~1", sentence_end, "obj_town_mid_conbini_slash_Step_0_gml_15_0");

	if (clopen_convo) {
		scr_flag_set(1761, 1);
		scr_anyface_next("noelle", "2");
		msgnextloc("\\E2* Umm^1, why are you two..^1. checking that sign so much?/", "obj_town_mid_conbini_slash_Step_0_gml_22_0");
		scr_anyface_next("susie", "Y");
		msgnextloc("\\EY* 'Cause^1, ugh^1, it's goddamn WRONG./", "obj_town_mid_conbini_slash_Step_0_gml_24_0");
		msgnextloc("\\EC* It's unlocked^1, but that..^1. GUY'S blocking it./", "obj_town_mid_conbini_slash_Step_0_gml_25_0");
		msgnextloc("\\EB* So^1, like^1, if it's not closed OR open.../", "obj_town_mid_conbini_slash_Step_0_gml_26_0");
		msgnextloc("\\E1* It's supposed to say \"CLOPEN.\"/", "obj_town_mid_conbini_slash_Step_0_gml_27_0");
		scr_anyface_next("noelle", "4");
		msgnextloc("\\E4* Pfffhahahahaha^1! CLOPEN???/", "obj_town_mid_conbini_slash_Step_0_gml_29_0");
		msgnextloc("\\ES* You're really funny^1, Susie.../", "obj_town_mid_conbini_slash_Step_0_gml_30_0");
		scr_anyface_next("susie", "v");
		msgnextloc("\\Ev* Uhhh^1, yeah^1? Haha./", "obj_town_mid_conbini_slash_Step_0_gml_32_0");
		msgnextloc("\\Eo* Haha^1. My idea and joke that I made./%", "obj_town_mid_conbini_slash_Step_0_gml_33_0");
	}

	var d = d_make();
	d.side = 1;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var small_text = stringsetloc("(Kris, find another stupid\nsign to make her laugh!)", "obj_town_mid_conbini_slash_Step_0_gml_45_0");
	var sf = {
		x: "mid",
		y: 230
	};

	if (global.lang == "ja") {
		sf = {
			x: "mid",
			y: 238
		};
	}

	scr_smallface(0, "susie", 22, sf.x, sf.y, small_text);
	scr_speaker("noelle");
	msgsetloc(0, "\\ER* Clopen^1! Fahahaha...\\f0/%", "obj_town_mid_conbini_slash_Step_0_gml_49_0");
	var d = d_make();
	d.side = 1;
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var nope_sprite = (global.lang == "ja") ? 3575 : 753;
	var nope_marker = scr_marker(-100, -100, nope_sprite);
	nope_marker.visible = 0;
	nope_marker.depth = _sign.depth - 10;
	nope_marker.image_speed = _sign.image_speed;
	var blackall = scr_dark_marker(-10, -10, spr_pixel_white);
	blackall.image_xscale = 999;
	blackall.image_yscale = 999;
	blackall.depth = 100;
	blackall.image_blend = c_black;
	blackall.image_alpha = 0;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 1020;
	var kr_y_pos = 80;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_pannable(1);
	c_pan(860, cameray(), 20);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 26;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	c_wait(su_walktime + 1);
	c_wait(15);
	c_sel(su);
	c_facing("r");
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Psst..^1. no one's looking^1. Let's mess with the sign./%", "obj_town_mid_conbini_slash_Step_0_gml_103_0");
	c_talk_wait();
	c_sel(su);
	c_facing("u");
	c_wait(2);
	c_sprite(spr_susie_reach_up_lw);
	c_wait(2);
	c_var_lerp_to_instance(blackall, "image_alpha", 1, 30);
	c_wait(60);
	c_snd_play(snd_noise);
	c_sel(su);
	c_facing("u");
	c_var_instance(nope_marker, "visible", 1);
	c_var_instance(nope_marker, "x", 1004);
	c_var_instance(nope_marker, "y", 59);
	c_var_lerp_to_instance(blackall, "image_alpha", 0, 30);
	c_wait(60);
	c_speaker("susie");
	c_msgsetloc(0, "\\EL* Heh^1. \"NOPE\"./", "obj_town_mid_conbini_slash_Step_0_gml_133_0");
	c_msgnextloc("\\EY* Now people will think it's closed./", "obj_town_mid_conbini_slash_Step_0_gml_134_0");
	c_facenext("sans", "2");
	c_msgnextloc("\\E2* hey^1, thanks^1, miss^1. i was meaning to do that./", "obj_town_mid_conbini_slash_Step_0_gml_136_0");
	c_facenext("susie", "5");
	c_msgnextloc("\\E5* ..^1. damnit./%", "obj_town_mid_conbini_slash_Step_0_gml_138_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_facing("r");
	c_wait_box(3);
	c_sel(su);
	c_sprite(spr_susie_sheeh_lw);
	c_wait_box(5);
	c_sel(su);
	c_sprite(spr_susie_walk_right_lw_unhappy);
	c_wait_talk();
	c_sel(su);
	c_facing("u");
	c_wait(2);
	c_sprite(spr_susie_reach_up_lw);
	c_wait(2);
	c_var_lerp_to_instance(blackall, "image_alpha", 1, 30);
	c_wait(60);
	c_snd_play(snd_noise);
	c_sel(su);
	c_facing("u");
	c_var_instance(nope_marker, "visible", 0);
	c_var_lerp_to_instance(blackall, "image_alpha", 0, 30);
	c_wait(45);
	c_sel(kr);
	c_walkdirect_wait(kr_x_pos, kr_y_pos + 10, 12);
	c_sel(su);
	c_facing("d");
	c_wait(1);
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(16);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1761, 2);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("sans");
	msgsetloc(0, "\\E2* hey^1, you wanna mess with the sign again.../", "obj_town_mid_conbini_slash_Step_0_gml_209_0");
	msgnextloc("\\E3* got some extra letters over here./", "obj_town_mid_conbini_slash_Step_0_gml_210_0");
	scr_anyface_next("susie", "7");
	msgnextloc("\\E7* Really^1? Even Q?/", "obj_town_mid_conbini_slash_Step_0_gml_212_0");
	msgnextloc("\\EM* I mean - no^1. We're not doing that./%", "obj_town_mid_conbini_slash_Step_0_gml_213_0");
	var d = d_make();
	d.side = 1;
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;

	with (obj_mainchara)
		cutscene = 0;
}
