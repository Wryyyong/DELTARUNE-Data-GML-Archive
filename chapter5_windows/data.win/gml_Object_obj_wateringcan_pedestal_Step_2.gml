if (helditem != -4) {
	with (helditem) {
		x = other.x + (0.5 * other.sprite_width);

		if (other.held_item_index == 1008)
			x += (2 * image_xscale);

		y = other.y + 8;
	}

	myinteract = 0;
} else {
	myinteract = 3;
}
