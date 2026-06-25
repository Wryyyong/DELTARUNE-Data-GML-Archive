if (!init) {
	init = true;
	var holds_can = true;

	if (held_item_flag > 0) {
		if (global.flag[held_item_flag] == -1)
			global.flag[held_item_flag] = held_item_flag_index;

		if (instance_exists(obj_dw_garden_wateringcan_aqua)) {
			if (global.flag[held_item_flag] != held_item_flag_index)
				holds_can = false;
		}
	}

	if (holds_can && held_item_index != -4 && (!i_ex(obj_mainchara) || obj_mainchara.holding_item == -4 || obj_mainchara.holding_item.object_index != held_item_index)) {
		helditem = instance_create(x + (0.5 * sprite_width), y + 8, held_item_index);
		helditem.image_xscale = 2;
		helditem.image_yscale = 2;
		helditem.depth = depth - 1;
		helditem.can_switch_to_susie = enable_susie;
		helditem.frozen = true;
		frozen = true;
	}
}
