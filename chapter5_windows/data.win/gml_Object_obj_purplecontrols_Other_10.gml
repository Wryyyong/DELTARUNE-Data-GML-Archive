if (iframes <= 0) {
	iframes = 10;

	if (other.super >= 1)
		super = 2;

	if (rotate_travel >= 0) {
		rotate_speed = 6 + (super * 12);
		rotate_travel -= 90;
	} else {
		rotate_speed = max(6, rotate_speed + 6) + (super * 12);
	}

	box_momentum = 24;
}
