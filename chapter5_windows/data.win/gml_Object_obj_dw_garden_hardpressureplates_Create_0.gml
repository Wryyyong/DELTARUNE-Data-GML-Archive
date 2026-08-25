layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("LAYER_FLOWERYSTRIP", 0);

if (scr_debug() && global.plot < 264)
	scr_setparty(1, 1);

if (global.plot == 264)
	scr_setparty(0, 1);

if (global.plot == 265)
	scr_setparty(0, 1);

if (!instance_exists(obj_musicer_garden))
	instance_create(0, 0, obj_musicer_garden);

con = 0;
timer = 60;
init = 0;
campos1 = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
campos2 = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_lime);

if (scr_flag_get(1431) == 1) {
	with (obj_camera_clamper) {
		if (image_blend == c_red)
			instance_destroy();
	}
}

if (global.plot >= 270) {
	with (obj_glowtile_puzzle_new)
		instance_destroy();

	with (obj_camera_clamper)
		instance_destroy();
}
