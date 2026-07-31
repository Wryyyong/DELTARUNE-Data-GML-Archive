if (!init) {
	init = 1;

	if (global.plot >= 400) {
		with (obj_doorAny) {
			if (doorRoom == room_dw_fcastle_entrance)
				doorFadeMusic = 1;
		}
	}
}

if (con == 0) {
	with (obj_trigger) {
		if (extflag == "cutscene" && place_meeting(x, y, obj_mainchara)) {
			other.con = 1;
			global.interact = 1;
		}
	}
}

if (con == 1) {
	scr_tempsave();
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	scr_miniface_init_flowers();
	kr_pos1 = findspriteinfo(spr_debug_krmarker, "CUTSCENE_POSITIONS", c_white);
	su_pos1 = findspriteinfo(spr_debug_sumarker, "CUTSCENE_POSITIONS", c_white);
	ra_pos1 = findspriteinfo(spr_debug_ramarker, "CUTSCENE_POSITIONS", c_white);
	dagger_pos = findspriteinfo(spr_aqua_walk_down, "CUTSCENE_POSITIONS", c_red);
	dagger_pos2 = findspriteinfo(spr_aqua_walk_down, "CUTSCENE_POSITIONS", c_yellow);
	seth_pos1 = findspriteinfo(spr_seth_battle, "CUTSCENE_POSITIONS", c_white);
	aqua_pos1 = findspriteinfo(spr_aqua_walk_down, "CUTSCENE_POSITIONS", c_white);
	cam_pos1 = findspriteinfo(spr_debug_cameraregionpreview, "CUTSCENE_CAMERAS", c_white);
	seth_marker = scr_dark_marker_fancy(seth_pos1.x, seth_pos1.y, spr_seth_exasperated);
	seth_marker.depth = 40000;
	aqua_marker = scr_dark_marker_fancy(aqua_pos1.x, aqua_pos1.y, spr_aqua_walk_up);
	aqua_marker.depth = 40000;
	seth_marker.y += 6;
	seth_marker.image_speed = 0.1;
	c_pannable(true);
	var _panlength = 60;
	c_pan_fancy(cam_pos1.x, cam_pos1.y, _panlength, {
		doround: true,

		func: function(arg0, arg1, arg2, arg3, arg4) {
			var _eased = ease_inout_quart(arg3, 0, 1, arg4);
			var newx = lerp(arg0.x, arg1, _eased);
			var newy = lerp(arg0.y, arg2, _eased);
			return {
				x: newx,
				y: newy
			};
		}
	});
	c_wait(_panlength);
	c_msgside("top");

	if (global.tempflag[tempflag_index] < 1) {
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Huff..^1. puff..^1. I think we ~2lost them!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_78_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_walk_up);
		c_var_instance(seth_marker, "image_index", 0);
		c_var_instance(seth_marker, "image_speed", 0);
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* The Castle's just up here..^1.~2but^1, how are we supposed to~2get up?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_87_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_spin);
		c_var_instance(aqua_marker, "image_index", 0);
		c_var_instance(aqua_marker, "image_speed", 0.25);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Uuu^1, I know^1! We could use the~2Petal Feather to jump up!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_96_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_surprised);
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* ..^1. huh?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_104_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_gimme_left);
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Aqua^1, that's actually a great~2idea^1! Give it here!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_111_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_pose_r);
		c_var_instance(aqua_marker, "image_index", 0);
		c_var_instance(aqua_marker, "image_speed", 0.25);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Uuu^1, okay!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_119_0");
		c_talk_wait();
		c_wait(30);
		c_var_instance(aqua_marker, "sprite_index", spr_aqua_confused);
		c_var_instance(aqua_marker, "image_index", 1);
		c_var_instance(aqua_marker, "image_speed", 0);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* ..^1. how do I give you~2something I don't have?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_129_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_panic);
		c_shaketarget(seth_marker);
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* What do you mean you don't~2have it?!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_138_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_cool_pose_r);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Some friends are keeping it~2safe^1, as a prize!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_145_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_nervous);
		c_var_instance(seth_marker, "image_index", 0);
		c_var_instance(seth_marker, "image_speed", 0.125);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* ..^1. friends?/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_156_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_aqua_walk_down);
		c_sel(kr);
		c_setxy(kr_pos1.x, kr_pos1.y + 200);
		c_walkdirect(kr_pos1.x, kr_pos1.y, 60);
		c_wait(5);
		c_var_instance(seth_marker, "sprite_index", spr_seth_panic);
		c_shaketarget(seth_marker);
		c_var_instance(seth_marker, "image_index", 0);
		c_var_instance(seth_marker, "image_speed", 0);
		c_sel(su);
		c_setxy(su_pos1.x, su_pos1.y + 200);
		c_walkdirect(su_pos1.x, su_pos1.y, 60);
		c_wait(8);
		c_sel(ra);
		c_setxy(ra_pos1.x, ra_pos1.y + 200);
		c_walkdirect(ra_pos1.x, ra_pos1.y, 60);
		c_wait(60);
		c_mus2("free");
		c_customfunc(scr_musicer, "meeting_flower.ogg");
		c_var_instance(aqua_marker, "sprite_index", spr_aqua_wave);
		c_var_instance(aqua_marker, "image_index", 0);
		c_var_instance(aqua_marker, "image_speed", 0.25);
		c_msgstay(3);
		c_speaker("ralsei");
		c_msgsetloc(0, "\\EH* Hi^1, my friend Aqua!/%", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_185_0");
		c_talk_wait();
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Hi^1, friends!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_195_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_aqua_walk_right);
		c_var_instance(aqua_marker, "image_index", 0);
		c_var_instance(aqua_marker, "image_speed", 0);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* There^1! Those humans we want~2to stop./%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_204_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_cool_pose_r);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* They are sometimes called~2\"friends.\"/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_211_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_upset);
		c_msgstay(3);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Those..^1. those are our~2ENEMIES^1! Now we're TRAPPED!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_218_0");
		c_talk_wait();
		c_var_instance(aqua_marker, "sprite_index", spr_aqua_confused);
		c_var_instance(aqua_marker, "image_index", 1);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Huh^1? Enemies^1? Friends^1? Can't~2they be both?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_226_0");
		c_talk_wait();
		c_var_instance(seth_marker, "sprite_index", spr_seth_exasperated);
		c_speaker("seth");
		c_msgsetsubloc(0, "~1* Aqua..^1. Aqua^1, listen./", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_232_0");
		c_msgnextsubloc("~1* A FRIEND..^1. is someone..^1. you~2LIKE..^1. to SEE./", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_233_0");
		c_msgnextsubloc("~1* An ENEMY is someone you STAB~2with a KNIFE!!/%", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_234_0");
		c_msgcmd("var", seth_marker, "sprite_index", 90);
		c_msgcmd("shaketarget", seth_marker);
		c_talk_wait();
		c_wait(30);
		c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_unamused_r);
		c_msgstay(3);
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Uuu^1, I don't get it^1, is there~2a difference?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_244_0");
		c_talk_wait();
		global.msc = -99;
		global.choice = -1;
		global.choicemsg[0] = stringsetloc("#No#Difference", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_250_0");
		global.choicemsg[1] = stringsetloc("#Very#Difference", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_251_0");
		global.choicemsg[2] = stringset("");
		global.choicemsg[3] = stringset("");
		c_speaker("none");
		c_msgset(0, "\\C2");
		c_customfunc(make_choice, 0);
		c_waitcustom();
		con = 2;
	} else {
		con = 2.5;
	}
}

if (con == 2 && customcon == 1 && global.choice != -1) {
	customcon = 0;
	c_waitcustom_end();
	k_d(3);
	c_var_instance(aqua_marker, "sprite_index", spr_enemy_aqua_spin);
	c_var_instance(aqua_marker, "image_index", 0);
	c_var_instance(aqua_marker, "image_speed", 0.25);
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* Oh^1, okay!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_278_0");
	c_talk_wait();
	c_mus2("free");
	c_mus2("initloop", "wind_highplace.ogg", 0);
	c_mus2("volume", 0, 1);
	c_var_instance(aqua_marker, "sprite_index", spr_aqua_laugh);
	c_var_instance(seth_marker, "sprite_index", spr_seth_panic);
	c_var_instance(aqua_marker, "image_index", 0);
	c_var_instance(aqua_marker, "image_speed", 0.16666666666666666);
	c_customfunc(blades_top);
	c_wait(25);
	c_sel_sprite(su, 1027);
	c_customfunc(blades_left);
	c_wait(10);
	c_sel_sprite(ra, 1449);
	c_customfunc(blades_right);
	c_wait(20);

	if (global.choice == 0) {
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Then^1, let's play friendship~2game^1! Uee hee hee!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_309_0");
		c_talk_wait();
	}

	if (global.choice == 1) {
		c_speaker("aqua");
		c_msgsetsubloc(0, "~1* Then^1, this time^1, I'll stab~2you with my eye closed!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_315_0");
		c_talk_wait();
	}

	con = 3;
	c_waitcustom();
}

if (con == 2.5) {
	c_sel(kr);
	c_setxy(kr_pos1.x, kr_pos1.y + 200);
	c_walkdirect(kr_pos1.x, kr_pos1.y, 60);
	c_wait(5);
	c_var_instance(seth_marker, "sprite_index", spr_seth_panic);
	c_shaketarget(seth_marker);
	c_var_instance(seth_marker, "image_index", 0);
	c_var_instance(seth_marker, "image_speed", 0);
	c_var_instance(aqua_marker, "sprite_index", spr_aqua_wave);
	c_var_instance(aqua_marker, "image_speed", 0.25);
	c_sel(su);
	c_setxy(su_pos1.x, su_pos1.y + 200);
	c_walkdirect(su_pos1.x, su_pos1.y, 60);
	c_wait(8);
	c_sel(ra);
	c_setxy(ra_pos1.x, ra_pos1.y + 200);
	c_walkdirect(ra_pos1.x, ra_pos1.y, 60);
	c_wait(60);
	c_var_instance(aqua_marker, "sprite_index", spr_aqua_laugh);
	c_var_instance(seth_marker, "sprite_index", spr_seth_panic);
	c_var_instance(aqua_marker, "image_index", 0);
	c_var_instance(aqua_marker, "image_speed", 0.16666666666666666);
	c_mus2("free");
	c_mus2("initloop", "wind_highplace.ogg", 0);
	c_mus2("volume", 0, 1);
	c_customfunc(blades_top);
	c_wait(25);
	c_sel_sprite(su, 1027);
	c_customfunc(blades_left);
	c_wait(10);
	c_sel_sprite(ra, 1449);
	c_customfunc(blades_right);
	c_wait(20);
	c_mus2("free");
	c_mus2("initloop", "wind_highplace.ogg", 0);
	c_mus2("volume", 0, 0);
	con = 3;
	c_waitcustom();
}

if (con == 3 && customcon == 1) {
	if (timer == 0) {
		seth_marker.depth = 0;
		aqua_marker.depth = 0;
		obj_mainchara.x = kr_actor.x;
		obj_mainchara.y = kr_actor.y;

		with (obj_caterpillarchara) {
			if (name == "susie") {
				x = other.su_actor.x;
				y = other.su_actor.y;
				scr_caterpillar_interpolate();
			}

			if (name == "ralsei") {
				x = other.ra_actor.x;
				y = other.ra_actor.y;
				scr_caterpillar_interpolate();
			}
		}

		scr_battle(223, 3, seth_marker, aqua_marker, 0);
		global.tempflag[tempflag_index]++;

		with (seth_marker)
			scr_delay_var("visible", 0, 24);

		with (aqua_marker)
			scr_delay_var("visible", 0, 24);

		if (scr_debug())
			show_debug_message_concat("aquaseth already fought count: ", global.tempflag[tempflag_index]);
	}

	if (!battlesetup && i_ex(obj_battlecontroller)) {
		with (obj_actor)
			visible = false;

		battlesetup = true;

		for (var i = 0; i < array_length(knives); i++) {
			with (knives[i])
				instance_destroy();
		}
	}

	timer++;

	if (timer > 45 && !i_ex(obj_battlecontroller)) {
		timer = 0;
		con = 3.1;
	}
}

if (con == 3.1) {
	if (!i_ex(obj_endbattle)) {
		with (obj_actor)
			visible = true;

		obj_mainchara.visible = false;
		customcon = 0;
		c_waitcustom_end();
		con = 4;
	}
}

if (con == 4 && customcon == 0) {
	c_sel_facing(ra, "u");
	c_sel_facing(su, "u");
	c_sel_facing(kr, "u");
	c_wait(10);
	c_sel_facing(ra, "l");
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EE* Looks like we can climb up to the Castle now.../", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_437_0");
	c_facenext("susie", "2");
	c_msgnextloc("\\E2* Yeah..^1. Kris^1, c'mon!/%", "obj_dw_cliff_sethaqua_battle_slash_Step_0_gml_439_0");
	c_sel(su);
	c_msgcmd("facing", "r");
	c_talk_wait();
	c_panobj(1200, 30);
	c_wait(30);
	c_pannable(false);
	c_sel_facing(kr, "d");
	c_actortocaterpillar();
	c_actortokris();
	c_terminatekillactors();
	con = 5;
}

if (con == 5) {
	if (!i_ex(obj_cutscene_master)) {
		show_debug_message_concat("cutscene script over, returning control");

		if (plot_check_on)
			global.plot = plot_on_completion;

		global.flag[1810] = 1;
		global.interact = 0;

		with (obj_caterpillarchara)
			visible = true;

		con = 999;
	} else {
		with (obj_caterpillarchara)
			visible = false;
	}
}
