if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (There are all sorts of clothes^1. You could wear anything you want.)/", "obj_room_castle_kris_slash_Step_0_gml_12_0");

	if (scr_flag_get(1722) == 0) {
		scr_flag_set(1722, 1);
		scr_anyface_next("susie", "6");
		msgnextloc("\\E6* Top hats^1, ribbons^1, shirts^1, gowns^1, shorts^1, pants^1, a scuba outfit.../", "obj_room_castle_kris_slash_Step_0_gml_19_0");
		msgnextloc("\\EK* Like^1, what^1, Ralsei^1? You think Kris's gonna play dress-up?/", "obj_room_castle_kris_slash_Step_0_gml_20_0");
		scr_anyface_next("ralsei", "Q");
		msgnextloc("\\EQ* Umm..^1. if they want to!/", "obj_room_castle_kris_slash_Step_0_gml_22_0");
		msgnextloc("\\EQ* I just thought..^1. Isn't it nice^1, to have some customization?/%", "obj_room_castle_kris_slash_Step_0_gml_23_0");
	} else {
		msgnextloc("* (..^1. or^1, even end up wearing anything you didn't want.)/%", "obj_room_castle_kris_slash_Step_0_gml_26_0");
	}

	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The bookshelves are buried in keepsakes.)/", "obj_room_castle_kris_slash_Step_0_gml_40_0");
	scr_anyface_next("susie", "2");
	msgnextloc("\\E2* Yeah^1, that's from Lancer^1. He found it when digging./", "obj_room_castle_kris_slash_Step_0_gml_42_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("* (The keepsakes are dirt.)/%", "obj_room_castle_kris_slash_Step_0_gml_44_0");
	d_make();
}

if (con == 25 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The bookshelf is covered in dirt.)/%", "obj_room_castle_kris_slash_Step_0_gml_55_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 360;
	var kr_y_pos = 160;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 54;
	var su_y_pos = kr_y_pos - 16;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var ra_x_pos = kr_x_pos - 110;
	var ra_y_pos = kr_y_pos - 12;
	var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
	c_sel(ra);
	c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
	c_delayfacing(ra_walktime + 1, "u");
	c_wait(ra_walktime + 1 + 30);
	c_sel(kr);
	c_facing("l");
	c_sel(ra);
	c_facing("r");
	c_sel(su);
	c_sprite(spr_susie_hand_hips);
	c_flip("x");
	c_addxy(0, -5);
	c_wait(5);
	c_speaker("susie");
	c_msgsetloc(0, "\\E0* Hey..^1. Kris^1, your room is cool^1, but like/", "obj_room_castle_kris_slash_Step_0_gml_110_0");
	c_msgnextloc("\\E9* Don't you think it could be like..^1. more Kris./", "obj_room_castle_kris_slash_Step_0_gml_111_0");
	c_facenext("ralsei", "Q");
	c_msgnextloc("\\EQ* Um^1, in what way^1, Susie?/", "obj_room_castle_kris_slash_Step_0_gml_113_0");
	c_facenext("susie", "0");
	c_msgnextloc("\\E0* I 'unno./%", "obj_room_castle_kris_slash_Step_0_gml_115_0");
	c_talk();
	c_wait_box(1);
	c_sel(su);
	c_sprite(spr_susie_hand_up);
	c_addxy(0, -2);
	c_wait_box(3);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_smile);
	c_wait_box(5);
	c_sel(su);
	c_facing("u");
	c_flip("x");
	c_addxy(0, 5);
	c_wait_talk();
	c_wait(5);
	c_sel(ra);
	c_delayfacing(6, "u");
	c_sel(kr);
	c_delayfacing(6, "u");
	c_sel(su);
	c_walkdirect_wait(319, 117, 12);
	c_wait(15);
	c_sprite(spr_susie_up_press);
	c_wait(15);
	c_snd_play(snd_window_draw_squeak);
	c_var_instance(_lamp_marker, "image_index", 1);
	c_wait(30);
	c_sprite(spr_susie_walk_up_dw);
	c_autowalk(0);
	c_imagespeed(0.2);
	c_walkdirect_wait(su_x_pos, su_y_pos, 12);
	c_autowalk(1);
	c_wait(30);
	c_facing("u");
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\EL* Kris lamp./%", "obj_room_castle_kris_slash_Step_0_gml_164_0");
	c_talk_wait();
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1723, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 35 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Kris lamp.)/%", "obj_room_castle_kris_slash_Step_0_gml_187_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Your bed^1. ..^1. it has some Susie hair on the outer blanket.)/", "obj_room_castle_kris_slash_Step_0_gml_199_0");
	scr_anyface_next("susie", "M");
	msgnextloc("\\EM* What^1? My bed's spikes^1. Sometimes I want no spikes./%", "obj_room_castle_kris_slash_Step_0_gml_201_0");
	d_make();
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("ralsei");
	msgsetloc(0, "\\EQ* Susie^1, if your bedspikes bother you^1, I can remove them.../", "obj_room_castle_kris_slash_Step_0_gml_212_0");
	scr_anyface_next("susie", "5");
	msgnextloc("\\E5* What^1? Hell no^1, why would you do that!?/%", "obj_room_castle_kris_slash_Step_0_gml_214_0");
	d_make();
}

if (con == 50 && !d_ex()) {
	con = 52;
	global.interact = 1;
	scr_flag_set(1724, 1);
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a precious^1, one of a kind trophy for consistently consuming moss.)/", "obj_room_castle_kris_slash_Step_0_gml_228_0");
	msgnextloc("* (..^1. the trophy is also made of moss.)/%", "obj_room_castle_kris_slash_Step_0_gml_229_0");
	d_make();
}

if (con == 52 && !d_ex()) {
	con = 100;

	with (_trophy_npc)
		instance_destroy();

	snd_play(snd_chomp);
}

if (con == 90 && !d_ex() && !i_ex(obj_cutscene_master))
	con = 100;

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
}
