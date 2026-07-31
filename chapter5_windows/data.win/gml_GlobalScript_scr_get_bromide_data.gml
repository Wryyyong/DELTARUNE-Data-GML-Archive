function scr_get_bromide_data(arg0) constructor {
	key_item_id = arg0;
	bromide_sprite = 6200;
	bromide_audio = 664;

	if (key_item_id == 33) {
		bromide_sprite = (scr_flag_get(349) == 0) ? 4804 : 7723;
		bromide_audio = 657;
	}
}
