if (!secret_door) {
	if (scr_flag_get(1771) >= 2) {
		door_timer++;

		if (door_timer > 900 || scr_flag_get(1771) >= 4) {
			with (obj_dw_green_room_wall_fx) {
				if (image_xscale == 4) {
					if (scr_flag_get(1771) >= 4) {
						bg_speed_y = 44;
						other.secret_door = 1;
					}

					bg_speed_y = scr_approach(bg_speed_y, 0.5, 0.01);

					if (bg_speed_y == 0.5)
						other.secret_door = 1;
				}
			}
		}
	}
}

if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 12;
	npc_animate = true;
	npc_animate_target = _mike_s_npc;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Play a game", "obj_room_castle_tv_mike_slash_Step_0_gml_35_0"), stringsetloc("#Nothing", "obj_room_castle_tv_mike_slash_Step_0_gml_36_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* What do you want!?/", "obj_room_castle_tv_mike_slash_Step_0_gml_42_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 1;
}

if (con == 12 && global.choice != -1) {
	con = 100;

	if (global.choice == 0) {
		k_d(3);

		if (scr_flag_get(1773) == 0) {
			scr_flag_set(1773, 1);
			scr_speaker("no_name");
			msgsetloc(0, "* Oh^1, right^1! You want to play one of our MIKE MINIGAMES...!/", "obj_room_castle_tv_mike_slash_Step_0_gml_61_0");
			msgnextloc("* Well^1, get real^1! You know how much effort those were!?/", "obj_room_castle_tv_mike_slash_Step_0_gml_62_0");
			msgnextloc("* MONTHS^1! We spent months setting those up.../", "obj_room_castle_tv_mike_slash_Step_0_gml_63_0");
			msgnextloc("* Practicing emitting them as bullet patterns.../", "obj_room_castle_tv_mike_slash_Step_0_gml_64_0");
			msgnextloc("* Feeding the cats^1, training them..^1. getting bit.../", "obj_room_castle_tv_mike_slash_Step_0_gml_65_0");
			msgnextloc("* And for WHAT!^1? No one CARED!!/", "obj_room_castle_tv_mike_slash_Step_0_gml_66_0");
			msgnextloc("* Tenna didn't even get the PLATINUM^1! Only BRONZE!/", "obj_room_castle_tv_mike_slash_Step_0_gml_67_0");
			msgnextloc("* You had your chance to play them YESTERDAY using the code \\cY6453\\cW./", "obj_room_castle_tv_mike_slash_Step_0_gml_68_0");
			msgnextloc("* No one takes us seriously^1. No one!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_69_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* You had your chance to play them YESTERDAY using the code \\cY6453\\cW./", "obj_room_castle_tv_mike_slash_Step_0_gml_73_0");
			msgnextloc("* C'mon!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_74_0");
		}

		var d = d_make();
		d.side = 1;
	} else if (global.choice == 1) {
		k_d();
	}
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 22;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Call him#\"Pluey\"", "obj_room_castle_tv_mike_slash_Step_0_gml_97_0"), stringsetloc("#Don't", "obj_room_castle_tv_mike_slash_Step_0_gml_98_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* (Cat Mike.)/", "obj_room_castle_tv_mike_slash_Step_0_gml_104_0");

	if (scr_flag_get(1774) >= 2) {
		global.choicemsg[0] = stringsetloc("#Call him#\"Cat Mike\"", "obj_room_castle_tv_mike_slash_Step_0_gml_108_0");
		msgsetloc(0, "* (Pluey.)/", "obj_room_castle_tv_mike_slash_Step_0_gml_110_0");
	}

	msgnext("\\C2");
	var d = d_make();
	d.side = 1;
}

if (con == 22 && global.choice != -1) {
	con = 100;

	if (global.choice == 0) {
		k_d(3);

		if (scr_flag_get(1774) >= 2) {
			scr_flag_set(1774, 1);
			con = 24;
			scr_delay_var("con", 25, 60);
			snd_play(snd_shadowman_sax_long);
			_mike_m_npc.sprite_index = spr_mike_m_droop;
			_mike_m_npc.image_speed = 0;
			_mike_m_npc.image_index = 0;
			snd_play(snd_shadowman_sax_long);
		} else {
			scr_flag_set(1774, 2);
			con = 24;
			scr_delay_var("con", 25, 60);
			_mike_m_npc.sprite_index = spr_mike_m_bashful;
			_mike_m_npc.image_speed = 0;
			_mike_m_npc.image_index = 0;
			scr_lerp_instance_var(_mike_m_npc, "image_index", 0, 4, 12);
			scr_script_delayed(scr_lerp_instance_var, 16, _mike_m_npc, "image_index", 0, 4, 12);
			var sound = choose(7, 21, 45);
			snd_play(sound);
		}
	} else if (global.choice == 1) {
		k_d();
	}
}

