with (obj_darkcontroller)
	charcon = 0;

global.msc = 0;
global.typer = 5;

if (global.darkzone == 1)
	global.typer = 6;

global.fc = 0;
global.fe = 0;
global.interact = 1;
image_index = 1;
global.msg[0] = stringsetloc("* (It won't open.)/%", "obj_treasure_room_slash_Other_10_gml_14_0");

if (global.flag[itemflag] == 1) {
	global.msg[0] = stringsetloc("* (The chest is empty.)/%", "obj_treasure_room_slash_Other_10_gml_18_0");
} else {
	snd_play(snd_locker);
	msgsetloc(0, "* (You opened the treasure chest.)&* (Inside was infinite money)/%", "obj_treasure_flowerychest_slash_Other_10_gml_29_0");
}

myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
