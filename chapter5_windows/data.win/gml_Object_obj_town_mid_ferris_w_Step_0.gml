if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 15;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();

	if (obj_mainchara.y >= 100) {
		c_sel(kr);
		c_walkdirect(206, kr_actor.y, 30);
		c_sel(su);

		if (su_actor.y < (kr_actor.y - 6)) {
			c_sel(su);
			c_walkdirect_wait(su_actor.x, kr_actor.y - 6, 6);
		}

		c_walkdirect_wait(178, kr_actor.y - 6, 30);
	}

	c_pannable(1);
	c_pan(0, -100, 30);
	var kr_x_pos = 206;
	var kr_y_pos = 70;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 28;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	c_wait(su_walktime + 1 + 30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Go on", "obj_town_mid_ferris_w_slash_Step_0_gml_40_0"), stringsetloc("#Do not", "obj_town_mid_ferris_w_slash_Step_0_gml_41_0"), stringset(""), stringset("")];

	if (scr_flag_get(1735) == 0) {
		c_speaker("susie");
		c_msgsetloc(0, "\\Eu* Oh yeah^1, me and Noelle..^1. rode this./", "obj_town_mid_ferris_w_slash_Step_0_gml_49_0");
		c_msgnextloc("\\Ew* She..^1. didn't even look out the window^1, though./", "obj_town_mid_ferris_w_slash_Step_0_gml_50_0");
		c_msgnextloc("\\Eu* The whole time^1, she was just.../", "obj_town_mid_ferris_w_slash_Step_0_gml_51_0");
		c_msgnextloc("\\Ew* Resting..^1. her head on my shoulder./", "obj_town_mid_ferris_w_slash_Step_0_gml_52_0");
		c_msgnextloc("\\Eu* ..^1. dude^1, my heart was beating like crazy./", "obj_town_mid_ferris_w_slash_Step_0_gml_53_0");
		c_msgnextloc("\\Ew* I don't get how she was so calm.../%", "obj_town_mid_ferris_w_slash_Step_0_gml_54_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_head_down_left_more);
		c_wait_box(3);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_walk_up_lw);
		c_wait_box(4);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_head_down_right_more);
		c_wait_box(5);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_walk_up_lw);
		c_wait_talk();
		c_wait(30);
		c_sel(su);
		c_autowalk(0);
		c_facing("r");
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* ..^1. anyway^1, you wanna ride the wheel?/", "obj_town_mid_ferris_w_slash_Step_0_gml_86_0");
		c_msgnext("\\C2");
		c_customfunc(function() {
			d_make();
		});
	} else {
		c_speaker("susie");
		c_msgsetloc(0, "\\E9* Wanna ride the wheel?/", "obj_town_mid_ferris_w_slash_Step_0_gml_95_0");
		c_msgnext("\\C2");
		c_customfunc(function() {
			d_make();
		});
	}

	c_waitcustom();
}

if (con == 15 && global.choice != -1 && customcon == 1) {
	con = -1;
	customcon = 0;
	k_d(3);
	c_waitcustom_end();

	if (global.choice == 0)
		con = 20;

	if (global.choice == 1) {
		con = 90;
		scr_flag_set(1735, 1);
		c_sel(su);
		c_autowalk(0);
		c_sprite(spr_susie_walk_up_lw);
		c_speaker("susie");
		c_msgsetloc(0, "\\EL* Sure^1. We got time to later./%", "obj_town_mid_ferris_w_slash_Step_0_gml_132_0");
		c_talk_wait();
	}

	c_waitcustom();
}

if (con == 20 && !d_ex() && customcon == 1) {
	con = 21;
	customcon = 0;
	c_waitcustom_end();
	c_sel(su);
	c_facing("u");
	c_sel(kr);
	c_facing("u");
	c_speaker("susie");
	c_msgsetloc(0, "\\E9* Alright^1, I call shotgun!/%", "obj_town_mid_ferris_w_slash_Step_0_gml_155_0");
	c_talk_wait();
	c_var_lerp_instance(blackall, "image_alpha", 0, 1, 30);
	c_wait(31);
	c_sel(kr);
	c_visible(0);
	c_sel(su);
	c_visible(0);
	c_wait(15);
	c_wait(15);
	c_wait(30);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* .../", "obj_town_mid_ferris_w_slash_Step_0_gml_184_0");
	c_msgnextloc("* Hey^1, Kris..^1. everything good?/", "obj_town_mid_ferris_w_slash_Step_0_gml_185_0");
	c_msgnextloc("* You just seem kind of.../", "obj_town_mid_ferris_w_slash_Step_0_gml_186_0");
	c_msgnextloc("* .../", "obj_town_mid_ferris_w_slash_Step_0_gml_187_0");
	c_msgnextloc("* ..^1. woah^1, wait^1! Wait a sec!/", "obj_town_mid_ferris_w_slash_Step_0_gml_188_0");
	c_msgnextloc("* Kris^1, did you feel that?/%", "obj_town_mid_ferris_w_slash_Step_0_gml_189_0");
	c_talk_wait();
	c_snd_play(snd_wing);
	c_waitcustom();
}

