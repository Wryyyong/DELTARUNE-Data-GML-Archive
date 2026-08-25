if (con < 0)
	exit;

if (con == 0 && !d_ex() && global.interact == 0) {
	con = 10;
	global.interact = 1;
	_top_chef.image_speed = 0.2;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#Buy CD Bagel", "obj_room_castle_music_slash_Step_0_gml_16_0"), stringsetloc("#Do not", "obj_room_castle_music_slash_Step_0_gml_17_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* Oh!!^1! Look^1, mon amoebas^1! CD Bagelles^1! Ha ha!/", "obj_room_castle_music_slash_Step_0_gml_23_0");
	msgnextloc("* Pastries^1, that spin!^1! Ha ha!^1! Oh^1, it's heaven!!/", "obj_room_castle_music_slash_Step_0_gml_24_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 1;

	if (global.lang == "ja")
		scr_choiceradjust(21);
}

if (con == 10 && global.choice != -1) {
	con = 100;
	k_d(3);

	if (global.choice == 0) {
		scr_speaker("no_name");
		msgsetloc(0, "* I did not say I was selling them!^1! They are my treasures!!/", "obj_room_castle_music_slash_Step_0_gml_39_0");
		msgnextloc("* Do re mi-ba!/%", "obj_room_castle_music_slash_Step_0_gml_40_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* Do-nut!^1? No^1, these are bagels^1! Fa-so-ti-la!/%", "obj_room_castle_music_slash_Step_0_gml_44_0");
	}

	var d = d_make();
	d.side = 1;
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 25;
	global.interact = 1;
	_top_chef.image_speed = 0.2;
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [stringsetloc("#SpinCake", "obj_room_castle_music_slash_Step_0_gml_70_0"), stringsetloc("#Nothing", "obj_room_castle_music_slash_Step_0_gml_71_0"), stringset(""), stringset("")];
	scr_speaker("no_name");
	msgsetloc(0, "* Lightners only want one thing and it's disgusting. I mean delicious./", "obj_room_castle_music_slash_Step_0_gml_77_0");
	msgnext("\\C2");
	var d = d_make();
	d.side = 1;

	if (global.lang == "ja")
		scr_choiceradjust(21);
}

if (con == 25 && global.choice != -1) {
	con = 100;

	if (global.choice == 0) {
		k_d(2);
		var haveroom = scr_pocketspace() + scr_inventoryspace();

		if (!haveroom) {
			scr_speaker("no_name");
			msgsetloc(0, "* Oh^1, miba^1, oh mama^1! No rooms in your pockets!? What's in there!?/", "obj_room_castle_music_slash_Step_0_gml_100_0");
			msgnextloc("* Boys and salesmen!? Oh^1, miba^1, oh mama.../%", "obj_room_castle_music_slash_Step_0_gml_101_0");
		} else {
			npc_animate = false;
			scr_flag_set(1909, 1);
			snd_play(snd_item);
			msgset(0, scr_itemget_anytype_text(7, "item"));
		}

		var d = d_make();
		d.side = 1;
	} else {
		k_d();
	}
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
	npc_animate = false;

	with (_top_chef) {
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
