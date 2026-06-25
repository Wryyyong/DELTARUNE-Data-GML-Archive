global.msc = 0;
global.typer = 5;

if (global.darkzone == 1)
	global.typer = 6;

global.fc = 0;
global.fe = 0;
global.interact = 1;
image_speed = 0.2;
scr_speaker("king");
msgsetloc(0, "\\E5* We have NOTHING to discuss./%", "obj_npc_king_slash_Other_10_gml_35_0_b");

with (obj_room_dungeon_2f)
	show_convo("king");

exit;
myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
