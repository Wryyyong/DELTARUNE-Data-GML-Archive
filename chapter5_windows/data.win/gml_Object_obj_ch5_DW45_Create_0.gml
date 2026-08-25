_init = false;
con = -1;
_times_talked = 0;
alarm[0] = 6;
global.interact = 1;
scr_flag_set(1311, 0);
_blackall = scr_dark_marker(-10, -10, spr_pixel_white);
_blackall.image_xscale = 999;
_blackall.image_yscale = 999;
_blackall.depth = 5000;
_blackall.image_blend = c_black;
_blackall.image_alpha = 1;

with (obj_border_controller) {
	remove_overlay_layer_all();
	hide_border(1, c_black);
}

show_convo = function(arg0, arg1) {
	_times_talked = arg1;

	switch (arg0) {
		case "flowery":
			con = (arg1 < 1) ? 10 : 12;
			break;

		case "asgore":
			con = 20;
			break;

		case "fountain":
			con = 30;
			break;
	}
};
