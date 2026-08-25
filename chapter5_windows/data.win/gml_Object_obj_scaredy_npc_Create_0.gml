con = 0;
timer = 0;
lsprite = spr_aqua_walk_left;
rsprite = spr_aqua_walk_right;
usprite = spr_aqua_walk_up;
dsprite = spr_aqua_walk_down;

if (is_kawkaw) {
	lsprite = spr_kawkaw_small;
	rsprite = spr_kawkaw_small;
	usprite = spr_kawkaw_small;
	dsprite = spr_kawkaw_small;
}

danger_dir = -1;
image_speed = 0.25;
scr_darksize();
