image_index = con;

if (con > 0 && con < 2) {
	var lastcon = con;
	con += 0.25;
}

if (auto_regrow_timer > 0) {
	auto_regrow_timer--;

	if (auto_regrow_timer <= 0 && con == 0) {
		con = 0.25;
		image_index = 0;
	}
}
