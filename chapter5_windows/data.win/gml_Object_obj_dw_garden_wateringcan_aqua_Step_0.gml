if (!init) {
	init = 1;

	with (obj_item_knock_off_bar)
		on_knock_away = other.return_can_to_its_place;

	if (scr_get_bitmask_value(global.flag[1371], 9) == 1)
		treasurecon = 2;
}

if (clear_path_con == 0 && scr_trigcheck("clear_path")) {
	clear_path_con = 1;
	scr_flag_set_ext(1371, 6, 1);
	scr_flag_set_ext(1371, 7, 1);
	scr_flag_set_ext(1371, 11, 1);
}

if (treasurecon == 0 && scr_get_bitmask_value(global.flag[1371], 9) == 1 && !scr_trigcheck("treasure_area")) {
	treasurecon = 1;
	var gm = scr_genmarker("treasure");
	instance_create(gm.x, gm.y, obj_solidblocksized);
	scr_delay_var("treasurecon", 2, 30);

	with (instance_create(gm.x, gm.y, obj_waterable_asset)) {
		sprite_index = spr_treasurebox;
		scr_darksize();
		scr_depth();
		snd_play(snd_sparkle_glock, 0.7);
		con = 1;
	}
}

if (treasurecon == 2) {
	treasurecon = 3;
	var gm = scr_genmarker("treasure");
	var treasure = instance_create(gm.x, gm.y, obj_treasure_room);
	treasure.itemflag = 1831;
	treasure.itemtype = "armor";
	treasure.itemidchest = 33;

	if (global.flag[1831] == 1)
		treasure.image_index = 1;
	else
		treasure.image_index = 0;

	with (obj_waterable_asset) {
		if (sprite_index == spr_treasurebox)
			instance_destroy();
	}
}
