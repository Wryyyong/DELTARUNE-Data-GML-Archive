if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var sentence_end = (_times_talked >= 1) ? "/%" : "/";
	scr_speaker("no_name");
	msgsetsubloc(0, "* (It's Susie's spiked bed.)~1", sentence_end, "obj_room_castle_susie_slash_Step_0_gml_14_0");

	if (_times_talked == 0) {
		scr_anyface_next("susie", "9");
		msgnextloc("\\E9* Man^1, this bed is super comfy.../", "obj_room_castle_susie_slash_Step_0_gml_19_0");
		msgnextloc("\\EK* (..^1. guess if I used it^1, I'd be sleeping on the floor IRL...?)/%", "obj_room_castle_susie_slash_Step_0_gml_20_0");
	}

	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (_times_talked == 0) {
		var small_text = stringsetloc("Like if I had peanut butter\nI could put peanut butter\non the pinecones", "obj_room_castle_susie_slash_Step_0_gml_35_0");
		scr_smallface(0, "susie", 25, "mid", "bottom", small_text);
		scr_speaker("susie");
		msgsetloc(0, "\\ED* Hey^1, Ralsei..^1. pinecones and stuff in here is great^1, but.../", "obj_room_castle_susie_slash_Step_0_gml_39_0");
		msgnextloc("\\EN* Do you think I could have like..^1. ingredients?/", "obj_room_castle_susie_slash_Step_0_gml_40_0");
		msgnextloc("\\ED* I wanna try like..^1. making something^1. Maybe./", "obj_room_castle_susie_slash_Step_0_gml_41_0");
		scr_anyface_next("ralsei", "2");
		msgnextloc("\\E2* Huh^1? Aww^1, of course^1, Susie^1!\\f0/%", "obj_room_castle_susie_slash_Step_0_gml_43_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\EN* Maybe next time we cook^1, you could do the fire?/", "obj_room_castle_susie_slash_Step_0_gml_49_0");
		scr_anyface_next("ralsei", "K");
		msgnextloc("\\EK* Um..^1. maybe no one^1? Needs to shoot out jumpable flames?/", "obj_room_castle_susie_slash_Step_0_gml_51_0");
		scr_anyface_next("susie", "7");
		msgnextloc("\\E7* They don't^1? Damn^1, cool then^1, that's easier./%", "obj_room_castle_susie_slash_Step_0_gml_53_0");
	}

	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 460;
	var kr_y_pos = 160;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 58;
	var su_y_pos = kr_y_pos - 16;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");

	if (_ralsei_float == -4) {
		var ra_x_pos = kr_x_pos - 110;
		var ra_y_pos = kr_y_pos - 12;
		var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
		c_sel(ra);
		c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
		c_delayfacing(ra_walktime + 1, "u");
		c_wait(ra_walktime + 1 + 15);
	} else {
		c_sel(ra);
		c_visible(0);
		c_wait(su_walktime + 1 + 15);
	}

	c_snd_play(snd_dooropen);
	c_customfunc(function() {
		with (_wardrobe_vfx)
			open();
	});
	c_wait(5);
	c_sel(ra);
	c_sprite(spr_ralsei_shocked_behind);
	c_addxy(-20, 0);
	c_shakeobj();
	c_sel(su);
	c_sprite(spr_susie_shocked_behind);
	c_shakeobj();
	c_wait(30);
	c_speaker("queen");
	c_msgsetloc(0, "\\E1* Oh Hello Susie Sweetie/", "obj_room_castle_susie_slash_Step_0_gml_125_0");
	c_msgnextloc("\\EA* Just Printing You Every Available Clothing Permutation/", "obj_room_castle_susie_slash_Step_0_gml_126_0");
	c_msgnextloc("\\ED* But Especially This One/%", "obj_room_castle_susie_slash_Step_0_gml_127_0");
	c_talk();
	c_wait_box(1);
	c_sel(ra);
	c_facing("u");
	c_addxy(20, 0);
	c_sel(su);
	c_facing("u");
	c_wait_box(2);
	c_sel(su);
	c_sprite(spr_susie_face_up_annoyed);
	c_customfunc(function() {
		with (_wardrobe_vfx)
			set_queen_sprite(5622, 0.2);
	});
	c_snd_play(snd_queen_laugh_0);
	c_wait_talk();
	c_sel(su);
	c_facing("u");
	c_wait(30);
	c_snd_play(snd_doorclose);
	c_customfunc(function() {
		with (_wardrobe_vfx)
			close();
	});
	c_wait(15);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1725, 1);

		with (_wardrobe_vfx)
			reset();
	});
	c_waitcustom();
}

