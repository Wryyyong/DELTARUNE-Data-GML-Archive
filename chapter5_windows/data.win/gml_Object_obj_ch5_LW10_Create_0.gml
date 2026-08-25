con = 0;
customcon = 0;
global.interact = 1;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
trash_marker = instance_create(-100, -100, obj_susie_dust);
trash_marker.image_blend = c_black;
door_marker = scr_marker(288, 62, spr_darkdoor);
door_marker.image_index = 1;

with (door_marker)
	scr_depth();

door_cover_marker = scr_marker(279, 6, spr_school_door_cover);
door_cover_marker.depth = door_marker.depth - 100;
kris_show = false;
kris_shadow = 1;
susie_show = false;
susie_hide = false;
susie_shadow = 1;
