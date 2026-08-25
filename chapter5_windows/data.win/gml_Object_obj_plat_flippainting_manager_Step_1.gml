if (!init) {
	init = 1;
	instance_place_list(x, y, 1058, all_panels, false);
	total_panels = ds_list_size(all_panels);

	for (var i = 0; i < ds_list_size(all_panels); i++) {
		if (ds_list_find_value(all_panels, i).far_background) {
			ds_list_delete(all_panels, i);
			i--;
		} else {
			ds_list_find_value(all_panels, i)._yoffset = ds_list_find_value(all_panels, i).y - y;
			ds_list_find_value(all_panels, i).painting = painting_sprite;
			ds_list_find_value(all_panels, i).picscale = picscale;
			ds_list_find_value(all_panels, i).depth = depth;
			ds_list_find_value(all_panels, i).uv_x = ((ds_list_find_value(all_panels, i).x - x) / picscale) % sprite_get_width(painting_sprite);
			ds_list_find_value(all_panels, i).uv_y = ((ds_list_find_value(all_panels, i).y - y) / picscale) % sprite_get_height(painting_sprite);

			with (ds_list_find_value(all_panels, i)._helper)
				remove_object(ds_list_find_value(other.all_panels, i));
		}
	}
}

if (init == 1 && floortex != -4) {
	for (var i = 0; i < ds_list_size(all_panels); i++) {
		with (ds_list_find_value(all_panels, i))
			y = other.y + _yoffset;
	}
}