if (con == 35 && !d_ex() && global.interact == 0) {
	con = 90;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 460;
	var kr_y_pos = 160;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos - 58;
	var su_y_pos = kr_y_pos - 16;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");

	if (_ralsei_float == -4) {
		var ra_x_pos = kr_x_pos - 110;
		var ra_y_pos = kr_y_pos - 12;
		var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
		c_sel(ra);
		c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
		c_delayfacing(ra_walktime + 1, "u");
		c_wait(ra_walktime + 1 + 15);
	} else {
		c_sel(ra);
		c_visible(0);
		c_wait(su_walktime + 1 + 15);
	}

	c_snd_play(snd_dooropen);
	c_customfunc(function() {
		with (_wardrobe_vfx)
			open();
	});
	c_wait(5);
	c_speaker("susie");
	c_msgsetloc(0, "\\EC* Do I really need every..^1. clothes?/", "obj_room_castle_susie_slash_Step_0_gml_231_0");
	c_facenext("queen", "1");
	c_msgnextloc("\\E1* Of Course Susie Sweetie/", "obj_room_castle_susie_slash_Step_0_gml_233_0");
	c_msgnextloc("\\ED* If You Don't Brute Force Every Single Outfit/", "obj_room_castle_susie_slash_Step_0_gml_234_0");
	c_msgnextloc("\\EB* How Else Will You Find Out The Password To..^1. Her Heart/%", "obj_room_castle_susie_slash_Step_0_gml_235_0");
	c_talk_wait();
	c_wait(15);
	c_snd_play(snd_doorclose);
	c_customfunc(function() {
		with (_wardrobe_vfx)
			close();
	});
	c_wait(5);
	c_waitcustom();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 42;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Likes statues", "obj_room_castle_susie_slash_Step_0_gml_263_0"), stringsetloc("#Something else", "obj_room_castle_susie_slash_Step_0_gml_264_0"), stringset(""), stringset("")];
	scr_speaker("susie");
	msgsetloc(0, "\\E0* ..^1. why did Noelle have this in her room^1, anyway./", "obj_room_castle_susie_slash_Step_0_gml_270_0");
	scr_anyface_next("ralsei", "G");
	msgnextloc("\\EG* Perhaps it has to do with her..^1. um^1, tastes?/", "obj_room_castle_susie_slash_Step_0_gml_272_0");
	scr_anyface_next("susie", "C");
	msgnextloc("\\EC* Huh^1. Guess she likes statues?/", "obj_room_castle_susie_slash_Step_0_gml_274_0");
	msgnextloc("\\E1* ..^1. Kris^1, you know her^1, right^1? What's the deal?/", "obj_room_castle_susie_slash_Step_0_gml_275_0");
	msgnext("\\C2");
	d_make();
}

if (con == 42 && global.choice != -1) {
	con = 100;
	k_d(3);
	scr_flag_set(1726, global.choice + 1);

	if (global.choice == 0) {
		scr_speaker("susie");
		msgsetloc(0, "\\E2* Yeah^1, that's what I thought^1, heh./", "obj_room_castle_susie_slash_Step_0_gml_291_0");
		msgnextloc("\\EK* ..^1. not^1. What's that little stupid smirk mean^1, dumbass?/%", "obj_room_castle_susie_slash_Step_0_gml_292_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\E6* What^1? You're saying she likes..^1. something else?/", "obj_room_castle_susie_slash_Step_0_gml_296_0");
		msgnextloc("\\EB* .../", "obj_room_castle_susie_slash_Step_0_gml_297_0");
		msgnextloc("\\EK* (Anyone wanna explain \"something else\" to me?)/%", "obj_room_castle_susie_slash_Step_0_gml_298_0");
	}

	d_make();
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EL* Anyway^1, cool statue./%", "obj_room_castle_susie_slash_Step_0_gml_311_0");
	d_make();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 52;
	customcon = 0;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Nuzzle it", "obj_room_castle_susie_slash_Step_0_gml_327_0"), stringsetloc("#Leave it", "obj_room_castle_susie_slash_Step_0_gml_328_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* (Susie doll.)/", "obj_room_castle_susie_slash_Step_0_gml_334_0");
	msgnext("\\C2");
	d_make();
}

