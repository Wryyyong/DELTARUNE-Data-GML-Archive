if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 15;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(416, cameray(), 20);
	var kr_x_pos = 563;
	var kr_y_pos = 110;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	c_sel(kr);
	c_autodepth(0);
	c_depth(kr_actor.depth - 10);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos + 24;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var no_x_pos = kr_x_pos - 26;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Dunk", "obj_town_south_dunk_tank_slash_Step_0_gml_50_0"), stringsetloc("#Tank", "obj_town_south_dunk_tank_slash_Step_0_gml_51_0"), stringset(""), stringset("")];
	c_speaker("no_name");
	c_msgsetloc(0, "* (Dunk Tank.)/", "obj_town_south_dunk_tank_slash_Step_0_gml_57_0");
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
	c_speaker("susie");
	c_msgsetloc(0, "\\E2* We got this./%", "obj_town_south_dunk_tank_slash_Step_0_gml_77_0");
	c_talk_wait();
	c_sel(su);
	c_autodepth(0);
	c_walkdirect_wait(595, 90, 20);
	c_wait(4);
	c_sprite(spr_susie_reach_up_lw);
	c_var_lerp_instance(_dunk_tank, "image_index", 0, 4, 20);
	c_wait_if(_dunk_tank, "image_index", ">=", 1);
	c_customfunc(function() {
		snd_play_x(snd_heterogenius, 1, 1);
		snd_play_x(snd_rocket, 0.5, 1.5);
		snd_play_x(snd_wing, 0.5, 1);
	});
	c_var_instance(_mascot_npc, "visible", false);
	c_wait(30);
	c_customfunc(function() {
		var dunk_eyes = instance_create(_dunk_tank.x, _dunk_tank.y, obj_town_south_dunk_eyes);
		dunk_eyes.depth = _dunk_tank.depth - 5;
	});
	c_sel(su);
	c_facing("u");
	c_walkdirect_wait(585, 104, 20);
	c_facing("l");
	c_customfunc(function() {
		scr_flag_set(1348, 1);
	});
	c_waitcustom();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (He's melting...)/%", "obj_town_south_dunk_tank_slash_Step_0_gml_125_0");
	var d = d_make();
	d.side = 1;
}

if (con == 25 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (His flesh is stretched out as a sacrifice.)/%", "obj_town_south_dunk_tank_slash_Step_0_gml_139_0");
	var d = d_make();
	d.side = 1;
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EC* Dude^1, no^1. I DON'T know what the hell this is./", "obj_town_south_dunk_tank_slash_Step_0_gml_153_0");
	msgnextloc("\\EL* That's why you're here^1. To explain./%", "obj_town_south_dunk_tank_slash_Step_0_gml_154_0");
	var d = d_make();
	d.side = 0;
}

if (con == 35 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EK* ..^1. great^1. You don't know either./", "obj_town_south_dunk_tank_slash_Step_0_gml_166_0");
	msgnextloc("\\E0* You could just say that next time./", "obj_town_south_dunk_tank_slash_Step_0_gml_167_0");
	msgnextloc("\\EA* Instead of staring into my eyes./%", "obj_town_south_dunk_tank_slash_Step_0_gml_168_0");
	var d = d_make();
	d.side = 0;
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E7* Hey^1, purple water^1. You know we gotta sip that./", "obj_town_south_dunk_tank_slash_Step_0_gml_182_0");
	msgnextloc("\\EC* ..^1. wait^1. Stop^1. It's all like..^1. uhh..^1. fuzzy./%", "obj_town_south_dunk_tank_slash_Step_0_gml_183_0");
	var d = d_make();
	d.side = 0;
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 46;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EB* What was this kinda mixture called?/", "obj_town_south_dunk_tank_slash_Step_0_gml_195_0");
	msgnextloc("\\EK* Like^1, uhhh...^1. heterogenius?/%", "obj_town_south_dunk_tank_slash_Step_0_gml_196_0");
	var d = d_make();
	d.side = 0;
}

if (con == 46 && !d_ex()) {
	con = 47;
	scr_delay_var("con", 100, 15);
	snd_play(snd_heterogenius);
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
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
