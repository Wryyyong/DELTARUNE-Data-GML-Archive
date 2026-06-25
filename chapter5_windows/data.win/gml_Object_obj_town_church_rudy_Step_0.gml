if (con < 0)
	exit;

if (con == 10 && global.interact == 0 && !d_ex()) {
	con = 15;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(430, 40, 16);
	var kr_x_pos = rudy_npc.x + 30;
	var kr_y_pos = rudy_npc.y + 76;
	var kr_walktime = scr_calculate_move_distance(kr_actor.x, kr_actor.y, kr_x_pos, kr_y_pos, 4);
	var su_x_pos = kr_x_pos - 28;
	var su_y_pos = kr_y_pos - 6;
	var su_walktime = scr_calculate_move_distance(su_actor.x, su_actor.y, su_x_pos, su_y_pos, 4);
	var no_x_pos = kr_x_pos - 54;
	var no_y_pos = kr_y_pos - 9;
	var no_walktime = scr_calculate_move_distance(no_actor.x, no_actor.y, no_x_pos, no_y_pos, 4);
	c_sel(kr);

	if (kr_actor.y < 132) {
		c_sel(su);
		c_walkdirect(su_actor.x, su_y_pos, kr_walktime);
		c_sel(no);
		c_walkdirect(no_actor.x, no_y_pos, kr_walktime);
		c_sel(kr);
		c_walkdirect_wait(kr_actor.x, kr_y_pos, kr_walktime);
	}

	c_walkdirect(kr_x_pos, kr_y_pos, kr_walktime);
	c_delayfacing(kr_walktime + 1, "u");
	c_sel(su);
	c_walkdirect(su_x_pos, su_y_pos, su_walktime);
	c_delayfacing(su_walktime + 1, "u");
	c_sel(no);
	c_walkdirect(no_x_pos, no_y_pos, no_walktime);
	c_delayfacing(no_walktime + 1, "u");
	c_wait(30);
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#What are#you up to?", "obj_town_church_rudy_slash_Step_0_gml_48_0"), stringsetloc("#Don't need#to hear", "obj_town_church_rudy_slash_Step_0_gml_49_0"), stringsetloc("Noelle's mom?", "obj_town_church_rudy_slash_Step_0_gml_50_0"), stringset("")];

	if (scr_flag_get(1709) == 0) {
		scr_flag_set(1709, 1);
		c_speaker("rudy");
		c_msgsetloc(0, "\\E5* (cough^1, cough)/%", "obj_town_church_rudy_slash_Step_0_gml_55_0");
		c_talk();
		c_customfunc(function() {
			snd_play(snd_rudycough);

			with (rudy_npc) {
				sprite_index = spr_rudy_festival_ladder_cough;
				image_speed = 0;
				scr_shakeobj();
				scr_lerpvar("image_index", 0, 2, 8);
				scr_delay_var("image_index", 0, 12);
			}
		});
		c_wait_talk();
		c_wait(15);
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
		c_var_instance(rudy_npc, "image_index", 0);
		c_speaker("rudy");
		c_msgsetloc(0, "\\E7* Hey ho^1, mistletoe^1! How's it going with your...?/", "obj_town_church_rudy_slash_Step_0_gml_81_0");
		c_facenext("noelle", 22);
		c_msgnextloc("\\EM* FINE^1, Dad!/", "obj_town_church_rudy_slash_Step_0_gml_83_0");
		c_msgnextloc("\\E4* ..^1. it's..^1. really nice you got better for the Festival./", "obj_town_church_rudy_slash_Step_0_gml_84_0");
		c_facenext("rudy", "3");
		c_msgnextloc("\\E3* Wouldn't miss it for the world^1. Did you need something?/", "obj_town_church_rudy_slash_Step_0_gml_86_0");
	} else {
		c_speaker("rudy");
		c_msgsetloc(0, "\\E2* Hey^1, don't mind me^1, sugarplum^1! You got friends!/", "obj_town_church_rudy_slash_Step_0_gml_103_0");
		c_msgnextloc("\\E7* Me^1, I'll be making it happen up here!/", "obj_town_church_rudy_slash_Step_0_gml_104_0");
	}

	c_msgnext("\\C3");
	c_customfunc(function() {
		d_make();
	});
	c_waitcustom();
}