if (con == 52 && global.choice != -1) {
	con = 90;
	customcon = 0;
	k_d(3);

	if (global.choice == 0) {
		cutscene_master = scr_cutscene_make();
		scr_maincharacters_actors();
		var kr_x_pos = _susie_plush.x - 46;
		var kr_y_pos = 316;
		var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
		c_sel(kr);

		if (kr_actor.y >= kr_y_pos) {
			c_autodepth(0);
			c_depth(_susie_plush.depth - 10);
		}

		c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
		c_delayfacing(kr_walktime + 1, "r");
		c_delaycmd(kr_walktime + 1, "autodepth", 0);
		c_delaycmd(kr_walktime + 1, "depth", _susie_plush.depth - 10);
		var su_x_pos = 180;
		var su_y_pos = 251;
		var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
		c_sel(su);
		c_walkdirect(su_x_pos, su_y_pos, su_walktime);
		c_delayfacing(su_walktime + 1, "d");
		var ra_x_pos = _susie_plush.x + 14;
		var ra_y_pos = 304;
		var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
		c_sel(ra);
		c_autodepth(0);
		c_depth(_susie_plush.depth - 10);

		if (ra_actor.y > ra_y_pos)
			c_walkdirect_wait(ra_actor.x, ra_y_pos, 8);

		c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
		c_delayfacing(ra_walktime + 1, "l");
		c_wait(ra_walktime + 1 + 5);
		c_snd_play(snd_bump);
		c_sel(ra);
		c_autowalk(0);
		c_sprite(spr_ralsei_nuzzle_crouch);
		c_imagespeed(0.2);
		c_sel(kr);
		c_autowalk(0);
		c_sprite(spr_kris_nuzzle_crouch);
		c_imagespeed(0.2);
		c_sel(su);
		c_sprite(spr_susie_sheeh);
		c_shakeobj();
		c_wait(15);
		c_speaker("susie");
		c_msgsetloc(0, "\\EH* H-hey^1! Stop nuzzling that^1, you nuzzlers!/%", "obj_room_castle_susie_slash_Step_0_gml_412_0");
		c_talk_wait();
		c_sel(su);
		c_facing("d");
		c_walkdirect(su_x_pos, 289, 8);
		c_wait(6);
		c_snd_play(snd_grab);
		c_var_instance(_susie_plush, "visible", 0);
		c_sel(kr);
		c_halt();
		c_sprite(spr_krisr_dark);
		c_imagespeed(0.2);
		c_walkdirect(kr_x_pos - 10, kr_y_pos, 6);
		c_sel(ra);
		c_halt();
		c_sprite(spr_ralsei_walk_left);
		c_imagespeed(0.2);
		c_walkdirect_wait(ra_x_pos + 10, ra_y_pos, 6);
		c_sel(kr);
		c_halt();
		c_facing("u");
		c_sel(ra);
		c_halt();
		c_facing("u");
		c_sel(su);
		c_autowalk(1);
		c_facing("u");
		c_walkdirect_wait(su_x_pos, su_y_pos, 12);
		c_wait(2);
		c_snd_play(snd_laz_c);
		c_autowalk(0);
		c_sprite(spr_susie_throw_left);
		c_var_lerp("image_index", 0, 3, 12);
		c_customfunc(function() {
			_susie_plush_float = instance_create(190, 260, obj_dw_castle_rooms_susie_doll);
		});
		c_wait(60);
		c_sel(su);
		c_facing("d");
		c_halt();
		c_autowalk(1);
		c_customfunc(function() {
			with (_susie_plush_float)
				scr_depth();
		});
		c_wait(15);
		c_sel(kr);
		c_facing("r");
		c_sel(ra);
		c_sprite(spr_ralsei_smile_left);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\ED* Aww.../", "obj_room_castle_susie_slash_Step_0_gml_482_0");
		c_msgnextloc("\\E1* Well^1, that's okay^1! After all^1, the real Susie.../%", "obj_room_castle_susie_slash_Step_0_gml_483_0");
		c_talk();
		c_wait_box(1);
		c_sel(ra);
		c_autowalk(1);
		c_facing("l");
		c_wait_talk();
		c_sel(ra);
		c_walkdirect_wait(236, 261, 12);
		c_facing("l");
		c_sel(su);
		c_sprite(spr_susie_ralsei_hug);
		c_sel(ra);
		c_visible(0);
		c_sel(su);
		c_autowalk(0);
		c_lerp_var_instance(su_actor, "image_index", 0, 3, 12);
		c_wait_if(su_actor, "image_index", ">=", 1);
		c_snd_play(snd_bump);
		c_wait_if(su_actor, "image_index", ">=", 2);
		c_shakeobj();
		c_wait(15);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\EH* Is 100 times cuter and cuddlier!/%", "obj_room_castle_susie_slash_Step_0_gml_515_0");
		c_talk_wait();
		c_sel(su);
		c_halt();
		c_snd_play(snd_laz_c);
		c_autowalk(0);
		c_sprite(spr_susie_throw_left);
		c_var_lerp("image_index", 0, 3, 12);
		c_customfunc(function() {
			_ralsei_float = instance_create(200, 230, obj_dw_castle_rooms_susie_doll);
			_ralsei_float.sprite_index = spr_ralsei_pose_float;
			_ralsei_float.depth = su_actor.depth + 10;
		});
		c_wait(30);
		c_sel(su);
		c_sprite(spr_susie_walk_up_dw);
		c_imagespeed(0.2);
		c_walkdirect_wait(su_x_pos, 299, 12);
		c_halt();
		c_wait(30);
		c_facing("l");
		c_wait(30);
		c_sprite(spr_susie_walk_left_dw_unhappy);
		c_customfunc(function() {
			_ralsei_float.depth = 900000;
		});
		c_speaker("susie");
		c_msgsetloc(0, "\\EM* (..^1. stop doing that \"me next?\" expression^1, dumbass.)/%", "obj_room_castle_susie_slash_Step_0_gml_558_0");
		c_talk_wait();
		c_customfunc(function() {
			scr_flag_set(1727, 1);

			with (_susie_plush_readable)
				instance_destroy();

			with (_susie_collision)
				instance_destroy();

			with (_susie_plush)
				instance_destroy();
		});
		c_waitcustom();
	} else {
		con = 100;
	}
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_sel(kr);
	c_facing("d");
	c_actortokris();

	if (_ralsei_float != -4) {
		with (obj_cutscene_master)
			instance_destroy();

		var kr_x = kr_actor.x;
		var kr_y = kr_actor.y;

		with (obj_mainchara) {
			x = kr_x;
			y = kr_y;
			cutscene = 0;
			visible = 1;
		}

		var su_x = su_actor.x;
		var su_y = su_actor.y;

		with (obj_caterpillarchara) {
			if (name == "ralsei") {
				cutscene = 1;
				fun = 1;
				visible = 0;
				x = -100;
				y = -100;
				follow = 0;
			} else if (name == "susie") {
				fun = 1;
				x = su_x;
				y = su_y;
				image_index = 0;
				scr_caterpillar_interpolate();
			}
		}

		scr_caterpillar_facing_single("susie", "l");

		with (su_actor)
			instance_destroy();

		with (obj_caterpillarchara) {
			if (name == "susie") {
				visible = 1;
				fun = 0;
			}
		}

		with (kr_actor)
			instance_destroy();

		with (ra_actor)
			instance_destroy();
	} else {
		c_actortocaterpillar();
		c_terminatekillactors();
	}
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}
