if (con < 0)
	exit;

if (con == 0) {
	con = 1;
	alarm[0] = 1;
	global.interact = 1;
	global.facing = 0;
}

if (con == 2) {
	con = 10;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(ra);
	c_setxy(298, 288);
	c_facing("u");
	c_sel(su);
	c_setxy(291, 434);
	c_facing("u");
	c_delaywalkdirect(2, 291, 300, 30);
	c_delaywalkdirect(33, 231, 300, 20);
	c_delayfacing(54, "u");
	c_wait(10);
	c_sel(kr);
	c_setxy(303, 470);
	c_facing("u");
	c_delaywalkdirect(2, 303, 318, 40);
	c_delaywalkdirect(43, 359, 318, 20);
	c_delayfacing(64, "u");
	c_wait(2);
	c_mus2("initloop", "lancer_annoying.ogg", 0);
	c_mus2("volume", 0, 0);
	c_mus2("volume", 1, 30);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 60);
	c_wait(120);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EC* Wh..^1. what happened..^1. to my room?/", "obj_room_castle_ralsei_slash_Step_0_gml_55_0");
	c_facenext("susie", "2");
	c_msgnextloc("\\E2* Yeah^1, we improved it./", "obj_room_castle_ralsei_slash_Step_0_gml_57_0");
	c_facenext("ralsei", "Q");
	c_msgnextloc("\\EQ* Th..^1. thank you^1, Susie./", "obj_room_castle_ralsei_slash_Step_0_gml_59_0");
	c_facenext("susie", "9");
	c_msgnextloc("\\E9* Heh^1, don't mention it./%", "obj_room_castle_ralsei_slash_Step_0_gml_61_0");
	c_talk();
	c_wait_box(2);
	c_sel(su);
	c_sprite(spr_susie_hand_up);
	c_flip("x");
	c_addxy(-10, -6);
	c_wait_box(4);
	c_sel(su);
	c_sprite(spr_susie_hand_hips);
	c_addxy(0, 2);
	c_wait_box(6);
	c_sel(su);
	c_facing("u");
	c_flip("x");
	c_setxy(231, 300);
	c_wait_talk();
	c_wait(60);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ed* .../", "obj_room_castle_ralsei_slash_Step_0_gml_86_0");
	c_msgnextloc("\\EQ* Would you mind if I..^1. cleaned it up a bit?/", "obj_room_castle_ralsei_slash_Step_0_gml_87_0");
	c_facenext("susie", "L");
	c_msgnextloc("\\EL* Hey^1, it's your room./%", "obj_room_castle_ralsei_slash_Step_0_gml_89_0");
	c_talk();
	c_wait_box(1);
	c_sel(ra);
	c_facing("d");
	c_wait_box(3);
	c_sel(su);
	c_sprite(spr_susie_up_look_right);
	c_wait_talk();
	c_mus2("volume", 0, 30);
	c_var_lerp_instance(blackall, "image_alpha", 0, 1, 30);
	c_wait(30);
	c_customfunc(function() {
		room_cleanup();
	});
	c_wait(30);
	c_customfunc(function() {
		snd_free_all();
		var recruited_all = scr_recruited_all_previous();
		var audio_file = recruited_all ? "castle_funk_long.ogg" : "castletown.ogg";
		global.currentsong[0] = snd_init(audio_file);
		global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
		mus_volume(global.currentsong[1], 0, 0);
		mus_volume(global.currentsong[1], 0.7, 30);
	});
	c_sel(su);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_setxy(ra_actor.x, 217);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 30);
	c_wait(60);
	var small_text = stringsetloc("You do have to take the thingy though\nthere's no room in my room", "obj_room_castle_ralsei_slash_Step_0_gml_145_0");
	scr_smallface(0, "susie", 25, "mid", "bottom", small_text);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E2* ..^1. phew^1! That's better./", "obj_room_castle_ralsei_slash_Step_0_gml_149_0");
	c_msgnextloc("\\E1* Before^1, I never thought about what I wanted in here^1, but.../", "obj_room_castle_ralsei_slash_Step_0_gml_150_0");
	c_msgnextloc("\\Ed* ..^1. if..^1. I'm going to have a room^1, I suppose.../", "obj_room_castle_ralsei_slash_Step_0_gml_151_0");
	c_msgnextloc("\\E2* I should make it my own^1. Just for..^1. me./", "obj_room_castle_ralsei_slash_Step_0_gml_152_0");
	c_msgnextloc("\\ED* ..^1. if..^1. that's all right?/", "obj_room_castle_ralsei_slash_Step_0_gml_153_0");
	c_facenext("susie", "2");
	c_msgnextloc("\\E2* Hey..^1. it's your room^1, your rules./", "obj_room_castle_ralsei_slash_Step_0_gml_155_0");
	c_facenext("ralsei", "2");
	c_msgnextloc("\\E2* ..^1. thank you^1, Susie.\\f0/%", "obj_room_castle_ralsei_slash_Step_0_gml_157_0");
	c_talk();
	c_wait_box(1);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_up_sad);
	c_wait_box(2);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_head_down);
	c_wait_box(3);
	c_sel(ra);
	c_facing("d");
	c_wait_box(4);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_down_blush);
	c_wait_box(6);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_head_scratch_dw);
	c_addxy(4, -2);
	c_flip("x");
	c_imagespeed(0.2);
	c_wait_box(8);
	c_sel(su);
	c_facing("u");
	c_flip("x");
	c_setxy(231, 300);
	c_halt();
	c_sel(ra);
	c_facing("d");
	c_wait_talk();
	c_sel(kr);
	c_facing("l");
	c_sel(su);
	c_autowalk(1);
	c_walkdirect(295, 305, 15);
	c_sel(ra);
	c_walkdirect_wait(233, 311, 30);
	c_facing("r");
	c_wait(10);
	c_panobj(kr_actor, 10);
	c_wait(11);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 10 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	global.facing = 0;
	scr_flag_set(1459, 1);
	con = -1;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a bed^1. It's so squishy...)/", "obj_room_castle_ralsei_slash_Step_0_gml_239_0");
	msgnextloc("* (..^1. it feels like it might turn into fluff when you need it to heal.)/%", "obj_room_castle_ralsei_slash_Step_0_gml_240_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (_times_talked == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a fridge^1. There's a partially eaten cake inside...)/", "obj_room_castle_ralsei_slash_Step_0_gml_254_0");
		scr_anyface_next("ralsei", "D");
		msgnextloc("\\ED* Umm^1, don't look at that.../", "obj_room_castle_ralsei_slash_Step_0_gml_256_0");
		scr_anyface_next("susie", "7");
		msgnextloc("\\E7* Ha ha^1, you eat food when you're hungry/%", "obj_room_castle_ralsei_slash_Step_0_gml_258_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (Cake fridge^1. Dramatically inferior to pie fridge.)/%", "obj_room_castle_ralsei_slash_Step_0_gml_262_0");
	}

	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (_times_talked == 0) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\E1* I've realized^1, I suppose I do like my own voice.../", "obj_room_castle_ralsei_slash_Step_0_gml_278_0");
		msgnextloc("\\E2* ..^1. so I got some music books from Sweet Cap'n Cakes./", "obj_room_castle_ralsei_slash_Step_0_gml_279_0");
		msgnextloc("\\E1* I hope..^1. we can perform some more songs together!/%", "obj_room_castle_ralsei_slash_Step_0_gml_280_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\EK* This page says to blast music out of your face/", "obj_room_castle_ralsei_slash_Step_0_gml_284_0");
		scr_anyface_next("ralsei", "K");
		msgnextloc("\\EK* I suppose it will take some practice?/%", "obj_room_castle_ralsei_slash_Step_0_gml_286_0");
	}

	d_make();
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (_times_talked == 0) {
		var small_text = stringsetloc("Umm...", "obj_room_castle_ralsei_slash_Step_0_gml_301_0");
		scr_smallface(0, "ralsei", 22, "right", "bottom", small_text);
		scr_speaker("susie");
		msgsetloc(0, "\\E9* Heheh^1, dude^1, you kept it!/", "obj_room_castle_ralsei_slash_Step_0_gml_305_0");
		msgnextloc("\\EC* ..^1. wait./", "obj_room_castle_ralsei_slash_Step_0_gml_306_0");
		msgnextloc("\\EK* Bro^1? Did you smallen my gift^1?^1\\f0/%", "obj_room_castle_ralsei_slash_Step_0_gml_307_0");
	} else {
		scr_speaker("ralsei");
		msgsetloc(0, "\\EK* Um^1, I just wanted more storage space for important items.../", "obj_room_castle_ralsei_slash_Step_0_gml_313_0");
		scr_anyface_next("susie", "K");
		msgnextloc("\\EK* Okay..^1. yeah..^1. that's what it is^1, though./%", "obj_room_castle_ralsei_slash_Step_0_gml_315_0");
	}

	d_make();
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	global.facing = 0;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	var kr_x_pos = 210;
	var kr_y_pos = 170;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	var su_x_pos = kr_x_pos + 40;
	var su_y_pos = kr_y_pos - 16;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	var ra_x_pos = kr_x_pos - 50;
	var ra_y_pos = kr_y_pos - 12;
	var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
	c_sel(ra);
	c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
	c_delayfacing(ra_walktime + 1, "u");
	c_wait(ra_walktime + 1 + 15);
	var small_text_s = stringsetloc("Okay", "obj_room_castle_ralsei_slash_Step_0_gml_367_0");
	scr_smallface(0, "susie", 1, "left", "top", small_text_s);
	var small_text_q = stringsetloc("Okay", "obj_room_castle_ralsei_slash_Step_0_gml_369_0");
	scr_smallface(1, "queen", 20, "right", "top", small_text_q);
	var small_text_l = stringsetloc("Okay", "obj_room_castle_ralsei_slash_Step_0_gml_371_0");
	scr_smallface(2, "lancer", 2, "left", "bottom", small_text_l);
	var small_text_r = stringsetloc("Okaye", "obj_room_castle_ralsei_slash_Step_0_gml_373_0");
	scr_smallface(3, "rouxls", 0, "right", "bottom", small_text_r);
	c_snd_play(snd_dooropen);
	c_var_instance(_closet, "image_index", 1);
	c_wait(30);
	c_snd_play(snd_shineselect);
	c_speaker("no_name");
	c_msgsetloc(0, "* (You opened the hay wardrobe^1. It contained RALSEI RANCHER.)/%", "obj_room_castle_ralsei_slash_Step_0_gml_384_0");
	c_talk_wait();
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E1* I was kind of wondering if we could.../%", "obj_room_castle_ralsei_slash_Step_0_gml_390_0");
	c_talk_wait();
	c_snd_play(snd_doorclose);
	c_var_instance(_closet, "image_index", 0);
	c_wait(60);
	c_speaker("no_name");
	c_msgsetloc(0, "* (Susie closed the wardrobe.)/", "obj_room_castle_ralsei_slash_Step_0_gml_399_0");
	c_msgnextloc("* (RALSEI RANCHER is now locked for your CASTLE TOWN. Again.)/%", "obj_room_castle_ralsei_slash_Step_0_gml_400_0");
	c_talk();
	c_wait_box(1);
	c_snd_play(snd_shineselect_reverse);
	c_wait_talk();
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\El* Fine^1. Nobody ranch./", "obj_room_castle_ralsei_slash_Step_0_gml_412_0");
	c_facenext("no_name", 0);
	c_msgnextloc("\\f0^1\\f1^1\\f2^1\\f3/%", "obj_room_castle_ralsei_slash_Step_0_gml_414_0");
	c_talk_wait();
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1728, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 65 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	var small_text_r = stringsetloc("Like you're a horse?", "obj_room_castle_ralsei_slash_Step_0_gml_437_0");
	scr_smallface(0, "ralsei", 20, "left", "top", small_text_r);
	var small_text_s = stringsetloc("Know what? Nevermind", "obj_room_castle_ralsei_slash_Step_0_gml_439_0");
	scr_smallface(1, "susie", 25, "left", "bottom", small_text_s);
	scr_speaker("susie");
	msgsetloc(0, "\\E0* Gotta admit^1, all the hay.../", "obj_room_castle_ralsei_slash_Step_0_gml_443_0");
	msgnextloc("\\E1* Kinda makes it look like.../", "obj_room_castle_ralsei_slash_Step_0_gml_444_0");
	msgnextloc("\\E8* A new house for me./", "obj_room_castle_ralsei_slash_Step_0_gml_445_0");
	scr_anyface_next("no_name", 0);
	msgnextloc("\\f0^1\\f1/%", "obj_room_castle_ralsei_slash_Step_0_gml_447_0");
	d_make();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	if (_times_talked == 0) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\E2* My first gift..^1. and^1, my first..^1. proper belonging./", "obj_room_castle_ralsei_slash_Step_0_gml_466_0");
		msgnextloc("\\E1* Thank you^1. I'll..^1. always treasure this^1, Kris./", "obj_room_castle_ralsei_slash_Step_0_gml_467_0");
		scr_anyface_next("susie", "7");
		msgnextloc("\\E7* And the thingy^1. You also treasure that./%", "obj_room_castle_ralsei_slash_Step_0_gml_469_0");
	} else {
		scr_speaker("susie");
		msgsetloc(0, "\\EK* Bro^1, have you been nuzzling this^1? It looks nuzzled./", "obj_room_castle_ralsei_slash_Step_0_gml_473_0");
		scr_anyface_next("ralsei", "2");
		msgnextloc("\\E2* Why^1? Did you also want to nuzzle^1, Susie?/", "obj_room_castle_ralsei_slash_Step_0_gml_475_0");
		scr_anyface_next("susie", "A");
		msgnextloc("\\EA* Meh^1, not if you already nuzzled it./%", "obj_room_castle_ralsei_slash_Step_0_gml_477_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 80 && !d_ex() && global.interact == 0) {
	con = 82;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Sounds nice", "obj_room_castle_ralsei_slash_Step_0_gml_495_0"), stringsetloc("#You like tea", "obj_room_castle_ralsei_slash_Step_0_gml_496_0"), stringset(""), stringset("")];
	scr_speaker("ralsei");
	msgsetloc(0, "\\E1* I..^1. I kind of want to try all sorts of different drinks./", "obj_room_castle_ralsei_slash_Step_0_gml_502_0");
	msgnextloc("\\E2* Tea..^1. coffee..^1. juices..^1. and see which ones I like./", "obj_room_castle_ralsei_slash_Step_0_gml_503_0");
	msgnext("\\C2");
	d_make();
}

if (con == 82 && global.choice != -1) {
	con = 100;
	k_d(3);
	scr_flag_set(1729, global.choice + 1);

	if (global.choice == 0) {
		scr_speaker("ralsei");
		msgsetloc(0, "\\E1* Then^1, if I find something I really like.../", "obj_room_castle_ralsei_slash_Step_0_gml_519_0");
		msgnextloc("\\E2* I..^1. want to share it with you two^1, too./", "obj_room_castle_ralsei_slash_Step_0_gml_520_0");
		msgnextloc("\\E1* As something..^1. I personally like^1. As something I'm proud of./", "obj_room_castle_ralsei_slash_Step_0_gml_521_0");
		msgnextloc("\\E2* That way^1, it might be..^1. even more special^1, right?/%", "obj_room_castle_ralsei_slash_Step_0_gml_522_0");
	} else {
		scr_speaker("ralsei");
		msgsetloc(0, "\\ED* You're right..^1. sorry./", "obj_room_castle_ralsei_slash_Step_0_gml_526_0");
		msgnextloc("\\EQ* But I.../", "obj_room_castle_ralsei_slash_Step_0_gml_527_0");
		msgnextloc("\\Ee* If you..^1. if Kris makes the tea for me by hand.../", "obj_room_castle_ralsei_slash_Step_0_gml_528_0");
		msgnextloc("\\EQ* I wonder if there wouldn't still be.../", "obj_room_castle_ralsei_slash_Step_0_gml_529_0");
		msgnextloc("\\E2* ..^1. something a little personally special about it?/%", "obj_room_castle_ralsei_slash_Step_0_gml_530_0");
	}

	d_make();
}

if (con == 85 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\E7* (Dude hurry he's not even protecting the sugar bumps)/%", "obj_room_castle_ralsei_slash_Step_0_gml_543_0");
	d_make();
}

if (con == 110 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	global.facing = 0;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(kr);
	c_facing("r");
	c_sel(su);
	c_facing("r");
	c_sel(ra);
	c_facing("r");
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Heheh^1, pillow fight!/%", "obj_room_castle_ralsei_slash_Step_0_gml_567_0");
	c_talk_wait();
	var kr_x_pos = 328;
	var kr_y_pos = 296;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "r");
	var su_x_pos = 396;
	var su_y_pos = 279;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "r");
	var ra_x_pos = 271;
	var ra_y_pos = 284;
	var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
	c_sel(ra);
	c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
	c_delayfacing(ra_walktime + 1, "r");
	c_wait(ra_walktime + 1 + 15);
	c_sel(ra);
	c_sprite(spr_ralsei_surprised_right);
	c_snd_play(snd_punchmed);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_throw_left);
	c_flip("x");
	c_var_lerp("image_index", 0, 3, 12);
	c_customfunc(function() {
		with (_cushion)
			hit_cushion();
	});
	c_wait(12);
	c_wait(60);
	c_sel(su);
	c_sprite(spr_susie_surprised_right);
	c_flip("x");
	c_speaker("susie");
	c_msgsetloc(0, "\\E6* .../", "obj_room_castle_ralsei_slash_Step_0_gml_622_0");
	c_facenext("ralsei", "Q");
	c_msgnextloc("\\EQ* Umm^1, don't worry about it!/%", "obj_room_castle_ralsei_slash_Step_0_gml_624_0");
	c_talk();
	c_wait_box(2);
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_smile);
	c_wait_talk();
	c_sel(ra);
	c_autowalk(0);
	c_sprite(spr_ralsei_spell);
	c_addxy(-12, -6);
	c_imageindex(0);
	c_imagespeed(0.2);
	c_wait(20);
	c_customfunc(function() {
		with (_cushion)
			heal_cushion();
	});
	c_wait(25);
	c_autowalk(1);
	c_facing("r");
	c_addxy(12, 6);
	c_wait(15);
	c_sel(su);
	c_facing("l");
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		scr_flag_set(1730, 1);
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 115 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	global.facing = 0;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	var kr_x_pos = 328;
	var kr_y_pos = 296;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 6);
	c_sel(kr);
	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "r");
	var su_x_pos = 396;
	var su_y_pos = 279;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 6);
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "r");
	var ra_x_pos = 271;
	var ra_y_pos = 284;
	var ra_walktime = scr_calculate_move_distance(ra_actor.x, ra_actor.y, ra_x_pos, ra_y_pos, 6);
	c_sel(ra);
	c_walkdirect(ra_x_pos, ra_y_pos, ra_walktime);
	c_delayfacing(ra_walktime + 1, "r");
	c_wait(ra_walktime + 1 + 15);
	c_snd_play(snd_punchmed);
	c_sel(su);
	c_autowalk(0);
	c_sprite(spr_susie_throw_left);
	c_flip("x");
	c_var_lerp("image_index", 0, 3, 12);
	c_customfunc(function() {
		with (_cushion)
			hit_cushion();
	});
	c_wait(20);
	c_sel(su);
	c_sprite(spr_susie_walk_right_dw);
	c_flip("x");
	c_halt();
	c_wait(30);
	c_sel(ra);
	c_autowalk(0);
	c_sprite(spr_ralsei_spell);
	c_addxy(-12, -6);
	c_imageindex(0);
	c_imagespeed(0.2);
	c_wait(20);
	c_customfunc(function() {
		with (_cushion)
			heal_cushion();
	});
	c_wait(25);
	c_autowalk(1);
	c_facing("r");
	c_addxy(12, 6);
	c_wait(15);
	c_sel(su);
	c_facing("l");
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
