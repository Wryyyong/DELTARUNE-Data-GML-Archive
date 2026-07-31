var li = ds_list_create();
instance_place_list(x, y, 1060, li, false);

for (var i = 0; i < ds_list_size(li); i++) {
	if (!background_only || ds_list_find_value(li, i).far_background) {
		parallax = ds_list_find_value(li, i).parallax;
		break;
	}
}

ds_list_destroy(li);
scr_prepare_parallax_draw(parallax, parallax_maxdepth);
parallax_x = x;
parallax_y = y;
