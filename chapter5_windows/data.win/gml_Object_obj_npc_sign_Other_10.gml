global.msc = 0;
global.typer = 5;

if (global.darkzone == 1)
	global.typer = 6;

global.fc = 0;
global.fe = 0;
global.interact = 1;
global.msg[0] = stringsetloc("* You can't read these symbols...&* Or maybe it's the handwriting./%", "obj_npc_sign_slash_Other_10_gml_10_0");

if (scr_debug())
	global.msg[0] = stringset("* [NO TEXT] (obj_npc_sign)/%");

if (room == room_flowershop_2f)
	global.msg[0] = stringsetsubloc("* (It's ~1 flower^1, protected in a container...)/%", colortxt, "obj_npc_sign_slash_Other_10_gml_27_0");

if (room == room_town_north) {
	if (x > 1440) {
		global.msg[0] = stringsetloc("* (It's your dad's truck.)/", "obj_npc_sign_slash_Other_10_gml_32_0");
		global.msg[1] = stringsetloc("* (The floor of the front seat is littered with old papers and country CDs...)/%", "obj_npc_sign_slash_Other_10_gml_33_0");
	}

	if (global.chapter >= 2) {
		if (x > 1200 && x < 1300) {
			scr_speaker("no_name");
			msgsetloc(0, "* (Closed!)/%", "obj_npc_sign_slash_Other_10_gml_46_0");
		}
	}
}

if (room == room_beach) {
	if (global.chapter == 1) {
		global.msc = 192;
		scr_text(global.msc);
	}

	if (global.chapter == 2) {
		scr_speaker("no_name");
		msgsetloc(0, "* (It's a metal picnic table.)/", "obj_npc_sign_slash_Other_10_gml_62_0");
		scr_anyface_next("susie", "K");
		msgnextloc("\\EK* (Damnit^1, my fingers won't fit through the holes.)/%", "obj_npc_sign_slash_Other_10_gml_64_0");
	}
}

if (room == room_town_krisyard) {
	global.msg[0] = stringsetloc("* (It's your mom's van.)/%", "obj_npc_sign_slash_Other_10_gml_55_0");

	if (scr_sideb_active()) {
		if (scr_havechar("susie")) {
			scr_speaker("susie");
			msgsetloc(0, "\\EL* Your mom should run a cart out of her car or something./", "obj_npc_sign_slash_Other_10_gml_86_0");
			msgnextloc("\\EK* She could sell^1, like..^1. breakfast^1. And^1, uh^1, church clothes./%", "obj_npc_sign_slash_Other_10_gml_87_0");
		} else {
			scr_text(1455);
		}
	}
}

if (room == room_dw_castle_rooms_kris) {
	if (sprite_index == spr_dw_icee_cushion) {
		scr_speaker("no_name");
		msgsetloc(0, "* (This maybe isn't the best thing in your room.)/%", "obj_npc_sign_slash_Other_10_gml_182_0");
	}
}

if (room == room_dw_castle_rooms_susie) {
	if (sprite_index == spr_dw_susie_statue) {
		skip = 1;

		if (i_ex(obj_room_castle_susie))
			obj_room_castle_susie.show_convo("susieroom_statue", read);
	}
}

if (room == room_dw_castle_rooms_ralsei) {
	if (string_pos("ralseiroom_", extflag) != 0) {
		skip = 1;

		if (i_ex(obj_room_castle_ralsei))
			obj_room_castle_ralsei.show_convo(extflag, read);
	}
}

if (room == room_dw_castle_town) {
	if (sprite_index == spr_castle_book_pillar) {
		global.msc = 1234;
		scr_text(global.msc);
	}
}

if (room == room_lw_computer_lab) {
	scr_speaker("no_name");
	msgsetloc(0, "* (He doesn't seem to be awake.)/%", "obj_npc_sign_slash_Other_10_gml_1046_0");
}

read += 1;
myinteract = 3;

if (skip == 0) {
	mydialoguer = instance_create(0, 0, obj_dialoguer);
} else {
	global.interact = 0;
	myinteract = 0;

	with (obj_mainchara)
		onebuffer = 5;
}
