visible = true;
global.interact = 1;
con = 0;
customcon = 0;
bluramt = 0;
blursurf = -4;
blurshader = 0;
flashback_track[0] = -4;
flashback_track[1] = -4;
_flashback = instance_create(0, 0, obj_ch5_DW30_flashback);
_blue = scr_dark_marker(0, 0, spr_blue_poses_r);
_cloud = scr_dark_marker(_blue.x + 40, _blue.y + 140, spr_blue_cloud);
var target = _blue;

with (_cloud)
	scr_stickto(target, 10);

_healing_rain = instance_create(0, 0, obj_ch5_DW30_healing_rain);
_healing_rain_f = instance_create(0, 0, obj_ch5_DW30_healing_rain);
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.visible = 1;
dark_marker_colour = 0;
timer = 0;
do_transition = false;
dark_grass = scr_marker_ext(240, 720, spr_grass_cover, 2, 2, 0, 0, c_white, 1000000, undefined, undefined, 0);
dark_zone = scr_marker_ext(-100, 0, spr_pxwhite, 4000, 1280, 0, 0, dark_marker_colour, 1000130, undefined, undefined, 0);
scr_flag_set(1311, 1);

sunset = function() {
	scr_lerp_var_instance(679, "suny", 0.5, 0, 120);
	scr_lerp_var_instance(dark_grass, "image_alpha", 0, 1, 200);
	scr_lerp_var_instance(dark_zone, "image_alpha", 0, 1, 200);
};

with (obj_border_controller) {
	hide_border(1, c_black);
	remove_overlay_layer_all();
}
