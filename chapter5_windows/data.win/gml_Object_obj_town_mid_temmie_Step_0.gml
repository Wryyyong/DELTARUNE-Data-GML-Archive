if (con < 0)
	exit;

if (con == 0 && !d_ex() && global.interact == 0) {
	con = 10;
	global.interact = 1;
	_temmie.image_speed = 0;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Tem draw#caricature", "obj_town_mid_temmie_slash_Step_0_gml_17_0"), stringsetloc("#No", "obj_town_mid_temmie_slash_Step_0_gml_18_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* tem..^1. draw caricture booth!/", "obj_town_mid_temmie_slash_Step_0_gml_25_0");
	msgnext("\\C2");
	var d = d_make();
	d.stay = 5;
	d.side = 1;
}

if (con == 10 && global.choice != -1) {
	con = -1;
	k_d(3);

	if (global.choice == 0)
		con = 15;
	else
		con = 20;
}

if (con == 15 && !d_ex()) {
	con = 100;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_msgside("bottom");
	c_speaker("no_name");
	c_msgsetloc(0, "* oke I draw/%", "obj_town_mid_temmie_slash_Step_0_gml_57_0");
	c_talk_wait();
	c_var_instance(_temmie, "image_speed", 0.2);
	c_var_instance(_paper, "visible", true);
	c_var_instance(id, "_paper_shake", true);
	c_snd_play(snd_window_draw_squeak);
	c_wait(45);
	c_var_instance(_temmie, "image_speed", 0);
	c_var_instance(id, "_paper_shake", false);
	c_var_instance(_paper, "x", _paper.xstart);
	c_var_instance(_paper, "y", _paper.ystart);
	c_wait(15);
	c_var_instance(_temmie, "sprite_index", spr_town_temmie_show);
	c_var_instance(_temmie, "depth", 98570);
	c_var_instance(_temmie, "image_index", 0);
	c_var_instance(_paper, "visible", false);
	c_msgside("bottom");
	c_speaker("no_name");
	c_msgsetloc(0, "* oke I drawed/%", "obj_town_mid_temmie_slash_Step_0_gml_83_0");
	c_talk_wait();
	c_wait(15);
	c_snd_play(snd_noise);
	c_var_instance(_temmie, "image_index", 1);
	c_wait(30);
	c_speaker("no_name");
	c_msgsetloc(0, "* it's my original caricture/%", "obj_town_mid_temmie_slash_Step_0_gml_96_0");
	c_talk_wait();
	c_wait(15);
	c_snd_play(snd_noise);
	c_var_instance(_paper, "image_index", 0);
	c_var_instance(_temmie, "sprite_index", spr_town_temmie);
	c_var_instance(_temmie, "image_index", 0);
	c_var_instance(_temmie, "depth", 98550);
	c_customfunc(function() {
		scr_flag_set(1766, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 20 && !d_ex()) {
	con = 100;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_snd_play(snd_wing);
	c_var_instance(_temmie, "sprite_index", spr_town_temmie_feets);
	c_var_instance(_temmie, "image_speed", 0.8);
	c_msgside("top");
	c_speaker("no_name");
	c_msgsetloc(0, "* dsfdf/%", "obj_town_mid_temmie_slash_Step_0_gml_135_0");
	c_talk_wait();
	c_var_instance(_temmie, "sprite_index", spr_town_temmie);
	c_snd_play(snd_wing);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;

	with (obj_mainchara)
		cutscene = 0;

	_temmie.image_speed = 0.2;
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 60;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#I like#your art too", "obj_town_mid_temmie_slash_Step_0_gml_171_0"), stringsetloc("#Yeah she's#a genius", "obj_town_mid_temmie_slash_Step_0_gml_172_0"), stringset(""), stringset("")];
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 1392;
	var kr_y_pos = 116;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos + 20;
	var su_y_pos = kr_actor.y - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	c_wait(su_walktime + 1);
	c_msgside("bottom");
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Dude^1, Temmie left all her art crap./", "obj_town_mid_temmie_slash_Step_0_gml_201_0");
	c_msgnextloc("\\E9* Heh^1, let's draw in her sketchbook.../%", "obj_town_mid_temmie_slash_Step_0_gml_202_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_paper_grab);
	c_imageindex(1);
	c_delaycmd(6, "imageindex", 2);
	c_wait_talk();
	c_wait(30);
	c_sel(su);
	c_imageindex(1);
	c_delaycmd(6, "imageindex", 0);
	c_msgside("bottom");
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* .../", "obj_town_mid_temmie_slash_Step_0_gml_222_0");
	c_msgnextloc("\\ED* Hey^1, what^1? Her art's like..^1. crazy good./", "obj_town_mid_temmie_slash_Step_0_gml_223_0");
	c_msgnextloc("\\ES* Man^1, even she's like..^1. good at stuff^1, huh./", "obj_town_mid_temmie_slash_Step_0_gml_224_0");
	c_msgnext("\\C2");
	c_customfunc(function() {
		var d = d_make();
		d.stay = 5;
		d.side = 1;
	});
	c_waitcustom();
}

if (con == 60 && global.choice != -1 && customcon == 1) {
	con = -1;
	scr_flag_set(1820, global.choice + 1);
	k_d(3);

	if (global.choice == 0) {
		con = 200;
		customcon = 0;
		c_waitcustom_end();
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_addxy(0, 1);
		c_speaker("susie");
		c_msgsetloc(0, "\\Ew* ..^1. yeah?/", "obj_town_mid_temmie_slash_Step_0_gml_254_0");
		c_msgnextloc("\\E9* I mean^1, it'd be stupid if you didn't./", "obj_town_mid_temmie_slash_Step_0_gml_255_0");
		c_msgnextloc("\\Ev* Heh./%", "obj_town_mid_temmie_slash_Step_0_gml_256_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(spr_susie_walk_back_arm_lw);
		c_flip("x");
		c_wait_box(2);
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_flip("x");
		c_addxy(2, 0);
		c_wait_talk();
		c_pannable(1);
		c_panobj(kr_actor, 20);
		c_wait(20);
		c_sel(kr);
		c_facing("d");
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
	} else {
		con = 65;
	}
}

if (con == 65 && !d_ex() && customcon == 1) {
	con = 68;
	customcon = 0;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Not if#you don't", "obj_town_mid_temmie_slash_Step_0_gml_299_0"), stringsetloc("#Beats me", "obj_town_mid_temmie_slash_Step_0_gml_300_0"), stringset(""), stringset("")];
	c_waitcustom_end();
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_head_down_right_more);
	c_speaker("susie");
	c_msgsetloc(0, "\\ED* ..^1. guess she'll be going to college^1, too./", "obj_town_mid_temmie_slash_Step_0_gml_313_0");
	c_msgnextloc("\\ER* Just like Noelle and everyone else./%", "obj_town_mid_temmie_slash_Step_0_gml_314_0");
	c_talk_wait();
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_head_down_left_more);
	c_speaker("susie");
	c_msgsetloc(0, "\\ES* ..^1. hey./", "obj_town_mid_temmie_slash_Step_0_gml_323_0");
	c_msgnextloc("\\ET* You're gonna go too^1, right?/", "obj_town_mid_temmie_slash_Step_0_gml_324_0");
	c_msgnext("\\C2");
	c_customfunc(function() {
		var d = d_make();
		d.stay = 5;
		d.side = 1;
	});
	c_waitcustom();
}

if (con == 68 && global.choice != -1 && customcon == 1) {
	con = 200;
	customcon = 0;
	scr_flag_set(1821, global.choice + 1);
	k_d(3);
	c_waitcustom_end();

	if (global.choice == 0) {
		c_speaker("susie");
		c_msgsetloc(0, "\\Ew* .../", "obj_town_mid_temmie_slash_Step_0_gml_349_0");
		c_msgnextloc("\\EM* Ugh^1, don't say stupid stuff like that./", "obj_town_mid_temmie_slash_Step_0_gml_350_0");
		c_msgnextloc("\\EV* If I wanted you to stay.../", "obj_town_mid_temmie_slash_Step_0_gml_351_0");
		c_msgnextloc("\\EX* ..^1. I'd make you./", "obj_town_mid_temmie_slash_Step_0_gml_352_0");
		c_msgnextloc("\\E9* Hahaha!/%", "obj_town_mid_temmie_slash_Step_0_gml_353_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(spr_susie_head_down_right_more);
		c_wait_box(2);
		c_sel(su);
		c_sprite(spr_susie_head_down_left_more);
		c_wait_box(3);
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_wait_box(4);
		c_sel(su);
		c_sprite(spr_susie_laugh_lw);
		c_flip("x");
		c_addxy(2, 0);
		c_imagespeed(0.2);
		c_wait_talk();
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_flip("x");
		c_addxy(2, 1);
		c_halt();
	} else {
		c_sel(su);
		c_sprite(spr_susie_head_down_right_more);
		c_speaker("susie");
		c_msgsetloc(0, "\\ED* ..^1. yeah^1, the hell am I asking that now for./", "obj_town_mid_temmie_slash_Step_0_gml_389_0");
		c_msgnextloc("\\EK* Guess 'cause Temmie reminds me of college?/", "obj_town_mid_temmie_slash_Step_0_gml_390_0");
		c_msgnextloc("\\EB* ..^1. and like^1, uh^1, yams^1. For some reason./%", "obj_town_mid_temmie_slash_Step_0_gml_391_0");
		c_talk();
		c_wait_box(1);
		c_sel(su);
		c_sprite(spr_susie_head_down_left_more);
		c_wait_box(2);
		c_sel(su);
		c_sprite(spr_susie_walk_left_lw);
		c_addxy(0, 1);
		c_wait_talk();
	}

	c_pannable(1);
	c_panobj(kr_actor, 20);
	c_wait(20);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 200;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EA* I guess Temmie can live^1. For now./%", "obj_town_mid_temmie_slash_Step_0_gml_424_0");
	var d = d_make();
}

if (con == 200 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;

	with (obj_mainchara)
		cutscene = 0;
}

if (_paper_shake) {
	_paper_timer++;

	if (_paper_timer == 1) {
		_paper.x = _paper.xstart + choose(-1, 1);
		_paper.y = _paper.ystart + choose(-1, 1);
	}

	if (_paper_timer == 2)
		_paper_timer = 0;
}
