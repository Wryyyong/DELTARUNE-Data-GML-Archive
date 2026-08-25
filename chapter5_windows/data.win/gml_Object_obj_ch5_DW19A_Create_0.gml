con = 0;
customcon = 0;
global.interact = 1;
snd_free_all();
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 200;
blackall.image_blend = c_black;
blackall.sunshadows_exclude = true;
flowerking_marker = scr_marker(1220, -38, bg_building_flowershop);
flowerking_marker.depth = 970000;
flowerking_shadow_marker = scr_marker(1220, -38, spr_lw_flowerking_shadow);
flowerking_shadow_marker.depth = 969999;
_door_marker = scr_marker_fancy(1232, 61, 7315);

with (_door_marker) {
	depth = 950000;
	visible = 0;
}

_darkness = instance_create(0, 0, obj_ch5_DW19A_darkness);
_window_marker = scr_marker(1317, 62, spr_flowershop_window_hit);

with (_window_marker)
	scr_depth();

with (obj_border_controller)
	fade_out_overlay_layer(0, 0, 13);
