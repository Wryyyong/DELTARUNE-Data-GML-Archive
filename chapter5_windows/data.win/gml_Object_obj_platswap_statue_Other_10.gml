if (!visible)
	exit;

if (!global.flag[24]) {
	scr_speaker("no_name");
	msgsetloc(0, "* (A mysterious structure.)/", "obj_platswap_statue_slash_Other_10_gml_8_0");
	msgnextloc("* (It seems to be sealed with some sort of power...)/%", "obj_platswap_statue_slash_Other_10_gml_9_0");
	myinteract = 3;
	global.interact = 1;
	mydialoguer = instance_create(0, 0, obj_dialoguer);
	exit;
}

if (obj_mainchara.holding_item != -4) {
	scr_speaker("no_name");
	msgsetloc(0, "* (You can't jump with a watering can on your head.)/", "obj_platswap_statue_slash_Other_10_gml_18_0");
	msgnextloc("* (The water would spill.)/%", "obj_platswap_statue_slash_Other_10_gml_19_0");
	myinteract = 3;
	global.interact = 1;
	mydialoguer = instance_create(0, 0, obj_dialoguer);
	exit;
}

if (can_hit) {
	if (recovermarker > 0)
		global.flag[1360] = recovermarker;

	event_user(1);
}