if (con == 25 && !d_ex()) {
	con = 100;

	with (_mike_m_npc) {
		sprite_index = spr_mike_m;
		image_speed = 0.2;
	}
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 32;
	npc_animate = true;
	npc_animate_target = _mike_l_npc;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Greet him", "obj_room_castle_tv_mike_slash_Step_0_gml_188_0"), stringsetloc("#Don't", "obj_room_castle_tv_mike_slash_Step_0_gml_189_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* What's up./", "obj_room_castle_tv_mike_slash_Step_0_gml_195_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 1;
}

if (con == 32 && global.choice != -1) {
	con = 100;

	if (global.choice == 0) {
		k_d(3);

		if (scr_flag_get(1772) == 0)
			con = 50;
		else
			con = 60;
	} else if (global.choice == 1) {
		k_d();
	}
}

if (con == 50 && !d_ex()) {
	con = 51;
	alarm[0] = 30;
	global.interact = 1;
}

if (con == 51) {
	con = 100;
	cutscene_master = scr_cutscene_make();
	c_customfunc(function() {
		actor_count = 0;
		kr = 0;
		kr_actor = instance_create(obj_mainchara.x, obj_mainchara.y, obj_actor);
		scr_actor_setup(kr, kr_actor, "kris");
		kr_actor.sprite_index = obj_mainchara.sprite_index;
		kr_actor.depth = obj_mainchara.depth;

		with (obj_mainchara)
			visible = 0;
	});
	c_var_instance(id, "npc_animate", true);
	c_var_instance(id, "npc_animate_target", _mike_l_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* Uhh^1, hey^1. Nice to meet ya^1. It's me^1. Motormouth Plooby./%", "obj_room_castle_tv_mike_slash_Step_0_gml_263_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate_target", _mike_s_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* Listen^1, microphone head!/", "obj_room_castle_tv_mike_slash_Step_0_gml_271_0");
	c_msgnextloc("* We^1. Are^1. Mike^1. None of us are being called Pluey./", "obj_room_castle_tv_mike_slash_Step_0_gml_272_0");
	c_msgnextloc("* But especially not you./", "obj_room_castle_tv_mike_slash_Step_0_gml_273_0");
	c_msgnextloc("* And especially not^1, Plooby!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_274_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate_target", _mike_l_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* What about the cat guy^1. He likes it./%", "obj_room_castle_tv_mike_slash_Step_0_gml_281_0");
	c_talk_wait();
	c_var_instance(_mike_m_npc, "sprite_index", spr_mike_m_bashful);
	c_var_instance(_mike_m_npc, "image_speed", 0);
	c_var_instance(_mike_m_npc, "image_index", 0);
	c_var_lerp_to_instance(_mike_m_npc, "image_index", 4, 12);
	c_wait(16);
	c_var_instance(_mike_m_npc, "image_index", 0);
	c_var_lerp_to_instance(_mike_m_npc, "image_index", 4, 12);
	c_wait(16);
	c_var_instance(id, "npc_animate_target", _mike_s_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* It's not about what WE like^1, rubber brain^1! It's about what TENNA likes!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_298_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate_target", _mike_l_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* But there ain't no Tenna./%", "obj_room_castle_tv_mike_slash_Step_0_gml_304_0");
	c_talk_wait();
	c_wait(30);
	c_var_instance(id, "npc_animate_target", _mike_s_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* We don't^1, uh..^1. we.../", "obj_room_castle_tv_mike_slash_Step_0_gml_313_0");
	c_msgnextloc("* We don't know that^1! He could still come back^1! Any moment now!/", "obj_room_castle_tv_mike_slash_Step_0_gml_314_0");
	c_msgnextloc("* C'mon^1, can't you hear him asking for an antenna massage!?/", "obj_room_castle_tv_mike_slash_Step_0_gml_315_0");
	c_msgnextloc("* Tenna^1, we gotta get the next BOARD ready^1! Haha...!/", "obj_room_castle_tv_mike_slash_Step_0_gml_316_0");
	c_msgnextloc("* Love it when you listen to me^1, Tenna^1. Love it./%", "obj_room_castle_tv_mike_slash_Step_0_gml_317_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate_target", _mike_l_npc);
	c_speaker("no_name");
	c_msgsetloc(0, "* ..^1. I dunno about that^1, boss./%", "obj_room_castle_tv_mike_slash_Step_0_gml_324_0");
	c_talk_wait();
	c_var_instance(_mike_m_npc, "sprite_index", spr_mike_m);
	c_var_instance(_mike_m_npc, "image_speed", 0.2);
	c_customfunc(function() {
		scr_flag_set(1772, 1);
	});
	c_actortokris();
	c_terminatekillactors();
}

if (con == 60 && !d_ex()) {
	con = 61;
	npc_animate_target = _mike_l_npc;
	scr_speaker("no_name");
	msgsetloc(0, "* Mike to meet ya^1. Uhh.../", "obj_room_castle_tv_mike_slash_Step_0_gml_348_0");
	msgnextloc("* I'm Plue'd to make your acquaintance./%", "obj_room_castle_tv_mike_slash_Step_0_gml_349_0");
	var d = d_make();
	d.stay = 5;
}

if (con == 61 && !d_ex()) {
	con = 100;
	npc_animate_target = _mike_s_npc;
	scr_speaker("no_name");
	msgsetloc(0, "* YOU DON'T HAVE TO WORK PLUEY INTO IT!!!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_362_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	actor_count = 0;
	kr = 0;
	kr_actor = instance_create(obj_mainchara.x, obj_mainchara.y, obj_actor);
	scr_actor_setup(kr, kr_actor, "kris");
	kr_actor.sprite_index = obj_mainchara.sprite_index;
	kr_actor.depth = obj_mainchara.depth;

	with (obj_mainchara)
		visible = 0;

	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _mike_s_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* What!? You won that for YOUR room!?/", "obj_room_castle_tv_mike_slash_Step_0_gml_397_0");
	c_msgnextloc("* So..^1. so what?^1! It's not like YOU'RE using it!/", "obj_room_castle_tv_mike_slash_Step_0_gml_398_0");
	c_msgnextloc("* Yeah. We's needs it. To practice./", "obj_room_castle_tv_mike_slash_Step_0_gml_400_0");
	c_msgnextloc("* Exactly!^1! What they said!!/%", "obj_room_castle_tv_mike_slash_Step_0_gml_402_0");
	c_talk();
	c_wait_box(2);
	c_customfunc(function() {
		_mike_s_npc.image_speed = 0;
		_mike_s_npc.image_index = 0;
		npc_animate_target = _mike_l_npc;
	});
	c_wait_box(3);
	c_customfunc(function() {
		_mike_l_npc.image_speed = 0;
		_mike_l_npc.image_index = 0;
		npc_animate_target = _mike_s_npc;
	});
	c_wait_talk();
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	actor_count = 0;
	kr = 0;
	kr_actor = instance_create(obj_mainchara.x, obj_mainchara.y, obj_actor);
	scr_actor_setup(kr, kr_actor, "kris");
	kr_actor.sprite_index = obj_mainchara.sprite_index;
	kr_actor.depth = obj_mainchara.depth;

	with (obj_mainchara)
		visible = 0;

	c_customfunc(function() {
		npc_animate = true;
		npc_animate_target = _mike_l_npc;
	});
	c_speaker("no_name");
	c_msgsetloc(0, "* Why don't you show 'em how's it's done boss. Practice on it./", "obj_room_castle_tv_mike_slash_Step_0_gml_450_0");
	c_msgnextloc("* Uhh^1, ha ha..^1. I^1, uh^1, don't think I need to^1, show that./", "obj_room_castle_tv_mike_slash_Step_0_gml_452_0");
	c_msgnextloc("* Then how's is they's supposed to be a Mike^1, too?/", "obj_room_castle_tv_mike_slash_Step_0_gml_454_0");
	c_msgnextloc("* THEY'RE NOT..^1. just get rid of that stupid thing^1, will ya?! /%", "obj_room_castle_tv_mike_slash_Step_0_gml_456_0");
	c_talk();
	c_wait_box(1);
	c_customfunc(function() {
		_mike_l_npc.image_speed = 0;
		_mike_l_npc.image_index = 0;
		npc_animate_target = _mike_s_npc;
	});
	c_wait_box(2);
	c_customfunc(function() {
		_mike_s_npc.image_speed = 0;
		_mike_s_npc.image_index = 0;
		npc_animate_target = _mike_l_npc;
	});
	c_wait_box(3);
	c_customfunc(function() {
		_mike_l_npc.image_speed = 0;
		_mike_l_npc.image_index = 0;
		npc_animate_target = _mike_s_npc;
	});
	c_wait_talk();
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
	npc_animate = false;
	npc_animate_target = -4;
	_mike_s_npc.image_speed = 0;
	_mike_s_npc.image_index = 0;
	_mike_l_npc.image_speed = 0;
	_mike_l_npc.image_index = 0;
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (global.typer == 6) {
			if (obj_writer.halt >= 1) {
				with (npc_animate_target) {
					image_speed = 0;
					image_index = 0;
				}
			} else {
				with (npc_animate_target)
					image_speed = 0.2;
			}
		} else {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}
		}
	}
}
