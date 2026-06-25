function scr_pos_to_tile(arg0, arg1, arg2, arg3 = 40) {
	arg1 = floor_to_multiple(arg1, 40);
	arg2 = floor_to_multiple(arg2, 40);
	arg0 = layer_tilemap_get_id(arg0);
	return tilemap_get(arg0, arg1, arg2);
}
