if (!init) {
	init = 1;

	if (scr_flag_get_ext(1384, 11) == 0 && instance_exists(obj_mainchara) && obj_mainchara.x > 3000) {
		scr_flag_set_ext(1384, 11, 1);

		with (obj_leafpile) {
			if (flagbit == 11)
				instance_destroy();
		}
	}
}
