con = 0;
customcon = 0;
scene_counter = global.tempflag[94];
_flowery_float = true;
_flowery_hover = true;
_flowery_hover_siner = 0;
_flowery_y_target = 870;
fl_actor = -4;
global.interact = 1;
scr_setparty(1, 1);

for (var i = 0; i < 4; i++)
	global.hp[i] = global.maxhp[i];

blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.image_alpha = 1;
