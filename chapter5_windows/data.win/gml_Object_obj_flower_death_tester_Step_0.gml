if (keyboard_check_pressed(ord("1"))) {
	preview = 1;
	sprite_index = spr_enemy_book_simple;
	petal_color = 8388736;
}

if (keyboard_check_pressed(ord("2"))) {
	preview = 2;
	sprite_index = spr_faqua;
	petal_color = 16776960;
}

if (keyboard_check_pressed(ord("3"))) {
	preview = 3;
	sprite_index = spr_fyellow_hat;
	petal_color = 65535;
}

if (keyboard_check_pressed(ord("4"))) {
	preview = 4;
	sprite_index = spr_forange_largeglove;
	petal_color = 4235519;
}

if (preview == 4)
	image_angle += 2;

if (preview > 0 && button1_p()) {
	scr_flower_die(preview);
	preview = 0;
	image_angle = 0;
}
