if (con < 0)
	exit;

if (con == 0) {
	con = 1;
	alarm[0] = 15;
	global.interact = 1;
	global.facing = 0;

	with (obj_caterpillarchara) {
		follow = 0;
		x = camerax() - 100;
		visible = 0;
	}
}

if (con == 2) {
	con = 10;

	with (obj_mainchara) {
		freeze = 1;
		cutscene = 1;
		visible = false;
		x = -100;
		y = -100;
	}

	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(kr);
	c_visible(0);
	c_sel(su);
	c_visible(0);
	c_wait(60);
	c_customfunc(function() {
		blackall = scr_dark_marker(-10, -10, spr_pixel_white);
		blackall.image_xscale = 999;
		blackall.image_yscale = 999;
		blackall.depth = 100;
		blackall.image_blend = c_black;
		blackall.image_alpha = 0;

		with (blackall)
			scr_lerpvar("image_alpha", 0, 1, 30);
	});
	c_wait(60);
	c_waitcustom();
}
