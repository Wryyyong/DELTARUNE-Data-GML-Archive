if (con == 10 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The fridge^1. ..^1. somehow^1, it's fully stocked.)/", "obj_room_torhouse_slash_Step_0_gml_10_0");
	msgnextloc("* (..^1. except^1, there's no ketchup.)/%", "obj_room_torhouse_slash_Step_0_gml_11_0");
	d_make();
}

if (con == 20 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The sink is beginning to replenish its lost white fur.)/%", "obj_room_torhouse_slash_Step_0_gml_24_0");
	d_make();
}

if (con == 30 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* It's a landline phone^1.&* But you already have a cell phone./%", "obj_readable_room1_slash_Other_10_gml_240_0");
	d_make();
}

if (con == 40 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (TVs are good at talking^1, but not good at listening.)/%", "obj_room_torhouse_slash_Step_0_gml_50_0");
	d_make();
}

if (con == 45 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The room looks a bit naked without the TV.)/", "obj_room_torhouse_slash_Step_0_gml_63_0");
	msgnextloc("* (..^1. or the red cloth under where the TV was.)/%", "obj_room_torhouse_slash_Step_0_gml_64_0");
	var d = d_make();
	d.side = 0;
}

if (con == 50 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (The stovetop.)/", "obj_room_torhouse_slash_Step_0_gml_77_0_b");
	msgnextloc("* (No one in their right mind would make toast here.)/%", "obj_room_torhouse_slash_Step_0_gml_78_0_b");
	d_make();
}

if (con == 60 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (It's a book of hymns..^1. Inside it is a comic book^1. And inside that...)/%", "obj_room_torhouse_slash_Step_0_gml_91_0");
	d_make();
}

if (con == 70 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("no_name");
	msgsetloc(0, "* (Seems someone took out the trash.)/%", "obj_room_torhouse_slash_Step_0_gml_104_0");
	d_make();
}

if (con == 80 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_text(1455);
	d_make();
}

if (con == 90 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("toriel");
	msgsetloc(0, "\\EE* Kris..^1. are you all right^1, sweetheart?/", "obj_room_torhouse_slash_Step_0_gml_128_0");
	msgnextloc("\\E9* You should eat something.../", "obj_room_torhouse_slash_Step_0_gml_129_0");
	msgnextloc("\\EE* There is some honey toast on the table for you^1, all right?/%", "obj_room_torhouse_slash_Step_0_gml_130_0");
	d_make();
}

if (con == 92 && !d_ex() && global.interact == 0) {
	con = 100;
	global.interact = 1;
	scr_speaker("toriel");
	msgsetloc(0, "\\EE* Maybe some Festival games might cheer you up...?/", "obj_room_torhouse_slash_Step_0_gml_141_0");
	msgnextloc("\\E4* I am sure Susie would love to play with you.../%", "obj_room_torhouse_slash_Step_0_gml_142_0");
	d_make();
}

if (con == 100 && !d_ex()) {
	con = -1;
	global.interact = 0;

	with (_chairiel_marker) {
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
