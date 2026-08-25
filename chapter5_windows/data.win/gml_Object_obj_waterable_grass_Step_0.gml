if (con > 0) {
	auto_regrow_timer--;

	if (solidblock != -4 && auto_regrow_timer <= -10)
		solidblock.x = -999;

	image_index = scr_approach(image_index, 6, 1);
} else {
	if (solidblock != -4)
		solidblock.x = x;

	image_index = starting_frame;
}

if (auto_regrow_timer > 0) {
	auto_regrow_timer--;

	if (auto_regrow_timer <= 0) {
		con = 1;
		image_index = starting_frame;
	}
}
