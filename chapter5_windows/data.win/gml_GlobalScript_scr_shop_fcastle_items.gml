function scr_shop_fcastle_items() {
	var item_list = [];
	item_list = [new vending_item(67, "item", 30, [1777, 1]), new vending_item(68, "item", 30, [1778, 1]), new vending_item(69, "item", 30, [1779, 1]), new vending_item(70, "item", 30, [1800, 1])];
	var secret_unlocked = (scr_flag_get(1777) + scr_flag_get(1778) + scr_flag_get(1779) + scr_flag_get(1800)) >= 4;

	if (secret_unlocked) {
		if (scr_flag_get(1801) == 0)
			item_list = [new vending_event(stringsetloc("My Secret", "scr_shop_fcastle_items_slash_scr_shop_fcastle_items_gml_17_0"), stringsetloc("KEY#The \"key\"#to ideal#happiness", "scr_shop_fcastle_items_slash_scr_shop_fcastle_items_gml_17_1"), 10)];
		else
			item_list = [new vending_item(67, "item", 30), new vending_item(68, "item", 30), new vending_item(69, "item", 30), new vending_item(70, "item", 30)];
	}

	return item_list;
}