if (con == 15 && global.choice != -1) {
	con = 90;
	customcon = 0;
	k_d(3);
	c_waitcustom_end();

	if (global.choice == 0) {
		c_speaker("noelle");
		c_msgsetloc(0, "\\E0* Putting up lights for when they crown the royalty?/", "obj_town_church_rudy_slash_Step_0_gml_110_0");
		c_facenext("rudy", "2");
		c_msgnextloc("\\E2* Yep^1! The Festival's not the Festival.../", "obj_town_church_rudy_slash_Step_0_gml_112_0");
		c_msgnextloc("\\E3* If it doesn't have my kickass lighting^1, right?/", "obj_town_church_rudy_slash_Step_0_gml_113_0");
		c_msgnextloc("\\E7* Hahaha!/%", "obj_town_church_rudy_slash_Step_0_gml_114_0");
		c_talk_wait();
		c_customfunc(function() {
			snd_play(snd_rudycough);

			with (rudy_npc) {
				sprite_index = spr_rudy_festival_ladder_cough;
				image_speed = 0;
				scr_shakeobj();
				scr_lerpvar("image_index", 0, 2, 8);
				scr_delay_var("image_index", 0, 12);
			}
		});
		c_sel(no);
		c_emote("!", 30);
		c_wait(30);
		c_speaker("noelle");
		c_msgsetloc(0, "\\E2* D..^1. dad^1! Do you need any help?/%", "obj_town_church_rudy_slash_Step_0_gml_139_0");
		c_talk_wait();
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
		c_var_instance(rudy_npc, "image_index", 0);
		c_speaker("rudy");
		c_msgsetloc(0, "\\E4* (No^1, no...)/", "obj_town_church_rudy_slash_Step_0_gml_146_0");
		c_msgnextloc("\\E1* (Tonight^1, when you walk back with that girl...)/", "obj_town_church_rudy_slash_Step_0_gml_147_0");
		c_msgnextloc("\\E2* (I'm gonna make it look perfect for you^1, OK^1? All lit up!)/", "obj_town_church_rudy_slash_Step_0_gml_148_0");
		c_facenext("noelle", 4);
		c_msgnextloc("\\E4* (It..^1. it's not that important^1, dad!)/", "obj_town_church_rudy_slash_Step_0_gml_150_0");
		c_facenext("rudy", 4);
		c_msgnextloc("\\E4* (Heh^1, don't worry about me^1, sugarplum!)/", "obj_town_church_rudy_slash_Step_0_gml_152_0");
		c_msgnextloc("\\E0* (What good's a father if he can't help out his little girl?)/", "obj_town_church_rudy_slash_Step_0_gml_153_0");
		c_facenext("noelle", 9);
		c_msgnextloc("\\E9* (..^1. just be careful^1, okay?)/%", "obj_town_church_rudy_slash_Step_0_gml_155_0");
		c_talk();
		c_wait_box(1);
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder);
		c_var_instance(rudy_npc, "image_index", 0);
		c_wait_box(2);
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
		c_var_instance(rudy_npc, "image_index", 0);
		c_wait_box(6);
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder);
		c_var_instance(rudy_npc, "image_index", 0);
		c_wait_box(7);
		c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
		c_var_instance(rudy_npc, "image_index", 0);
		c_wait_talk();
	} else if (global.choice == 2) {
		if (scr_flag_get(1388) == 0) {
			scr_flag_set(1388, 1);
			var small_text = stringsetloc("Dad!!", "obj_town_church_rudy_slash_Step_0_gml_181_0");
			var sf = {
				x: 500,
				y: 235
			};

			if (global.lang == "ja") {
				sf = {
					x: 460,
					y: 235
				};
			}

			scr_smallface(0, "noelle", 8, sf.x, sf.y, small_text);
			c_speaker("noelle");
			c_msgsetloc(0, "\\E3* (Just so you know^1, Dad..^1. I brought Susie over yesterday.)/", "obj_town_church_rudy_slash_Step_0_gml_185_0");
			c_msgnextloc("\\E9* (And I..^1. I made her play the guitar^1. Mom saw^1, and...)/", "obj_town_church_rudy_slash_Step_0_gml_186_0");
			c_facenext("rudy", "0");
			c_msgnextloc("\\E0* (I know^1, mistletoe^1. She told me.)/", "obj_town_church_rudy_slash_Step_0_gml_188_0");
			c_msgnextloc("\\E3* (So I gave her my special sweet talk^1. Hoping she'd get it.)/", "obj_town_church_rudy_slash_Step_0_gml_189_0");
			c_msgnextloc("\\E4* (..^1. only kinda worked^1. But she's not gonna hassle you anyway.)/", "obj_town_church_rudy_slash_Step_0_gml_190_0");
			c_msgnextloc("\\E5* (She's down south of town now..^1. investigating.)/", "obj_town_church_rudy_slash_Step_0_gml_191_0");
			c_msgnextloc("\\E1* (She said she'll be back to crown King and Queen...)/", "obj_town_church_rudy_slash_Step_0_gml_192_0");
			c_msgnextloc("\\E7* (Or^1, MAYBE it'll be two Queens this year?)\\f0/%", "obj_town_church_rudy_slash_Step_0_gml_193_0");
			c_talk();
			c_wait_box(1);
			c_sel(no);
			c_autowalk(0);
			c_sprite(spr_noelle_head_down);
			c_imageindex(1);
			c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
			c_var_instance(rudy_npc, "image_index", 0);
			c_wait_box(3);
			c_sel(no);
			c_facing("u");
			c_halt();
			c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder);
			c_var_instance(rudy_npc, "image_index", 0);
			c_wait_box(4);
			c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
			c_var_instance(rudy_npc, "image_index", 0);
			c_wait_box(5);
			c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder);
			c_var_instance(rudy_npc, "image_index", 0);
			c_wait_box(8);
			c_var_instance(rudy_npc, "sprite_index", spr_rudy_festival_ladder_turn);
			c_var_instance(rudy_npc, "image_index", 0);
			c_wait_talk();
		} else {
			var small_text = stringsetloc("Look who's\ntalking!?", "obj_town_church_rudy_slash_Step_0_gml_228_0");
			var sf = {
				x: 460,
				y: 226
			};

			if (global.lang == "ja") {
				sf = {
					x: 460,
					y: 235
				};
			}

			scr_smallface(0, "noelle", 8, sf.x, sf.y, small_text);
			c_speaker("rudy");
			c_msgsetloc(0, "\\E2* (I'm not just setting up^1, sugarplum^1. I'm lookout.)/", "obj_town_church_rudy_slash_Step_0_gml_232_0");
			c_msgnextloc("\\E3* (If your mom comes by^1, I'll ring ringle^1. Holiday Hotline^1, right?)/", "obj_town_church_rudy_slash_Step_0_gml_233_0");
			c_facenext("noelle", "4");
			c_msgnextloc("\\E4* (Thanks^1, Dad^1. You're^1, um..^1. the jingle-best.)/", "obj_town_church_rudy_slash_Step_0_gml_235_0");
			c_facenext("rudy", "3");
			c_msgnextloc("\\E3* (Heh. Lame one^1, but thanks^1, honey.)\\f0/%", "obj_town_church_rudy_slash_Step_0_gml_237_0");
			c_talk_wait();
		}
	}

	c_waitcustom();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("rudy");
	msgsetloc(0, "\\E5* .../", "obj_town_church_rudy_slash_Step_0_gml_253_0");
	scr_anyface_next("susie", "Z");
	msgnextloc("\\EZ* Hey dude..^1. you okay?/", "obj_town_church_rudy_slash_Step_0_gml_255_0");
	msgnextloc("\\EN* Shouldn't you be at the King and Queen thing?/", "obj_town_church_rudy_slash_Step_0_gml_256_0");
	scr_anyface_next("rudy", "4");
	msgnextloc("\\E4* Me^1? Ha..^1. no^1, I.../", "obj_town_church_rudy_slash_Step_0_gml_258_0");
	msgnextloc("\\E3* I..^1. I still got some lights to finish..^1. up here./", "obj_town_church_rudy_slash_Step_0_gml_259_0");
	scr_anyface_next("susie", "D");
	msgnextloc("\\ED* ..^1. you sure^1, man?/", "obj_town_church_rudy_slash_Step_0_gml_261_0");
	scr_anyface_next("rudy", "5");
	msgnextloc("\\E5* Susie^1, it's better you learn..^1. sooner than later.../", "obj_town_church_rudy_slash_Step_0_gml_263_0");
	msgnextloc("\\E2* Holidays..^1. are always full of surprises./%", "obj_town_church_rudy_slash_Step_0_gml_264_0");
	d_make();
}

if (con == 35 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("susie");
	msgsetloc(0, "\\EC* Uhhh..^1. good surprises?/", "obj_town_church_rudy_slash_Step_0_gml_274_0");
	scr_anyface_next("rudy", "7");
	msgnextloc("\\E7* ..^1. depends..^1. on which Holiday^1. Ha..^1. ha!/%", "obj_town_church_rudy_slash_Step_0_gml_276_0");
	d_make();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_pannable(1);
	c_panobj(kr_actor, 15);
	c_wait(20);
	c_pannable(0);
	c_sel(kr);
	c_facing("d");
	c_customfunc(function() {
		with (rudy_npc) {
			sprite_index = spr_rudy_festival_ladder;
			image_speed = 0.1;
		}
	});
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
}

if (rudy_no_lights != -4) {
	rudy_no_lights.sprite_index = asset_get_index(sprite_get_name(rudy_npc.sprite_index) + "_no_lights");
	rudy_no_lights.image_index = rudy_npc.image_index;
	rudy_no_lights.x = rudy_npc.x;
	rudy_no_lights.y = rudy_npc.y;
}
