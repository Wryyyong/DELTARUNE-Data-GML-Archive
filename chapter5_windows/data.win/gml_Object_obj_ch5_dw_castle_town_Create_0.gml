con = -1;
customcon = 0;

if (global.plot < 50) {
	con = 0;
	scr_setparty(0, 1, 0);
	blackall = scr_dark_marker(-10, -10, spr_pixel_white);
	blackall.image_xscale = 999;
	blackall.image_yscale = 999;
	blackall.depth = 100;
	blackall.image_blend = c_black;
	lancer_marker = scr_dark_marker(770, 960, spr_lancer_partyhat);
	lancer_marker.image_speed = 1;
	lancer_marker.spinning = false;
	lancer_marker.tick = 0;

	with (lancer_marker)
		scr_depth(id);
} else {
	instance_destroy();
}
