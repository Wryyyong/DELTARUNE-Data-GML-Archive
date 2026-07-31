if (con < 0)
	exit;

if (con == 10 && !d_ex()) {
	con = 15;
	global.interact = 1;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#We would#like to try", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_14_0"), stringsetloc("#OK", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_15_0"), stringset(""), stringset("")];
	scr_speaker("jackenstein");
	msgsetloc(0, "* WELCOME FRAINDS :)/", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_21_0");
	msgnextloc("* JACK BAIKEING PUMKIN CAIKE TODAY/", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_22_0");
	msgnextloc("* SECRET INGREIDIANT: MY FAICE/", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_23_0");
	msgnext("\\C2 ");
	var d = d_make();
}

if (con == 15 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		scr_speaker("jackenstein");
		msgsetloc(0, "* IM SHY/%", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_37_0");
		_blush = instance_create(_jack_marker.x, _jack_marker.y, obj_afterimage);
		_blush.sprite_index = spr_npc_jackenstein_apron_blush;
		_blush.image_xscale = 2;
		_blush.image_yscale = 2;
		_blush.image_alpha = 3;
		_blush.depth = _jack_marker.depth - 1;
	} else {
		scr_speaker("jackenstein");
		msgsetloc(0, "* JACK TRY MAKING SPINNING CAIKE/", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_47_0");
		msgnextloc("* GOT COPYRAIGHT CLAIMED/%", "obj_npc_castle_bakery_jackenstein_slash_Step_0_gml_48_0");
	}

	var d = d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;

	with (_jack_marker) {
		image_speed = 0;
		image_index = 0;
	}
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (global.typer == 83) {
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
