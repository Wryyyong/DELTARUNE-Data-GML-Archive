global.msc = 0;
global.typer = 5;

if (global.darkzone == 1)
	global.typer = 6;

global.fc = 0;
global.fe = 0;
global.interact = 1;
global.msg[0] = stringsetloc("* The pain itself is reason why./%", "obj_npc_room_animated_slash_Other_10_gml_8_0");

if (scr_debug())
	global.msg[0] = stringset("* [NO TEXT] (obj_npc_room_animated)/%");

if (room == room_town_mid) {
	if (string_pos("diner_", extflag) != 0) {
		if (i_ex(obj_room_town_mid_diner))
			obj_room_town_mid_diner.show_convo(extflag);
	}

	exit;
}

if (room == room_dw_ralsei_castle_1f) {
	if (string_pos("castle_1f_", extflag) != 0) {
		if (i_ex(obj_ch5_LW07)) {
			talked++;
			obj_ch5_LW07.show_convo(extflag, talked);
		}
	}

	exit;
}

if (room == room_town_south) {
	if (i_ex(obj_town_south_tako))
		obj_town_south_tako.show_convo(extflag);

	exit;
}

if (room == room_dw_castle_dojo) {
	if (sprite_index == spr_hatguy_idle) {
		with (obj_room_castle_dojo)
			show_convo("dojo_capn");
	}

	exit;
}

if (room == room_town_north) {
	if (string_pos("asgore_", extflag) != 0) {
		if (i_ex(obj_town_north_asgore))
			obj_town_north_asgore.show_convo(extflag);
	}

	exit;
}

myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
