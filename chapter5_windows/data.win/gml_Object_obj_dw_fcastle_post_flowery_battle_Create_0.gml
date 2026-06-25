layer_set_visible("NPC_DEBUG", false);

if (global.plot >= 490 && global.plot < 500) {
	var dw30_event = instance_create(0, 0, obj_ch5_DW30);
} else if (global.plot >= 500 && global.plot < 510) {
	scr_flag_set(1311, 1);
	var dw40_event = instance_create(0, 0, obj_ch5_DW40);

	with (dw40_event)
		set_up();
}

if (global.plot >= 500) {
	var dark_grass = scr_marker_ext(240, 720, spr_grass_cover, 2, 2, 0, 0, c_white, 1000000, undefined, undefined, 1);
	var dark_zone = scr_marker_ext(-100, 0, spr_pxwhite, 4000, 1280, 0, 0, c_black, 1000130, undefined, undefined, 1);
	layer_set_visible("TILES_GRASS_DARK", true);
	layer_set_visible("TILES_GRASS_BRIGHT", false);
}
