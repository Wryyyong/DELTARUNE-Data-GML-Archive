image_index = 2;
alarm[11] = -1;
scr_flag_set_ext(1399, 0, 3, 2);

with (obj_dw_garden_hopschef) {
	bread.smashed = false;
	bread.enhanced = false;
	bread.cake = true;
	alarm[10] = -1;
	alarm[11] = -1;

	with (hopschef) {
		sad = false;
		scr_shakeobj();
		sprite_index = spr_dw_hopschef_surprise;
		scr_delay_var("sad", true, 30);
		scr_delay_var("image_index", 1, 30);
	}
}
