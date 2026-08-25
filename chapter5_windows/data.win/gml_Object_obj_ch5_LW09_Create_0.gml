con = 0;
customcon = 0;
_outfit = -4;
_outfit_preview = -4;
_trigger = instance_create(122, 150, obj_trigger);

with (_trigger) {
	image_xscale = 40;
	image_yscale = 5;
}

nuzzle_marker = scr_dark_marker(-100, -100, spr_ralsei_nuzzle_head);
nuzzle_marker.depth = 5000;
nuzzle_marker.visible = 0;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_alpha = 0;
blackall.visible = 1;
