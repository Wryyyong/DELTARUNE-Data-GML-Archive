if (i_ex(obj_dw_garden_pedestal) && global.flag[1413] == 0) {
	with (obj_dw_garden_pedestal)
		do_interact();

	exit;
}

if (instance_exists(helditem)) {
	myinteract = 3;
	helditem.held = true;
	obj_mainchara.holding_item = helditem;
	helditem.frozen = false;
	helditem = -4;
	snd_play(snd_item);
} else if (obj_mainchara.holding_item) {
	with (obj_helditem) {
		if (held) {
			if (other.held_item_flag >= 0)
				global.flag[other.held_item_flag] = other.held_item_flag_index;

			engaged = false;
			frozen = true;
			event_user(1);

			with (other)
				helditem = other;

			depth = other.depth - 50;
			snd_play(snd_item, 1, 0.5);
			x = other.x + (0.5 * other.sprite_width);
			y = other.y + 8;
		}
	}
}
