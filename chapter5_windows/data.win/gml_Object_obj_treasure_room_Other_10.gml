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
	var flower = string_pos("FLOW", string_upper(itemtype));
	var pink = string_pos("PINK", string_upper(itemtype));

	if (flower || pink) {
		var spitemname = "";

		if (pink) {
			var coinquantity = string(itemidchest);
			spitemname = stringsetsubloc("~1 Pink Coin", coinquantity, "obj_treasure_room_slash_Other_10_gml_31_0_b");

			if (itemidchest > 1)
				spitemname = stringsetsubloc("~1 Pink Coins", coinquantity, "obj_treasure_room_slash_Other_10_gml_32_0");

			global.flag[1312] += itemidchest;
		}

		if (flower) {
			var dollarquantity = string(itemidchest);
			spitemname = stringsetsubloc("~1 Flowery Dollar", dollarquantity, "obj_treasure_room_slash_Other_10_gml_38_0");

			if (itemidchest > 1)
				spitemname = stringsetsubloc("~1 Flowery Dollars", dollarquantity, "obj_treasure_room_slash_Other_10_gml_39_0");

			global.flag[1411] += itemidchest;
		}

		msgsetloc(0, "* (You opened the treasure chest.)/", "obj_treasure_room_slash_Other_10_gml_43_0");
		msgnextsubloc("* (Inside was \\cY~1\\cW.)/%", spitemname, "obj_treasure_room_slash_Other_10_gml_44_0");

		if (pink) {
			scr_msgno_func(1, function() {
				snd_play(snd_pink_coin);
			});
		}

		if (flower) {
			scr_msgno_func(1, function() {
				snd_play(snd_flowery_coin_big);
			});
		}

		global.flag[itemflag] = 1;
	} else {
		var itemgetstring = scr_itemget_anytype_text(itemidchest, itemtype);
		msgsetsubloc(0, "* (You opened the treasure chest.^1)&* (Inside was \\cY~1\\cW.)/", itemname, "obj_treasure_room_slash_Other_10_gml_65_0");
		msgnext(itemgetstring);

		if (noroom == 0)
			global.flag[itemflag] = 1;
		else
			close = 1;
	}
}

myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);
talked += 1;
