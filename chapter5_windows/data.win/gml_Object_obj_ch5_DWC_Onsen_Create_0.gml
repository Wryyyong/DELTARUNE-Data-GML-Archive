plot_check_on = true;
plot_post = 90;
plot_post_b = 91;
plot_flag = 1454;
turnofflayers("CUTSCENE");
con = -1;
customcon = 0;
timer = 0;
init = 0;
waiting = false;
glasses = true;
sndtoggle = false;
droppedinthewater = false;

if (plot_check_on == false || scr_flag_get(plot_flag) < plot_post_b) {
	if (scr_flag_get(plot_flag) < plot_post)
		con = 0;
	else
		con = 50;

	var _debuglayer = layer_get_id("CUTSCENE_ASSETS");
	var _debugcamlayer = layer_get_id("CUTSCENE_CAMREGIONS");
	kr_pos1 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_blue);
	kr_pos1b = findspriteinfo(spr_debug_krmarker, _debuglayer, #603912);
	kr_pos2 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_lime);
	kr_pos3 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_white);
	kr_pos4 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_fuchsia);
	kr_posB1 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_red);
	kr_posB2 = findspriteinfo(spr_debug_krmarker, _debuglayer, c_black);
	ra_pos1 = findspriteinfo(spr_debug_ramarker, _debuglayer, c_blue);
	ra_pos3 = findspriteinfo(spr_debug_ramarker, _debuglayer, c_white);
	ra_pos4 = findspriteinfo(spr_debug_ramarker, _debuglayer, c_fuchsia);
	su_pos1 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_blue);
	su_pos1b = findspriteinfo(spr_debug_sumarker, _debuglayer, #603912);
	su_pos2 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_lime);
	su_pos3 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_yellow);
	su_pos4 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_fuchsia);
	su_posB1 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_red);
	su_posB2 = findspriteinfo(spr_debug_sumarker, _debuglayer, c_black);
	su_posB3 = findspriteinfo(spr_susie_dark_sit, _debuglayer, c_white);
	flowers_pos = findspriteinfo(spr_dw_susieflowers, _debuglayer);
	flowers_marker = scr_makemarker_fromstruct(flowers_pos, false);
	flowers_marker.depth = 1000000;
	gr_pos1 = findspriteinfo(spr_enemy_green_walk, _debuglayer, c_blue);
	bl_pos1 = findspriteinfo(spr_blue_walk_r, _debuglayer, c_white);
	bl_pos2 = findspriteinfo(spr_blue_walk_r, _debuglayer, c_red);
	bl_pos3 = findspriteinfo(spr_blue_walk_r, _debuglayer, c_lime);
	yl_pos1 = findspriteinfo(spr_yellow_walk_right, _debuglayer, c_white);
	cam_pos1 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_white);
	cam_pos2 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_red);
	cam_pos3 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_lime);
	cam_pos4 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_aqua);
	cam_pos5 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_yellow);
	cam_pos6 = findspriteinfo(spr_debug_cameraregionpreview, _debugcamlayer, c_blue);
	center_pos = findspriteinfo(spr_whitepixel, _debuglayer, c_white);
	blackall = scr_marker(-10, -10, spr_whitepx);
	blackall.image_blend = c_black;
	blackall.image_xscale = room_width + 20;
	blackall.image_yscale = room_height + 20;
	blackall.image_alpha = 0;
	blackall.depth = 10000;
} else {
	con = 999;
}

make_choice = function(arg0 = 1) {
	var d = d_make();
	d.side = arg0;
};
