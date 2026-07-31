if (remove_shine) {
	remove_shine = false;

	if (shine != -4) {
		with (shine)
			instance_destroy();
	}
}

if (con < 0)
	exit;

if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Wonder if Susie'll need'n some pine fragrance for her shindig?/", "obj_npc_castle_cliff_slash_Step_0_gml_22_0");
	msgnextloc("* Y'know^1, somethin' to mask'n that earthy smell./%", "obj_npc_castle_cliff_slash_Step_0_gml_23_0");
	var d = d_make();
	d.side = 0;
}

if (con == 15 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* My nostrils^1, which many are mistak'n for my eyes^1, know just what'n'll help ya./%", "obj_npc_castle_cliff_slash_Step_0_gml_34_0");
	var d = d_make();
	d.side = 0;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Yes'n^1, that small tree's composed of my finest pinest./", "obj_npc_castle_cliff_slash_Step_0_gml_47_0");
	msgnextloc("* Stick'm in your clothes'n pockets^1, that holiday gal'll make ya her holiday pal./%", "obj_npc_castle_cliff_slash_Step_0_gml_48_0");
	var d = d_make();
	d.side = 0;
}

if (con == 25 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* Mr. Society has become a lone rancher up on the cliff./", "obj_npc_castle_cliff_slash_Step_0_gml_60_0");
	msgnextloc("* I'm hoping if he spies this bit o' farmland^1, he'll come back and visit.../%", "obj_npc_castle_cliff_slash_Step_0_gml_61_0");
	var d = d_make();
	d.side = 0;
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 32;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg[0] = stringsetloc("#Finest pinest", "obj_npc_castle_cliff_slash_Step_0_gml_77_0");
	global.choicemsg[1] = stringsetloc("#Fipis pipis", "obj_npc_castle_cliff_slash_Step_0_gml_78_0");
	global.choicemsg[2] = stringset("");
	global.choicemsg[3] = stringset("");
	scr_speaker("no_name");
	msgsetloc(0, "* (A blue hole^1. What could it contain?)/", "obj_npc_castle_cliff_slash_Step_0_gml_83_0");
	msgnext("\\C2 ");
	var d = d_make();
	d.side = 0;
}

if (con == 32 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* (It could possibly contain that.)/%", "obj_npc_castle_cliff_slash_Step_0_gml_99_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* (It definitely didn't contain that.)/%", "obj_npc_castle_cliff_slash_Step_0_gml_103_0");
	}

	var d = d_make();
	d.side = 0;
}

if (con == 100 && !d_ex()) {
	con = -1;
	npc_animate = false;
	global.interact = 0;

	with (_elegance_npc) {
		image_speed = 0;
		image_index = 0;
	}
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (obj_writer.halt >= 1) {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}
		} else {
			with (npc_animate_target)
				image_speed = 0.2;
		}
	}
}
