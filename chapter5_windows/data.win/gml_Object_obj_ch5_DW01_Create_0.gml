layer_set_visible("CUTSCENE_ELEMENTS", false);
con = -1;
customcon = 0;
blackall = -4;

if (global.plot < 210) {
	blackall = scr_dark_marker(-10, -10, spr_pixel_white);
	blackall.image_xscale = 999;
	blackall.image_yscale = 999;
	blackall.depth = 100;
	blackall.image_blend = c_black;
	blackall.visible = 1;

	if (global.tempflag[50] == 0) {
		con = 0;
		blackall.image_alpha = 0;
	} else {
		con = 9;
		alarm[0] = 30;
		global.interact = 1;
		blackall.image_alpha = 1;
	}
} else {
	instance_destroy();
}

slider = -1;
fl_start_x = 0;
fl_start_y = 0;
fl_xcurve = animcurve_get_channel(1, "x");
fl_ycurve = animcurve_get_channel(1, "y");
flowery_marker = -4;
shaker = 0;
sparkles = 0;
bush[0] = -4;
bush[1] = -4;
glow = -4;
screen_effect = false;
rumble = 0;
rumbler = 0;
shaker_wait = 0;
tilemap = layer_tilemap_get_id("Tiles_1");
current_tile = -4;
leaves = false;
