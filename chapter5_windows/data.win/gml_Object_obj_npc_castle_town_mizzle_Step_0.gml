if (_mizzle_hover) {
	_mizzle_siner += 0.1;
	_mizzle_marker.y = _mizzle_marker.ystart + (sin(_mizzle_siner) * 8);
}

if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* .../%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_19_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 32;
	global.interact = 1;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _mizzle_marker;
	scr_speaker("no_name");
	msgsetloc(0, "* Oh^1, a REAL knight^1? For sooth^1? Could you regale me of something^1? Anything?/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_34_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 32 && !d_ex()) {
	con = 34;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _rudinn_ranger_marker;
	scr_speaker("no_name");
	msgsetloc(0, "* Look^1, boss^1! I'm swimming in both Popu and Larity!/", "obj_npc_castle_town_mizzle_slash_Step_0_gml_48_0");
	msgnextloc("* All my hard work is finally paying off!/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_49_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 34 && !d_ex()) {
	con = 35;
	_mizzle_hover = false;

	with (_rudinn_marker) {
		sprite_index = spr_diamond_overworld_mad;
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		sprite_index = spr_holywater_surprised;
		scr_shakeobj();
	}

	with (_rudinn_ranger_marker) {
		sprite_index = spr_diamond_knight_hurt;
		scr_shakeobj();
	}

	scr_speaker("no_name");
	msgsetloc(0, "* Are you serious!^1? Your \"hard\" \"work\"!?/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_82_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 35 && !d_ex()) {
	con = 36;

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_marker) {
		sprite_index = spr_diamond_overworld_mad;
		image_speed = 0;
		image_index = 1;
	}

	scr_speaker("no_name");
	msgsetloc(0, "* All YOU did was start at a slightly higher level than me!!/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_101_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 36 && !d_ex()) {
	con = 37;

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_marker) {
		sprite_index = spr_diamond_overworld_mad;
		image_speed = 0;
		image_index = 0;
	}

	scr_speaker("no_name");
	msgsetloc(0, "* Hey^1, lady^1! Listen^1! This guy can only do a stupid knife throwing attack!!/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_119_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 37 && !d_ex()) {
	con = 38;
	_mizzle_hover = true;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _mizzle_marker;

	with (_mizzle_marker)
		sprite_index = spr_holywater_alarm_pink;

	with (_rudinn_ranger_marker)
		sprite_index = spr_daimond_knight_idle;

	scr_speaker("no_name");
	msgsetloc(0, "* Wow^1, you can throw knives^1? How resplended.../%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_147_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 38 && !d_ex()) {
	con = 40;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _rudinn_ranger_marker;
	scr_speaker("no_name");
	msgsetloc(0, "* Rudinn..^1. I thought you were next to me because you were my friend./", "obj_npc_castle_town_mizzle_slash_Step_0_gml_161_0");
	msgnextloc("* It's not my fault I'm inherently better than you in every way./", "obj_npc_castle_town_mizzle_slash_Step_0_gml_162_0");
	msgnextloc("* If you're jealous..^1. try getting your palette swapped./%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_163_0");
	var d = d_make();
	d.stay = 5;
	d.side = 0;
}

if (con == 40 && !d_ex()) {
	con = 42;
	npc_animate = false;
	npc_animate_target = -4;

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_marker) {
		sprite_index = spr_diamond_overworld_mad;
		image_speed = 0;
		image_index = 0;
	}

	scr_speaker("no_name");
	msgsetloc(0, "* H-HA^1! Like I need to resort to something like THAT!/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_184_0");
	var d = d_make();
	d.side = 0;
}

if (con == 42 && !d_ex()) {
	con = 44;
	scr_delay_var("con", 46, 30);

	with (_rudinn_marker) {
		scr_flip("x");
		scr_delay_var("image_speed", 0.2, 15);
		scr_script_delayed(scr_lerpvar, 15, "x", x, camerax() + view_wport[0] + 80, 15);
	}
}

if (con == 46) {
	con = 100;

	if (scr_flag_get(1857) == 0)
		scr_flag_set(1857, 1);

	refresh();
}

if (con == 80 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _mizzle_marker;

	if (times_talked == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* You can really..^1. throw things?/", "obj_npc_castle_town_mizzle_slash_Step_0_gml_230_0");
		msgnextloc("* Where I hail from^1, most people don't even have arms^1. Haha./%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_231_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* I've heard people can even throw parties^1. But how^1? Isn't that 3 heroes?/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_235_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 90 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}

	npc_animate = true;
	npc_animate_target = _rudinn_ranger_marker;

	if (times_talked == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Haha^1! I love throwing^1! One crazy night^1, I cut loose and even threw a \"b-a-l-l\".../%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_255_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* It was..^1. yay big^1. (Big enough that when I threw it everyone said yay)/%", "obj_npc_castle_town_mizzle_slash_Step_0_gml_259_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;
	npc_animate = false;
	npc_animate_target = -4;

	with (_rudinn_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_rudinn_ranger_marker) {
		image_speed = 0;
		image_index = 0;
	}

	with (_mizzle_marker) {
		image_speed = 0;
		image_index = 0;
	}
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
