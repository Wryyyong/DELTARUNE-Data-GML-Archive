if (global.turntimer <= 5)
	exit;

with (obj_purple_enemy) {
	if (rope_counter == 6)
		exit;
}

with (obj_purple_enemy)
	seth_sprite(4411, 0, 0);
