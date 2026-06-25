with (dinermenu) {
	if (myinteract == 3) {
		global.interact = 1;

		if (!checked) {
			checked = true;
			myinteract = 3.1;
			scr_speaker("no_name");
			msgsetloc(0, "* (Seems you can purchase items off the menu...)/%", "obj_garden_diner_menu_slash_Draw_0_gml_28_0");

			with (obj_dw_garden_diner) {
				if (roomphase > 1) {
					scr_speaker("no_name");
					msgsetloc(0, "* (Somehow^1, you can still purchase items off the menu..^1. convenient.)/%", "obj_garden_diner_menu_slash_Draw_0_gml_33_0");
				}
			}

			d_make(undefined, undefined, 2);
		} else {
			myinteract = 99;

			with (instance_create(0, 0, obj_shop_vending)) {
				dinermenu = true;
				default_text = stringsetloc("* Welcome to the \\cGDiner\\cW.", "obj_garden_diner_menu_slash_Draw_0_gml_44_0");
				var str = stringsetloc("GuestList", "obj_garden_diner_menu_slash_Draw_0_gml_49_0");

				if (i_ex(obj_dw_fcastle_green_checkpoint))
					str = stringsetloc("RSVP", "obj_garden_diner_menu_slash_Draw_0_gml_48_0_b");

				menu_list = [new vending_menu_option(stringsetloc("Buy", "obj_garden_diner_menu_slash_Draw_0_gml_47_0"), 1), new vending_menu_option(stringsetloc("Sell", "obj_garden_diner_menu_slash_Draw_0_gml_48_0"), 10), new vending_menu_option(str, 4, "guestlist", 1), new vending_menu_option(stringsetloc("Exit", "obj_garden_diner_menu_slash_Draw_0_gml_50_0"), 99)];
				var prices = [];
				var bonusprice = 0;

				with (obj_dw_fcastle_green_checkpoint)
					bonusprice = 1;

				scr_iteminfo(43);
				array_push(prices, value + bonusprice);
				scr_iteminfo(41);
				array_push(prices, value + bonusprice);
				scr_iteminfo(42);
				array_push(prices, value + bonusprice);
				var armortype = 33;

				if (instance_exists(obj_dw_fcastle_green_checkpoint))
					armortype = 34;

				scr_armorinfo(armortype);
				array_push(prices, value + bonusprice);
				item_list = [new vending_item(43, "item", prices[0]), new vending_item(41, "item", prices[1]), new vending_item(42, "item", prices[2]), new vending_item(armortype, "armor", prices[3])];
				fillBuyList();
				array_push(customMenuTalkFlags, ["guestlist", function() {
					scr_speaker("no_name");
					msgsetloc(0, "* (It's a Guest List..^1^1. it seems like everyone's invited^1, including you.)/%", "obj_garden_diner_menu_slash_Draw_0_gml_82_0");

					with (obj_dw_fcastle_green_checkpoint) {
						if (anyonelost) {
							scr_speaker("no_name");
							msgsetloc(0, "* (It's the guest list^1. It looks like it lists your friends^1, but...)/", "obj_garden_diner_menu_slash_Draw_0_gml_91_0");
							msgnextloc("* (Some guests are crossed out.)/%", "obj_garden_diner_menu_slash_Draw_0_gml_92_0");
						} else if (everyonerecruited == false) {
							scr_speaker("no_name");
							msgsetloc(0, "* (It's a Guest List..^1^1. it seems like everyone's invited^1, including you.)/", "obj_garden_diner_menu_slash_Draw_0_gml_97_0");
							msgnextloc("* (But^1, there are still some empty spots...)/", "obj_garden_diner_menu_slash_Draw_0_gml_98_0");
							msgnextloc("* (You remembered you may not have recruited everyone.)/%", "obj_garden_diner_menu_slash_Draw_0_gml_99_0");
						}
					}
				}]);
			}
		}
	}

	if (myinteract == 3.1 && !d_ex())
		myinteract = 3;

	if (myinteract == 99 && !i_ex(obj_shop_vending))
		myinteract = 0;
}
