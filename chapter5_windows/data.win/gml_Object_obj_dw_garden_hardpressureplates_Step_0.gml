if (!init)
	init = 1;

if (con == 0) {
	if (global.plot < 259 && scr_trigcheck("cut1"))
		con = 3;

	if (scr_flag_get(1433) == 0 && scr_trigcheck("cut3"))
		con = 3.5;

	if (global.plot == 265 && scr_trigcheck("cut2")) {
		with (obj_ch5_DW05)
			con = 7;

		con = 999;
	}

	var _countingdown = false;

	with (obj_glowtile_puzzle_new) {
		if (flag_on_completion == 1432 && puzzle_phase == (puzzle_win_phase - 1))
			_countingdown = true;
	}

	if (_countingdown)
		timer--;
	else
		timer = 60;

	if (timer <= 0) {
		with (obj_glowtile_puzzle_new)
			override_pan = true;

		show_debug_message_concat("Puzzle failed at impossible point");
		global.interact = 1;

		with (obj_marker_z) {
			with (mycaterpillar) {
				visible = true;
				image_alpha = 1;
				x = other.x;
				y = other.y;
				fun = 1;
				sprite_index = rsprite;
			}

			visible = false;
		}

		con = 2;
	}
}

if (con == 2) {
	var _visible = true;

	with (obj_caterpillarchara) {
		if (image_alpha != 1 || visible == false)
			_visible = false;
	}

	if (_visible) {
		with (obj_ch5_DW05)
			con = 0;

		con = 999;
	}
}

if (con == 3) {
	global.interact = 1;
	con = 4;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(campos1.x, campos1.y, 30);
	var _krpos_blu = findspriteinfo(spr_debug_krmarker, undefined, c_blue);
	var _supos_blu = findspriteinfo(spr_debug_sumarker, undefined, c_blue);
	var _rapos_blu = findspriteinfo(spr_debug_ramarker, undefined, c_blue);
	c_sel(kr);
	c_walkdirect(_krpos_blu.x, _krpos_blu.y, 30);
	c_sel(su);
	c_walkdirect(_supos_blu.x, _supos_blu.y, 30);
	c_sel(ra);
	c_walkdirect(_rapos_blu.x, _rapos_blu.y, 30);
	c_wait(31);
	c_sel(kr);
	c_facing("d");
	c_sel(su);
	c_facing("d");
	c_sel(ra);
	c_facing("d");
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E0* Look^1! It's like the puzzle from our first adventure!/", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_111_0");
	c_msgnextloc("\\E1* The one where everyone has to step on the switches.../", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_112_0");
	c_facenext("susie", "D");
	c_msgnextloc("\\ED* ..^1. yeah^1. The one you^1, uh^1, needed me to help solve^1, right...?/%", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_114_0");
	c_talk();
	c_wait_box(3);
	c_sel(su);
	c_sprite(spr_susie_down_head_tilted);
	c_wait_talk();
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E1* Right^1. We could only solve it as the three of us together.../%", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_123_0");
	c_talk_wait();
	c_sel(su);
	c_sprite(spr_susie_pose);
	c_speaker("susie");
	c_msgsetloc(0, "\\E2* ..^1. so^1, hell are we waiting for^1? Let's do it./", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_131_0");
	c_msgnextloc("\\E9* I'll get the left^1, Ralsei^1, you get the right!/%", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_132_0");
	c_talk();
	c_wait_box(2);
	c_sprite(spr_susie_walk_down_dw);
	c_wait_talk();
	c_panobj(kr_actor, 30);
	c_wait(31);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 3.5) {
	global.interact = 1;
	con = 4;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_pannable(1);
	c_pan(campos2.x, campos2.y, 30);
	c_wait(31);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E3* Huh^1? Another one^1, already...?/", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_159_0");
	c_facenext("susie", "2");
	c_msgnextloc("\\E2* Long as there's three of us^1, it's no big deal!/%", "obj_dw_garden_hardpressureplates_slash_Step_0_gml_161_0");
	c_talk_wait();
	c_panobj(kr_actor, 30);
	c_wait(31);
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(scr_caterpillar_interpolate, "all");
	c_terminatekillactors();
	scr_flag_set(1433, 1);
}

if (con == 4 && !i_ex(obj_cutscene_master)) {
	scr_caterpillar_interpolate("all");
	global.interact = 0;
	obj_mainchara.cutscene = 0;
	global.plot = 259;
	con = 0;
}

if (con == 5) {
	global.interact = 1;
	var _visible = true;

	with (obj_caterpillarchara) {
		if (image_alpha != 1 || visible == false)
			_visible = false;
	}

	if (_visible)
		con = 5.5;
}

if (con == 5.5) {
	global.interact = 1;
	con = 4;
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_sel(su);
	c_facing("u");
	c_wait(30);
	c_customfunc(function() {
		scr_flag_set(1431, 1);
		scr_flag_set(7, 0);
	});
	c_sound_play(snd_locker);
	c_shake();
	c_wait(5);
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("r");
	c_sel(su);
	c_facing("r");
	c_wait(20);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}