if (con == 21 && !d_ex() && customcon == 1) {
	con = 22;
	scr_delay_var("con", 23, 1);
	scr_speaker("susie");
	global.fc = 0;
	global.fe = 0;
	msgsetloc(0, "* EARTHQUAKE!!!/%", "obj_town_mid_ferris_w_slash_Step_0_gml_212_0");
	d_make();
}

if (con == 23) {
	if (i_ex(obj_writer)) {
		with (obj_writer) {
			skippable = 0;
			shake = 1;
			rate = 2;
			preventcskip = true;
		}
	} else {
		con = 24;
	}
}

if (con == 24 && customcon == 1 && !d_ex()) {
	con = 25;
	customcon = 0;
	c_waitcustom_end();
	c_wait(60);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* Damn^1, that was close..^1. we almost.../%", "obj_town_mid_ferris_w_slash_Step_0_gml_251_0");
	c_talk_wait();
	c_snd_play(snd_wing);
	c_waitcustom();
}

if (con == 25 && !d_ex() && customcon == 1) {
	con = 26;
	scr_delay_var("con", 27, 1);
	scr_speaker("susie");
	global.fc = 0;
	global.fe = 0;
	msgsetloc(0, "* OH HELL IT'S THE AFTERSHOCK!!!/%", "obj_town_mid_ferris_w_slash_Step_0_gml_273_0");
	d_make();

	with (obj_writer) {
		skippable = 0;
		shake = 1;
		preventcskip = true;
	}
}

if (con == 27) {
	if (i_ex(obj_writer)) {
		with (obj_writer) {
			skippable = 0;
			shake = 1;
			rate = 2;
			preventcskip = true;
		}
	} else {
		con = 28;
	}
}

if (con == 28 && customcon == 1 && !d_ex()) {
	con = 90;
	customcon = 0;
	c_waitcustom_end();
	c_wait(30);
	c_snd_play(snd_suslaugh);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* ..^1. see^1, knew that'd make you laugh./%", "obj_town_mid_ferris_w_slash_Step_0_gml_320_0");
	c_talk_wait();
	c_wait(60);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* Hey^1, sit over on my side^1. The view's better./%", "obj_town_mid_ferris_w_slash_Step_0_gml_328_0");
	c_talk_wait();
	c_wait(60);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* ..^1. the view of you being in a headlock^1, idiot!/", "obj_town_mid_ferris_w_slash_Step_0_gml_336_0");
	c_msgnextloc("* ..^1. hey^1, stop pretending to snore./", "obj_town_mid_ferris_w_slash_Step_0_gml_337_0");
	c_msgnextloc("* What am I to you guys^1, a big pillow?/", "obj_town_mid_ferris_w_slash_Step_0_gml_338_0");
	c_msgnextloc("* ..^1. don't nod!/", "obj_town_mid_ferris_w_slash_Step_0_gml_339_0");
	c_msgnextloc("* Haha!/%", "obj_town_mid_ferris_w_slash_Step_0_gml_340_0");
	c_talk_wait();
	c_wait(60);
	c_speaker("susie");
	c_fefc(0, 0);
	c_msgsetloc(0, "* ..^1. phew./", "obj_town_mid_ferris_w_slash_Step_0_gml_348_0");
	c_msgnextloc("* Guess that's about it^1, huh./%", "obj_town_mid_ferris_w_slash_Step_0_gml_349_0");
	c_talk_wait();
	c_wait(31);
	c_sel(kr);
	c_visible(1);
	c_sel(su);
	c_visible(1);
	c_sel(kr);
	c_setxy(206, 50);
	c_facing("d");
	c_sel(su);
	c_setxy(178, 44);
	c_facing("d");
	c_wait(15);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 30);
	c_sel(kr);
	c_walkdirect(206, 71, 30);
	c_sel(su);
	c_autowalk(1);
	c_walkdirect_wait(178, 65, 30);
	c_sel(kr);
	c_facing("l");
	c_sel(su);
	c_facing("r");
	c_wait(15);
	c_sprite(spr_susie_walk_back_arm_lw);
	c_speaker("susie");
	c_msgsetloc(0, "\\E8* That was pretty fun^1, right?/%", "obj_town_mid_ferris_w_slash_Step_0_gml_395_0");
	c_talk_wait();
	c_facing("r");
	c_customfunc(function() {
		scr_flag_set(1735, 2);
	});
	c_waitcustom();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E9* That was fun./", "obj_town_mid_ferris_w_slash_Step_0_gml_416_0");
	msgnextloc("\\E8* Maybe next year we can actually break it?/%", "obj_town_mid_ferris_w_slash_Step_0_gml_417_0");
	d_make();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 30);
	c_wait(35);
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
